// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get languageName => 'Español';

  @override
  String vsLastMonthLabel(String pct) {
    return '$pct% vs. mes pasado';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return 'Nivel $level · $streak';
  }

  @override
  String get save => 'GUARDAR';

  @override
  String get cancel => 'Cancelar';

  @override
  String get cancelCaps => 'CANCELAR';

  @override
  String get deleteCaps => 'BORRAR';

  @override
  String get done => 'LISTO';

  @override
  String get set => 'Fijar';

  @override
  String get home => 'INICIO';

  @override
  String get progress => 'PROGRESO';

  @override
  String get exercises => 'EJERCICIOS';

  @override
  String get settings => 'AJUSTES';

  @override
  String get today => 'HOY';

  @override
  String get thisWeek => 'ESTA SEMANA';

  @override
  String get recommended => 'RECOMENDADOS';

  @override
  String get goal => 'OBJETIVO';

  @override
  String get volume => 'VOLUMEN';

  @override
  String get setsToday => 'SERIES HOY';

  @override
  String get prs => 'RÉCORDS';

  @override
  String get todaysFocus => 'FOCO DE HOY';

  @override
  String get todaysRoutine => 'RUTINA DE HOY';

  @override
  String get startWorkout => 'EMPEZAR';

  @override
  String get routines => 'RUTINAS';

  @override
  String get tools => 'HERRAMIENTAS';

  @override
  String get firstSessionHint => 'Elige tus músculos y registra tu primera sesión';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n ejercicios', one: '$n ejercicio');
    return '$_temp0';
  }

  @override
  String get pushDay => 'DÍA DE EMPUJE';

  @override
  String get pullDay => 'DÍA DE TIRÓN';

  @override
  String get legDay => 'DÍA DE PIERNA';

  @override
  String get pushFocus => 'Pecho · Hombros · Tríceps';

  @override
  String get pullFocus => 'Espalda · Bíceps · Trapecio';

  @override
  String get legFocus => 'Cuádriceps · Isquios · Glúteos';

  @override
  String get train => 'ENTRENAR';

  @override
  String get step1 => 'PASO 1 DE 2';

  @override
  String get step2 => 'PASO 2 DE 2';

  @override
  String get chooseFocus => 'ELIGE TU FOCO';

  @override
  String get buildSession => 'MONTA TU SESIÓN';

  @override
  String get tapMuscles => 'Toca los músculos que quieras entrenar, frente y espalda.';

  @override
  String get continueBtn => 'CONTINUAR';

  @override
  String get nothingForFocus => 'Aún no hay nada para este foco';

  @override
  String get goBackPick => 'Vuelve atrás y elige un músculo con ejercicios en tu biblioteca.';

  @override
  String pickedHint(int n) {
    return 'Te hemos montado una sesión. Toca para añadir o quitar cualquiera de los $n.';
  }

  @override
  String get pickAnExercise => 'ELIGE UN EJERCICIO';

  @override
  String get searchAllExercises => 'Busca cualquier ejercicio…';

  @override
  String get noExercisesMatch => 'Ningún ejercicio coincide';

  @override
  String get createItInstead => 'Créalo como ejercicio propio';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n EJERCICIOS', one: '$n EJERCICIO');
    return 'EMPEZAR · $_temp0';
  }

  @override
  String get inProgress => 'EN CURSO';

  @override
  String get paused => 'EN PAUSA';

  @override
  String get last => 'ÚLTIMA';

  @override
  String get rest => 'DESCANSO';

  @override
  String get skip => 'SALTAR';

  @override
  String get addSet => '+ AÑADIR SERIE';

  @override
  String get finishSession => 'TERMINAR';

  @override
  String get setDone => 'SERIE HECHA';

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
  String get nextExercise => 'SIGUIENTE';

  @override
  String get dropExerciseAction => 'Quitar ejercicio';

  @override
  String get restOff => 'Apagado';

  @override
  String get miniRest => 'Descanso en rest-pause y cluster';

  @override
  String get miniRestHint => 'Antes de rest-pause o cluster';

  @override
  String get gymPass => 'Pase del gimnasio';

  @override
  String get gymPassEmpty => 'Guarda aquí el código de tu gimnasio y entra sin sacar la tarjeta';

  @override
  String get gymPassAdd => 'Añadir pase';

  @override
  String get gymPassScan => 'Hacer una foto al código';

  @override
  String get gymPassScanHint => 'Con la cámara del móvil';

  @override
  String get gymPassPhoto => 'Desde una foto o captura';

  @override
  String get gymPassPhotoHint => 'Por ejemplo, una captura de la app de tu gimnasio';

  @override
  String get gymPassType => 'Escribir el número';

  @override
  String get gymPassTypeHint => 'Para códigos de barras: el número impreso debajo';

  @override
  String get gymPassNotFound =>
      'No hay ningún QR en esa imagen. Prueba con otra más nítida o escribe el número.';

  @override
  String get gymPassName => 'Nombre del gimnasio';

  @override
  String get gymPassDefaultName => 'Mi gimnasio';

  @override
  String get gymPassCode => 'Código';

  @override
  String get gymPassFormat => 'Tipo de código';

  @override
  String get gymPassInvalid => 'Ese número no vale para este tipo de código';

  @override
  String get gymPassShowHint => 'Acércalo al lector. El brillo sube solo.';

  @override
  String get gymPassDeleted => 'Pase borrado';

  @override
  String get gymPassEdit => 'Editar pase';

  @override
  String get gymPassShow => 'Enseñar en la entrada';

  @override
  String get gymPassPrivate => 'Stays on your phone and in your own backups.';

  @override
  String get gymPassColor => 'Color';

  @override
  String get gymPassRescan => 'Leer el código otra vez';

  @override
  String get gymPassReading => 'Leyendo el código…';

  @override
  String get gymPassSettingHint => 'Tu tarjeta del gimnasio en el perfil';

  @override
  String get gymPassMember => 'Socio';

  @override
  String get widgetHintActivity => 'Tu mapa de días entrenados';

  @override
  String get widgetHintStats => 'Racha, volumen y sesiones de la semana';

  @override
  String get widgetHintBody => 'Los músculos que has trabajado';

  @override
  String get widgetHintToday => 'De un vistazo: ¿has entrenado hoy?';

  @override
  String get widgetHintWeek => 'Tu plan de la semana, día a día';

  @override
  String get supportHintBug => 'Cuéntame qué ha fallado, en GitHub';

  @override
  String get supportHintFeature => 'Propón una idea para la app';

  @override
  String get supportHintStar => 'Ayuda a que más gente la encuentre';

  @override
  String get supportHintCoffee => 'Apoya el desarrollo. Gratis y sin anuncios';

  @override
  String get bodyweightNoteHint => 'Añade una nota: cómo te sientes, qué estás probando… (opcional)';

  @override
  String exerciseUnitSwitch(String unit) {
    return 'Usar $unit en este ejercicio';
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
  String get repsTitle => 'REPS';

  @override
  String weightTitle(String unit) {
    return 'PESO ($unit)';
  }

  @override
  String get sessionComplete => 'ENTRENO REGISTRADO';

  @override
  String get finishHeadlinePr => 'Récord personal nuevo';

  @override
  String get finishHeadlineGoal => 'Objetivo semanal cumplido';

  @override
  String get finishHeadlineStreak => 'Racha viva';

  @override
  String get finishHeadlineDefault => 'Uno más en el saco';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs ejercicios',
      one: 'un ejercicio',
    );
    return 'Has levantado más que nunca en $_temp0. Ya está en tus récords.';
  }

  @override
  String get finishBodyGoal => 'Has hecho las sesiones que te propusiste esta semana.';

  @override
  String finishBodyStreak(int streak) {
    return '$streak días seguidos. Lo difícil es no parar.';
  }

  @override
  String get finishBodyDefault => 'Registrado y contado. Lo que mueve los números es la constancia.';

  @override
  String get vsLastTime => 'VS. LA ÚLTIMA VEZ';

  @override
  String get firstTime => 'Primera vez registrado';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n récords nuevos',
      one: '$n récord nuevo',
    );
    return '$_temp0';
  }

  @override
  String get duration => 'DURACIÓN';

  @override
  String get setsCaps => 'SERIES';

  @override
  String exerciseXofY(int i, int n) {
    return 'EJERCICIO $i DE $n';
  }

  @override
  String get decrease => 'Bajar';

  @override
  String get increase => 'Subir';

  @override
  String markSet(int n) {
    return 'Marcar la serie $n como hecha';
  }

  @override
  String get pauseWorkout => 'Pausar el entreno';

  @override
  String get resumeWorkout => 'Reanudar el entreno';

  @override
  String get discardTitle => '¿Descartar el entreno?';

  @override
  String get discardBody => 'Perderás las series de esta sesión.';

  @override
  String get keepTraining => 'Seguir entrenando';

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
  String get discard => 'Descartar';

  @override
  String get notifRestChannel => 'Temporizador de descanso';

  @override
  String get notifRestChannelWhy => 'Te avisa cuando termina el descanso entre series';

  @override
  String get notifAlertChannel => 'Temporizador de descanso (aviso)';

  @override
  String get notifAlertChannelWhy => 'Muestra un aviso en cuanto acaba el descanso';

  @override
  String get restOverTitle => 'Se acabó el descanso';

  @override
  String get restOverBody => 'A por ello, te espera la siguiente serie.';

  @override
  String get allTimeSessions => 'SESIONES';

  @override
  String get allTimeTime => 'TIEMPO';

  @override
  String get allTimeSets => 'SERIES';

  @override
  String get consistency => 'CONSTANCIA';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sesiones registradas',
      one: '$n sesión registrada',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'días', one: 'día');
    return 'racha de $n $_temp0';
  }

  @override
  String get bodyweight => 'PESO CORPORAL';

  @override
  String get logBodyweight => 'ANOTAR PESO';

  @override
  String get trackWeight => 'Sigue tu peso en el tiempo';

  @override
  String get muscleMap => 'MAPA MUSCULAR';

  @override
  String get bodyMap => 'Mapa corporal';

  @override
  String get days7 => '7D';

  @override
  String get days30 => '30D';

  @override
  String get days90 => '90D';

  @override
  String get days365 => '1A';

  @override
  String get daysAll => 'Todo';

  @override
  String get weeklyAvgTitle => 'Media por semana';

  @override
  String weekOfDate(String date) {
    return 'Semana del $date';
  }

  @override
  String weightChangeRange(String change) {
    return '$change en este periodo';
  }

  @override
  String get heatLow => 'Sin tocar';

  @override
  String get heatHigh => 'Volumen pleno';

  @override
  String get muscleMapEmpty => 'Registra una sesión y tu cuerpo se irá encendiendo aquí.';

  @override
  String get muscleSeeExercises => 'Ejercicios';

  @override
  String get muscleMapHint => 'Toca un músculo para ver lo que le ha tocado.';

  @override
  String muscleMapBehind(String names) {
    return 'Te estás dejando: $names';
  }

  @override
  String ofTarget(int pct) {
    return '$pct% del objetivo';
  }

  @override
  String get muscleSplit => 'REPARTO MUSCULAR';

  @override
  String get personalRecords => 'RÉCORDS PERSONALES';

  @override
  String get strength1rm => 'FUERZA · 1RM EST.';

  @override
  String get strengthEmpty => 'Registra un ejercicio dos veces y aquí saldrá su curva de fuerza.';

  @override
  String oneRmEst(String w) {
    return '1RM est. $w';
  }

  @override
  String get restDayShort => 'Descanso';

  @override
  String get restDay => 'Día de descanso, nada registrado.';

  @override
  String get delete => 'Borrar';

  @override
  String get deleteEntry => '¿Borrar esta anotación?';

  @override
  String deleteEntryBody(String name) {
    return '\"$name\" desaparecerá de este día, y de tus récords y gráficas.';
  }

  @override
  String get bodyweightHistory => 'HISTORIAL';

  @override
  String get exercisesCaps => 'EJERCICIOS';

  @override
  String get timeCaps => 'TIEMPO';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ejercicios en tu biblioteca',
      one: '$n ejercicio en tu biblioteca',
    );
    return '$_temp0';
  }

  @override
  String get searchExercises => 'Buscar ejercicios';

  @override
  String get muscleFilter => 'MÚSCULO';

  @override
  String get levelFilter => 'NIVEL';

  @override
  String get kindLabel => 'TIPO';

  @override
  String get kindStrength => 'Fuerza';

  @override
  String get kindCalisthenics => 'Calistenia';

  @override
  String get kindCardio => 'Cardio';

  @override
  String get kindStretch => 'Estiramientos';

  @override
  String get newExercise => 'NUEVO EJERCICIO';

  @override
  String get exerciseName => 'Nombre del ejercicio';

  @override
  String get equipmentLabel => 'MATERIAL';

  @override
  String get addExercise => 'AÑADIR EJERCICIO';

  @override
  String get advanced => 'AVANZADO';

  @override
  String get demoMedia => 'DEMOSTRACIÓN';

  @override
  String get addMedia => 'Añadir media';

  @override
  String get mediaHint => 'Imagen, GIF o vídeo';

  @override
  String get changeMedia => 'Cambiar';

  @override
  String get videoSelected => 'Vídeo seleccionado';

  @override
  String get favouritesOnly => 'Favoritos';

  @override
  String get noFavouritesYet => 'Aún no tienes favoritos';

  @override
  String get noFavouritesHint => 'Toca la estrella de un ejercicio para tenerlo aquí.';

  @override
  String get clearFilters => 'Quitar filtros';

  @override
  String get quickAddAmount => 'Cuánto has tomado';

  @override
  String get homeCardsTitle => 'Tarjetas de Inicio';

  @override
  String get homeCardsHint => 'Lo que enciendas sale en Inicio';

  @override
  String get homeCardFocus => 'Hoy';

  @override
  String get homeCardSteps => 'Pasos';

  @override
  String get homeCardWeek => 'Esta semana';

  @override
  String get homeCardRoutines => 'Rutinas';

  @override
  String get homeCardRecommended => 'Recomendados';

  @override
  String get textSizeSetting => 'Tamaño del texto';

  @override
  String get textSizeSmall => 'Pequeño';

  @override
  String get textSizeNormal => 'Normal';

  @override
  String get textSizeLarge => 'Grande';

  @override
  String get textSizeHint => 'Además del tamaño de letra del móvil';

  @override
  String get calmMotionSetting => 'Reducir animaciones';

  @override
  String get calmMotionHint => 'Las pantallas aparecen sin deslizarse';

  @override
  String get dishArchive => 'Archivar';

  @override
  String get dishUnarchive => 'Recuperar';

  @override
  String get dishArchivedToast => 'Plato archivado';

  @override
  String get filterShowLabel => 'Mostrar';

  @override
  String get noExercisesFound => 'Sin resultados';

  @override
  String get noExercisesHint => 'Prueba otra búsqueda o quita los filtros.';

  @override
  String get personalRecord => 'RÉCORD PERSONAL';

  @override
  String get history => 'HISTORIAL';

  @override
  String get noHistory => 'Aún no hay sesiones. Entrena este ejercicio para crear historial.';

  @override
  String get notes => 'NOTAS';

  @override
  String get notePlaceholder => 'Claves, montaje, cómo te fue…';

  @override
  String notHere(String gear, String place) {
    return 'En $place no tienes $gear';
  }

  @override
  String get notHereWhy => 'Cámbialo por algo que sí puedas cargar hoy.';

  @override
  String get altHere => 'LO QUE SÍ PUEDES HACER AQUÍ';

  @override
  String get places => 'MIS SITIOS';

  @override
  String get placesHint => 'Di qué hay en cada sitio y la biblioteca te enseña solo lo que puedes hacer ahí.';

  @override
  String get placeAll => 'En cualquier sitio';

  @override
  String get placeNew => 'Nuevo sitio';

  @override
  String get placeNamePlaceholder => 'Casa, gimnasio, el parque…';

  @override
  String get placeGearLabel => 'QUÉ HAY AHÍ';

  @override
  String placeExercises(int n) {
    return '$n ejercicios aquí';
  }

  @override
  String get placeEmptyTitle => 'Entrena donde estés';

  @override
  String get placeEmptyBody =>
      'Un sitio es la lista de lo que tienes ahí. Elige uno para empezar y lo retocas luego.';

  @override
  String get placeDeleteTitle => 'Borrar sitio';

  @override
  String get placeDeleteBody => 'Se va solo el sitio. Tus ejercicios y tus sesiones se quedan.';

  @override
  String get placeGym => 'Gimnasio';

  @override
  String get placeHome => 'Casa';

  @override
  String get placeOutdoors => 'Al aire libre';

  @override
  String get placeFilterLabel => 'SITIO';

  @override
  String get noGearOnly => 'Sin material';

  @override
  String placeActive(String name) {
    return 'Entrenando en $name';
  }

  @override
  String get journal => 'DIARIO';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n notas',
      one: '1 nota',
      zero: 'Sin notas',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => 'Nota';

  @override
  String get noteKindPlan => 'Plan';

  @override
  String get noteKindDone => 'Logro';

  @override
  String get noteKindPain => 'Molestia';

  @override
  String get noteFilterAll => 'Todas';

  @override
  String get newNote => 'Nueva nota';

  @override
  String get editNote => 'Editar nota';

  @override
  String get addNote => 'AÑADIR NOTA';

  @override
  String get noteEmptyTitle => 'Todavía no has escrito nada';

  @override
  String get noteEmptyBody =>
      'Claves, planes para la próxima, cómo te fue la sesión. Con fotos o vídeo si quieres.';

  @override
  String get noteNoneForExercise => 'Aún no hay notas en este ejercicio.';

  @override
  String get noteKindLabel => 'TIPO';

  @override
  String get noteTextLabel => 'NOTA';

  @override
  String get noteDateLabel => 'FECHA';

  @override
  String get noteExerciseLabel => 'EJERCICIO';

  @override
  String get noteMediaLabel => 'FOTOS Y VÍDEO';

  @override
  String get noteGeneral => 'Sin ejercicio';

  @override
  String get noteAttach => 'Adjuntar';

  @override
  String get noteRemoveMedia => 'Quitar adjunto';

  @override
  String get deleteNoteTitle => 'Borrar nota';

  @override
  String get deleteNoteBody => 'La nota y todo lo que lleve adjunto se van para siempre.';

  @override
  String get noteToday => 'Hoy';

  @override
  String get noteYesterday => 'Ayer';

  @override
  String get noteAllNotes => 'Todas las notas';

  @override
  String get noteCalendar => 'Calendario';

  @override
  String get noteNoneOnDay => 'Nada escrito este día';

  @override
  String get noteAddOnDay => 'Nota en este día';

  @override
  String get notePrevMonth => 'Mes anterior';

  @override
  String get noteNextMonth => 'Mes siguiente';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n notas este mes',
      one: '1 nota este mes',
      zero: 'Ninguna nota este mes',
    );
    return '$_temp0';
  }

  @override
  String get measures => 'MEDIDAS';

  @override
  String get measuresHint => 'Del cuello al gemelo: mira cómo cambia tu cuerpo, no solo la barra.';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n medidas',
      one: '1 medida',
      zero: 'Sin anotar',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => 'Sin anotar';

  @override
  String get measureHistory => 'HISTORIAL';

  @override
  String get measureNeck => 'Cuello';

  @override
  String get measureShoulders => 'Hombros';

  @override
  String get measureChest => 'Pecho';

  @override
  String get measureArm => 'Brazo';

  @override
  String get measureForearm => 'Antebrazo';

  @override
  String get measureWaist => 'Cintura';

  @override
  String get measureHips => 'Cadera';

  @override
  String get measureThigh => 'Muslo';

  @override
  String get measureCalf => 'Gemelo';

  @override
  String get measureBodyfat => 'Grasa corporal';

  @override
  String get timeline => 'EVOLUCIÓN';

  @override
  String get hidePhotos => 'Ocultar fotos';

  @override
  String get showPhotos => 'Mostrar fotos';

  @override
  String get timelineHint => 'Misma pose, mismo sitio, misma luz. Dentro de un año no te lo vas a creer.';

  @override
  String get timelineEmptyTitle => 'Tu primera foto pone el contador en marcha';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fotos',
      one: '1 foto',
      zero: 'Sin fotos',
    );
    return '$_temp0';
  }

  @override
  String get poseFront => 'Frente';

  @override
  String get poseSide => 'Perfil';

  @override
  String get poseBack => 'Espalda';

  @override
  String get photoEvery => 'RECORDÁRMELO';

  @override
  String photoEveryDays(int n) {
    return 'Cada $n días';
  }

  @override
  String get photoEveryOff => 'Nunca';

  @override
  String get timelineEvery => 'AGRUPAR CADA';

  @override
  String get custom => 'Otro';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'La próxima foto en $n días',
      one: 'La próxima foto, mañana',
    );
    return '$_temp0';
  }

  @override
  String get photoDueNow => 'Toca foto: hazla hoy';

  @override
  String get addTodayPhotos => 'AÑADIR LAS DE HOY';

  @override
  String posePhoto(String pose) {
    return 'Foto de $pose';
  }

  @override
  String get compare => 'COMPARAR';

  @override
  String get compareNeedTwo => 'Con tu próxima foto verás aquí el antes y el después.';

  @override
  String dayNumber(int n) {
    return 'Día $n';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n días de diferencia',
      one: '1 día de diferencia',
      zero: 'El mismo día',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => 'Borrar este día';

  @override
  String get deleteDayBody => 'Sus fotos se van con él, para siempre.';

  @override
  String get timelinePhotos => 'Fotos';

  @override
  String get timelineBody => 'Muñeco';

  @override
  String get timelineBodyEmpty => 'Entrena y tu mapa muscular se va llenando aquí, sin subir ninguna foto.';

  @override
  String get timelineBodyHint => 'Sale de tus propias series, no hay nada que subir.';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sesiones',
      one: '1 sesión',
      zero: 'Sin sesiones',
    );
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => 'Fotos de progreso';

  @override
  String get notifPhotoChannelWhy => 'Un aviso cuando toca la siguiente foto de progreso.';

  @override
  String get notifPhotoTitle => 'Toca foto de progreso';

  @override
  String notifPhotoBody(int n) {
    return '$n días desde la última. Misma pose, misma luz.';
  }

  @override
  String get share => 'COMPARTIR';

  @override
  String get sharePick => '¿Qué quieres enseñar?';

  @override
  String get shareStreak => 'Racha y constancia';

  @override
  String get shareBody => 'Músculos trabajados';

  @override
  String get shareCompare => 'Antes y después';

  @override
  String get shareHint => 'La lámina se monta en tu móvil. No sale nada hasta que tú elijas dónde va.';

  @override
  String get shareFailed => 'No se ha podido montar la lámina';

  @override
  String get shareWeekOf => 'ÚLTIMOS 7 DÍAS';

  @override
  String get shareStreakLabel => 'DÍAS DE RACHA';

  @override
  String get shareSessionsLabel => 'SESIONES';

  @override
  String get shareVolumeLabel => 'VOLUMEN';

  @override
  String get restForExercise => 'DESCANSO DE ESTE EJERCICIO';

  @override
  String get restUsingDefault => 'El que tienes por defecto';

  @override
  String get restCustom => 'Solo para este';

  @override
  String get setType => 'TIPO DE SERIE';

  @override
  String get setTypeNormal => 'Efectiva';

  @override
  String get setTypeWarmup => 'Calentamiento';

  @override
  String get setTypeDrop => 'Drop set';

  @override
  String get setTypeFailure => 'Al fallo';

  @override
  String get addWarmup => 'CALENTAR';

  @override
  String platesPerSide(String plates) {
    return 'Por lado: $plates';
  }

  @override
  String get howTo => 'CÓMO SE HACE';

  @override
  String get similar => 'SIMILARES';

  @override
  String get primaryLabel => 'PRINCIPAL';

  @override
  String get secondaryLabel => 'SECUNDARIOS';

  @override
  String get none => 'Ninguno';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n series', one: '$n serie');
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return '$v de volumen';
  }

  @override
  String get weeklyPlan => 'PLAN SEMANAL';

  @override
  String get yourRoutines => 'TUS RUTINAS';

  @override
  String get noRoutines => 'Aún no hay rutinas. Crea una y añade tus ejercicios.';

  @override
  String get newRoutine => 'NUEVA RUTINA';

  @override
  String get routineName => 'Nombre de la rutina';

  @override
  String get schedule => 'PROGRAMAR';

  @override
  String get addFromList => 'Añade ejercicios de la lista de abajo.';

  @override
  String get addExercises => 'Añadir ejercicios';

  @override
  String get deleteRoutine => '¿Borrar esta rutina?';

  @override
  String exercisesWithCount(int n) {
    return 'EJERCICIOS · $n';
  }

  @override
  String setDay(String day) {
    return 'PONER $day';
  }

  @override
  String get newRoutineName => 'Rutina nueva';

  @override
  String get dragToReorder => 'Arrastra el asa de puntos para reordenar: es el orden en que entrenas.';

  @override
  String reorderHandle(String name) {
    return 'Reordenar $name';
  }

  @override
  String get removeFromRoutine => 'Quitar de la rutina';

  @override
  String get dropExercise => '¿Quitar este ejercicio?';

  @override
  String dropExerciseBody(String name) {
    return '\"$name\" sale de este entreno. No se pierde nada de lo anotado.';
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
  String get drop => 'Quitar';

  @override
  String get resetData => 'Borrar todos mis datos';

  @override
  String get resetTitle => '¿Borrar todo?';

  @override
  String get resetBody =>
      'Sesiones, récords, rutinas, notas y perfil. No tiene vuelta atrás: exporta una copia antes si crees que la querrás.';

  @override
  String get resetConfirm => 'Borrar todo';

  @override
  String get resetDone => 'Todos los datos borrados';

  @override
  String get support => 'APOYO';

  @override
  String get reportBug => 'Informar de un fallo';

  @override
  String get requestFeature => 'Pedir una función';

  @override
  String get starOnGithub => 'Dar una estrella en GitHub';

  @override
  String get buyCoffee => 'Invítame a un café';

  @override
  String get cantOpenLink => 'No he podido abrir el enlace';

  @override
  String get theme => 'Tema';

  @override
  String get darkTheme => 'Oscuro';

  @override
  String get lightTheme => 'Claro';

  @override
  String get amoledTheme => 'Negro AMOLED';

  @override
  String get editDuration => 'Duración del entreno';

  @override
  String get sessionName => 'Nombre del entreno';

  @override
  String get nameWorkout => 'Ponle nombre';

  @override
  String get sessionNameHint => 'Ej.: Pierna, Empuje, Cuerpo entero';

  @override
  String get secondaryPickHint => 'Toca los otros músculos que trabaja este ejercicio.';

  @override
  String get languageLabel => 'Idioma';

  @override
  String get unitsLabel => 'Unidades';

  @override
  String get restTimer => 'Descanso';

  @override
  String get alarmBlockedTitle => 'Las notificaciones están apagadas';

  @override
  String get alarmBlockedBody => 'La alarma de descanso no sonará con la pantalla bloqueada';

  @override
  String get alarmBlockedAction => 'ACTIVAR';

  @override
  String get alarmSound => 'Sonido de alarma';

  @override
  String get alarmDefaultName => 'Por defecto';

  @override
  String get alarmSoundHint => 'Pon el tuyo, hasta 15 segundos';

  @override
  String get alarmChoose => 'Elegir un sonido…';

  @override
  String get alarmPreview => 'Escuchar el actual';

  @override
  String get alarmReset => 'Volver al de por defecto';

  @override
  String get alarmTooLong => 'Ese sonido dura más de 15 segundos';

  @override
  String get alarmInvalid => 'No he podido leer ese audio';

  @override
  String alarmChanged(String name) {
    return 'Sonido cambiado a «$name»';
  }

  @override
  String get alarmChangedDefault => 'De vuelta al sonido de fábrica';

  @override
  String get addActivityWidget => 'Añadir widget de actividad';

  @override
  String get addStatsWidget => 'Añadir widget de estadísticas';

  @override
  String get pinUnsupported => 'Añádelo desde el menú de widgets de tu lanzador';

  @override
  String get background => 'Fondo';

  @override
  String get bgNone => 'Ninguno';

  @override
  String get bgDots => 'Puntos';

  @override
  String get bgGrid => 'Rejilla';

  @override
  String get exportCsv => 'Exportar entrenos (CSV)';

  @override
  String get exportBackup => 'Exportar copia (ZIP)';

  @override
  String get importBackup => 'Importar copia';

  @override
  String get importHint =>
      'Elige una copia .zip (o el .json antiguo) exportada de StrideLift. Reemplazará tus datos actuales, media incluido.';

  @override
  String get import => 'Importar';

  @override
  String get chooseFile => 'Elegir archivo';

  @override
  String get importFromApp => 'Importar de otra app';

  @override
  String get importUnknownFormat => 'Ese archivo necesita columnas de fecha, ejercicio, repeticiones y peso';

  @override
  String get importZipNoWeights => 'Ese zip no trae ningún fichero de peso';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pesajes importados',
      one: '$n pesaje importado',
    );
    return '$_temp0';
  }

  @override
  String get importReadFailed => 'No he podido leer ese archivo';

  @override
  String get importUnitTitle => '¿En qué unidad está ese archivo?';

  @override
  String get importUnitBody => 'Esta exportación no dice en qué unidad están los pesos.';

  @override
  String get importNothing => 'Nada nuevo que importar';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sesiones importadas',
      one: '$n sesión importada',
    );
    return '$_temp0';
  }

  @override
  String get aboutGymmane => 'Sobre StrideLift';

  @override
  String get yourProfile => 'TU PERFIL';

  @override
  String get autofills => 'Rellena las calculadoras';

  @override
  String get onbUnitsWhy => 'Para pesos, medidas y distancias. Puedes cambiarlo cuando quieras en Ajustes.';

  @override
  String get nameLabel => 'NOMBRE';

  @override
  String get sexLabel => 'SEXO';

  @override
  String get macroProtein => 'PROTEÍNA';

  @override
  String get macroCarbs => 'CARBOS';

  @override
  String get macroFat => 'GRASA';

  @override
  String get male => 'Hombre';

  @override
  String get female => 'Mujer';

  @override
  String get ageLabel => 'EDAD';

  @override
  String get birthDate => 'Fecha de nacimiento';

  @override
  String get heightLabel => 'ALTURA';

  @override
  String get weightLabel => 'PESO';

  @override
  String get weeklyGoal => 'OBJETIVO SEMANAL';

  @override
  String get activityLabel => 'ACTIVIDAD';

  @override
  String get addPhoto => 'Añadir foto';

  @override
  String get removePhoto => 'Quitar foto';

  @override
  String get takePhoto => 'Hacer una foto';

  @override
  String get chooseGallery => 'Elegir de la galería';

  @override
  String get backupImported => 'Copia importada';

  @override
  String get backupFailed => 'No he podido leer esa copia';

  @override
  String get nothingToExport => 'Nada que exportar aún: registra una sesión';

  @override
  String calculatorsCount(int n) {
    return '$n calculadoras para tu entreno';
  }

  @override
  String get result => 'RESULTADO';

  @override
  String get weightLifted => 'PESO LEVANTADO';

  @override
  String get repsPerformed => 'REPS HECHAS';

  @override
  String get neck => 'CUELLO';

  @override
  String get waist => 'CINTURA';

  @override
  String get hip => 'CADERA (mujeres)';

  @override
  String get targetWeight => 'PESO OBJETIVO';

  @override
  String get workingWeight => 'PESO DE TRABAJO';

  @override
  String get activityLevel => 'NIVEL DE ACTIVIDAD';

  @override
  String get barWeight => 'PESO DE LA BARRA';

  @override
  String get perSide => 'POR LADO';

  @override
  String get justTheBar => 'Solo la barra.';

  @override
  String perSideCount(int n) {
    return '× $n por lado';
  }

  @override
  String get toolNameRm => '1RM';

  @override
  String get toolNameBmi => 'IMC';

  @override
  String get toolNameCal => 'Calorías';

  @override
  String get toolNameBf => 'Grasa corporal';

  @override
  String get toolNamePlate => 'Discos';

  @override
  String get toolNameWarmup => 'Calentamiento';

  @override
  String get toolTitleRm => 'Calculadora de 1RM';

  @override
  String get toolTitleBmi => 'Calculadora de IMC';

  @override
  String get toolTitleCal => 'Calorías y macros';

  @override
  String get toolTitleBf => '% de grasa corporal';

  @override
  String get toolTitlePlate => 'Calculadora de discos';

  @override
  String get toolTitleWarmup => 'Series de calentamiento';

  @override
  String get toolHintRm => 'Máximo estimado a 1 repetición (fórmula de Epley)';

  @override
  String get toolHintCal => 'Mantenimiento diario estimado';

  @override
  String get toolHintBf => 'Estimación por el método US Navy';

  @override
  String get toolHintPlate => 'Peso total de la barra';

  @override
  String get toolHintWarmup => 'Peso de trabajo objetivo';

  @override
  String get toolDescRm => 'Máximo estimado a 1 repetición';

  @override
  String get toolDescBmi => 'Índice de masa corporal';

  @override
  String get toolDescCal => 'Calorías y macros';

  @override
  String get toolDescBf => 'Porcentaje de grasa corporal';

  @override
  String get toolDescPlate => 'Qué discos poner en la barra';

  @override
  String get toolDescWarmup => 'Series de aproximación';

  @override
  String get bmiUnderweight => 'Bajo peso';

  @override
  String get bmiNormal => 'Normal';

  @override
  String get bmiOverweight => 'Sobrepeso';

  @override
  String get bmiObese => 'Obesidad';

  @override
  String get actSedentary => 'Sedentario';

  @override
  String get actLight => 'Ligero';

  @override
  String get actActive => 'Activo';

  @override
  String get actModerate => 'Moderado';

  @override
  String get actSedentaryHint => 'Trabajo sentado y poco o ningún entreno';

  @override
  String get actLightHint => 'Entrenas 1 o 2 días a la semana';

  @override
  String get actModerateHint => 'Entrenas de 3 a 5 días a la semana';

  @override
  String get actActiveHint => 'Entrenas 6 o 7 días a la semana o tienes un trabajo físico';

  @override
  String activityFromWorkouts(String level) {
    return 'Tus entrenos dicen: $level';
  }

  @override
  String get activityUse => 'Usar';

  @override
  String get muscleChest => 'Pecho';

  @override
  String get muscleBack => 'Espalda';

  @override
  String get muscleLowerBack => 'Lumbares';

  @override
  String get muscleShoulders => 'Hombros';

  @override
  String get muscleBiceps => 'Bíceps';

  @override
  String get muscleTriceps => 'Tríceps';

  @override
  String get muscleForearm => 'Antebrazo';

  @override
  String get muscleTrapezius => 'Trapecio';

  @override
  String get muscleAbdomen => 'Abdomen';

  @override
  String get muscleObliques => 'Oblicuos';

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
  String get muscleQuads => 'Cuádriceps';

  @override
  String get muscleHamstrings => 'Isquiotibiales';

  @override
  String get muscleGlutes => 'Glúteos';

  @override
  String get muscleCalves => 'Gemelos';

  @override
  String get mgChest => 'Pecho';

  @override
  String get mgBack => 'Espalda';

  @override
  String get mgLegs => 'Piernas';

  @override
  String get mgShoulders => 'Hombros';

  @override
  String get mgArms => 'Brazos';

  @override
  String get mgCore => 'Core';

  @override
  String get equipBarbell => 'Barra';

  @override
  String get equipDumbbell => 'Mancuerna';

  @override
  String get equipCable => 'Polea';

  @override
  String get equipMachine => 'Máquina';

  @override
  String get equipBodyweight => 'Peso corporal';

  @override
  String get equipWeighted => 'Con lastre';

  @override
  String get equipBand => 'Goma';

  @override
  String get equipKettlebell => 'Kettlebell';

  @override
  String get equipRings => 'Anillas';

  @override
  String get equipOther => 'Otro';

  @override
  String get diffBeginner => 'Principiante';

  @override
  String get diffAdvanced => 'Avanzado';

  @override
  String get diffIntermediate => 'Intermedio';

  @override
  String get about => 'ACERCA DE';

  @override
  String version(String v) {
    return 'Versión $v';
  }

  @override
  String get freeForever => 'Gratis para siempre';

  @override
  String get freeForeverWhy => 'Sin suscripción, sin anuncios, nada escondido tras un muro de pago.';

  @override
  String get fullyOffline => 'Private by default';

  @override
  String get fullyOfflineWhy =>
      'No account needed. Your data stays on this phone and in your own backups. Only if you join Friends, the numbers you choose, your messages and your posts go online.';

  @override
  String get yoursToTake => 'Tus datos son tuyos';

  @override
  String get yoursToTakeWhy => 'Expórtalos a CSV cuando quieras, y bórralos todos de un toque.';

  @override
  String get whatsInside => 'QUÉ LLEVA DENTRO';

  @override
  String exercisesInside(int n) {
    return '$n ejercicios';
  }

  @override
  String get exercisesInsideWhy => 'Cada uno con su animación y sus instrucciones paso a paso.';

  @override
  String get calculatorsInside => '10 calculadoras';

  @override
  String get calculatorsInsideWhy =>
      '1RM, discos, IMC, calorías, grasa, FFMI, calentamiento, peso por RPE y puntuaciones de fuerza DOTS y Wilks, todas con fórmulas publicadas.';

  @override
  String get mathInside => 'Cuentas honestas';

  @override
  String get mathInsideWhy =>
      'El volumen, los récords y la racha salen de tus series. Aquí no hay nada decorativo.';

  @override
  String get aboutToolsTitle => 'Calculadoras';

  @override
  String get aboutToolsWhy => '1RM, discos, calorías y más, cada una con su fórmula.';

  @override
  String get aboutContact => 'Contacto y apoyo';

  @override
  String get writeToMe => 'Escríbeme';

  @override
  String get streakCaps => 'RACHA';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'días', one: 'día');
    return '$_temp0';
  }

  @override
  String get reset => 'REINICIAR';

  @override
  String get welcomeKicker => 'TE DAMOS LA BIENVENIDA A';

  @override
  String get welcomeBlurb =>
      'Lifting, running, food, sleep and mood in one place. Your data stays on your phone, and nothing costs money.';

  @override
  String get welcomeStart => 'EMPEZAR';

  @override
  String onbStep(int i, int n) {
    return 'PASO $i DE $n';
  }

  @override
  String get onbNameTitle => '¿Cómo te llamamos?';

  @override
  String get onbNameHint => 'Tu nombre';

  @override
  String get onbPhotoAdd => 'Añadir foto';

  @override
  String get onbPhotoChange => 'Cambiar foto';

  @override
  String get onbPhotoTitle => 'Ponle cara a tu perfil';

  @override
  String get onbPhotoWhy =>
      'Optional. It stays on your phone and in your own backups. You can change it any time from your profile.';

  @override
  String get onbPhotoLater => 'MÁS TARDE';

  @override
  String get onbNameWhy => 'Only used to greet you. It stays on your phone and in your own backups.';

  @override
  String get onbBodyTitle => 'Cuatro números';

  @override
  String get onbBodyWhy => 'Alimentan las calculadoras. Puedes cambiarlos cuando quieras en Ajustes.';

  @override
  String get onbGoalTitle => '¿Cuántas veces entrenas?';

  @override
  String get onbGoalWhy => 'Define tu anillo de objetivo semanal. Sé sincero, no ambicioso.';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sesiones por semana',
      one: '$n sesión por semana',
    );
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => '¿Kilos o libras?';

  @override
  String get next => 'SIGUIENTE';

  @override
  String get back => 'ATRÁS';

  @override
  String get skip2 => 'Saltar';

  @override
  String get madeWithLoveBy => 'HECHO CON AMOR POR';

  @override
  String get sourceCode => 'CÓDIGO FUENTE';

  @override
  String get suggested => 'SUGERIDOS';

  @override
  String get results => 'RESULTADOS';

  @override
  String get noMatches => 'Ningún ejercicio coincide con la búsqueda.';

  @override
  String get tapToEdit => 'Toca el lápiz para corregir algo mal anotado, o la papelera para quitarlo.';

  @override
  String get editEntry => 'Editar';

  @override
  String get editEntryHint => 'Corrige las repeticiones o el peso de cualquier serie.';

  @override
  String get removeSet => 'Quitar serie';

  @override
  String get continueWorkout => 'CONTINUAR';

  @override
  String get continueWorkoutBody =>
      'El entreno vuelve a estar en curso, con sus series ya marcadas. Al terminarlo se guarda otra vez en su día.';

  @override
  String get addBodyWidget => 'Añadir widget de músculos';

  @override
  String get repsOnly => 'Solo repeticiones';

  @override
  String get repsOnlyHint => 'Anota este ejercicio sin peso.';

  @override
  String get eachSide => 'Cada lado';

  @override
  String get eachSideHint => 'El tiempo corre una vez por lado y el descanso empieza tras los dos.';

  @override
  String get useDefaultArt => 'Volver al dibujo original';

  @override
  String daysShort(int n) {
    return '${n}d';
  }

  @override
  String get focusCard => 'El foco de hoy';

  @override
  String get autoAdvance => 'Pasar al siguiente solo';

  @override
  String get keepScreenOn => 'Mantener la pantalla encendida al entrenar';

  @override
  String get hrStrapSetting => 'Pulsómetro';

  @override
  String get hrStrapHint => 'Una banda o un reloj que emita tu pulso por Bluetooth';

  @override
  String get hrStrapConnect => 'Conectar';

  @override
  String get hrStrapForgetTitle => '¿Olvidar este pulsómetro?';

  @override
  String get hrStrapForgetBody => 'StrideLift dejará de leer su pulso en los entrenos.';

  @override
  String get hrStrapForget => 'Olvidar';

  @override
  String get lockWorkout => 'Bloquear la pantalla';

  @override
  String get unlockWorkout => 'Desbloquear';

  @override
  String get holdToUnlock => 'Mantén pulsado para desbloquear';

  @override
  String get liveChannel => 'Entreno en curso';

  @override
  String get liveChannelWhy => 'Muestra el ejercicio, la serie y el descanso mientras entrenas';

  @override
  String liveSet(int n, int total) {
    return 'Serie $n de $total';
  }

  @override
  String get liveResting => 'Descansando';

  @override
  String get liveAllDone => 'Series completadas';

  @override
  String get autoAdvanceHint => 'Pasa al siguiente al acabar';

  @override
  String get placePlates => 'Discos y barra';

  @override
  String get platesAll => 'Todo disponible';

  @override
  String platesOwned(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n medidas', one: '$n medida');
    return '$_temp0';
  }

  @override
  String get platePairs => 'PAREJAS';

  @override
  String plateAchievable(String w) {
    return 'Lo más cerca que puedes cargar: $w';
  }

  @override
  String get autoWarmup => 'Empezar con calentamiento';

  @override
  String get autoWarmupHint => 'Añade las series de calentamiento al abrir el entreno.';

  @override
  String get trainReminder => 'Aviso para entrenar';

  @override
  String get trainReminderHint => 'Un aviso a esta hora, solo los días que tengas rutina.';

  @override
  String get reminderExactTime => 'Hora exacta';

  @override
  String get toastSoundSetting => 'Sonido de los avisos';

  @override
  String get toastSoundHint => 'Un toque suave con cada aviso';

  @override
  String get notifTrainChannel => 'Aviso para entrenar';

  @override
  String get notifTrainChannelWhy => 'Un toque para entrenar los días que has planeado.';

  @override
  String get notifTrainTitle => 'Toca entrenar';

  @override
  String get notifTrainBody => 'Tu rutina te está esperando.';

  @override
  String get planIntro => 'Hazme una rutina de entrenamiento usando solo los ejercicios de esta lista.';

  @override
  String get planFormat => 'Responde solo con JSON, con esta forma:';

  @override
  String get planNothing => 'Ningún ejercicio de ese archivo está en tu biblioteca';

  @override
  String get planFailed => 'Ese archivo no es una rutina que se pueda leer';

  @override
  String get routineGroup => 'Grupo';

  @override
  String get newGroup => 'Grupo nuevo';

  @override
  String get noGroup => 'Sin grupo';

  @override
  String get groupNameHint => 'Empuje / Tirón / Pierna, 5×5…';

  @override
  String get filters => 'Filtros';

  @override
  String get setsPlannedHint =>
      'Elige cuántas series quieres de cada uno. El entreno se abre con ellas puestas.';

  @override
  String get nextTime => 'SIGUIENTE';

  @override
  String get nextHold => 'el mismo peso hasta cumplir todas las repes';

  @override
  String get bgPhoto => 'Tu foto';

  @override
  String get bgPhotoPick => 'Elegir una foto';

  @override
  String get bgPhotoChange => 'Cambiar la foto';

  @override
  String get bgPhotoRemove => 'Quitar la foto';

  @override
  String get bgDim => 'CUÁNTO OSCURECE';

  @override
  String get dimSoft => 'Suave';

  @override
  String get dimMedium => 'Media';

  @override
  String get dimStrong => 'Fuerte';

  @override
  String get bgPhotoHint => 'Va detrás de todo, oscurecida para que la app se siga leyendo.';

  @override
  String get reminderSmart => 'Inteligente';

  @override
  String get reminderFixed => 'Hora fija';

  @override
  String get reminderSmartHint =>
      'Usa los días y la hora a los que sueles entrenar, y calla si ese día ya entrenaste.';

  @override
  String get reminderSmartEmpty => 'Entrena unas cuantas veces más y aprenderá tus días.';

  @override
  String habitFocus(String day) {
    return 'lo que sueles hacer los $day';
  }

  @override
  String get duplicateRoutine => 'Duplicar la rutina';

  @override
  String copySuffix(String name) {
    return '$name (copia)';
  }

  @override
  String get saveAsRoutine => 'GUARDAR COMO RUTINA';

  @override
  String get savedAsRoutine => 'Guardada como rutina';

  @override
  String get templates => 'Planes hechos';

  @override
  String get templatesHint =>
      'Programas clásicos, montados con tu propia biblioteca. Luego puedes cambiar lo que quieras.';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rutinas añadidas',
      one: '$n rutina añadida',
    );
    return '$_temp0';
  }

  @override
  String get tplFullbody => 'Tres días de cuerpo entero a la semana. Por el que se empieza.';

  @override
  String get tplPpl => 'Empuje, tirón y pierna. Tres o seis días a la semana.';

  @override
  String get tplArnold => 'Pecho y espalda, hombros y brazos, pierna. El clásico de seis días.';

  @override
  String get tplUpperlower => 'Tren superior e inferior, cuatro días a la semana.';

  @override
  String get tplStronglifts => 'Dos entrenos, cinco series de cinco, alternando.';

  @override
  String get tplStartingstrength => 'Sentadilla todos los días, dos entrenos que se alternan.';

  @override
  String get tplHome => 'Nada más que una barra de la que colgarse y el suelo.';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n días', one: '$n día');
    return '$_temp0';
  }

  @override
  String get logRpe => 'Anotar el esfuerzo (RPE)';

  @override
  String get rpeHint => '10 es no poder con una más; 8, que te sobraban dos.';

  @override
  String get superset => 'Superserie';

  @override
  String get supersetLink => 'Encadenar con el siguiente';

  @override
  String get supersetUnlink => 'Separar del siguiente';

  @override
  String get supersetHint => 'Sin descanso entre los ejercicios encadenados: pasas directo al siguiente.';

  @override
  String get jumpSet => 'Series alternas';

  @override
  String get jumpSetHint =>
      'Descansas también después de cada ejercicio encadenado y luego pasas al siguiente.';

  @override
  String get jumpSetLink => 'Convertir en series alternas';

  @override
  String get aiRoutine => 'Rutina con IA';

  @override
  String get aiIntro =>
      'StrideLift never talks to an AI. You take your exercise list out, you paste it into whatever assistant you already use, and you bring its answer back in.';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nombres no estaban en tu biblioteca',
      one: '1 nombre no estaba en tu biblioteca',
    );
    return '$_temp0';
  }

  @override
  String get importApps => 'Qué apps lee';

  @override
  String get importOtherCsv => 'Cualquier otro CSV con fecha, ejercicio, repeticiones y peso';

  @override
  String get importAppsHint =>
      'Tus entrenos se suman a lo que ya tienes. No se reemplaza nada y los que ya importaste se saltan.';

  @override
  String get importAskApp => '¿Necesitas otra app? Pídemela';

  @override
  String get awardFirstStepName => 'Primer paso';

  @override
  String get awardFirstStepLine => 'Bienvenido a StrideLift. Esta te la regala la casa.';

  @override
  String get awardFirstWorkoutName => 'Primer entreno';

  @override
  String get awardFirstWorkoutLine => 'El primero ya está guardado. Ese es el difícil.';

  @override
  String get awardFirstRoutineName => 'Primera rutina';

  @override
  String get awardFirstRoutineLine => 'Ya tienes un plan al que volver.';

  @override
  String get awardFirstRecordName => 'Primer récord';

  @override
  String get awardFirstRecordLine => 'Has superado tu mejor marca en un ejercicio.';

  @override
  String get awardStreak3Name => 'Tres seguidos';

  @override
  String get awardStreak3Line => 'Tres días seguidos. Así empieza todo.';

  @override
  String get awardTonne1Name => 'Una tonelada';

  @override
  String get awardTonne1Line => 'Mil kilos levantados entre todas tus series.';

  @override
  String get awardSets100Name => 'Cien series';

  @override
  String get awardSets100Line => 'Cien series completadas, una a una.';

  @override
  String get awardHours10Name => 'Diez horas';

  @override
  String get awardHours10Line => 'Diez horas de entreno con el cronómetro en marcha.';

  @override
  String get awardWorkouts50Name => 'Cincuenta entrenos';

  @override
  String get awardWorkouts50Line => 'Cincuenta sesiones a tus espaldas.';

  @override
  String get awardHours50Name => 'Cincuenta horas';

  @override
  String get awardHours50Line => 'Cincuenta horas dentro del gimnasio.';

  @override
  String get awardsTitle => 'Medallas';

  @override
  String get yearTitle => 'Tu año';

  @override
  String get yearBestMonth => 'Mejor mes';

  @override
  String get yearMonths => 'meses';

  @override
  String get awardSpinHint => 'Arrastra la medalla para girarla';

  @override
  String get awardUnlocked => 'Nuevo logro desbloqueado';

  @override
  String get medalNotYet => 'Not yet';

  @override
  String medalNotYetOf(String name) {
    return '$name, not yet';
  }

  @override
  String get awardNice => '¡Genial!';

  @override
  String get awardSaveImage => 'Guardar imagen';

  @override
  String get awardSaved => 'Guardada en tu galería';

  @override
  String get awardStreak7Name => 'Siete días';

  @override
  String get awardStreak7Line => 'Una semana entera sin fallar un día.';

  @override
  String get awardStreak30Name => 'Treinta días';

  @override
  String get awardStreak30Line => 'Un mes seguido. Esto ya es costumbre.';

  @override
  String get awardWorkouts100Name => 'Cien entrenos';

  @override
  String get awardWorkouts100Line => 'Cien sesiones registradas de principio a fin.';

  @override
  String get awardTonnes100Name => 'Cien toneladas';

  @override
  String get awardTonnes100Line => 'Todo lo que has levantado suma 100.000 kg.';

  @override
  String get awardSets1000Name => 'Mil series';

  @override
  String get awardSets1000Line => 'Serie a serie, hasta mil.';

  @override
  String get profile => 'Perfil';

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get pickBadge => 'Insignia';

  @override
  String get statWorkouts => 'Entrenos';

  @override
  String get statTrained => 'Entrenado';

  @override
  String get statSets => 'Series';

  @override
  String get statLifted => 'Levantado';

  @override
  String get statStreak => 'Racha';

  @override
  String get statDays => 'días';

  @override
  String get unitHours => 'h';

  @override
  String get unitTonnes => 'tonnes';

  @override
  String get unitDays => 'días';

  @override
  String get snapshots => 'Fotos';

  @override
  String get snapNow => 'Hacer una';

  @override
  String get addCover => 'Pon una portada';

  @override
  String get addTodayWidget => 'Hoy: hecho o no';

  @override
  String get photosCard => 'Tus fotos';

  @override
  String get handleLabel => 'Nombre de usuario';

  @override
  String get setupTitle => 'Rellena esto y el resto de la página se llena sola';

  @override
  String get setupHint => 'Cada número de aquí sale de lo que registras. Nada se envía a ningún sitio.';

  @override
  String get setupWorkout => 'Registra tu primer entreno';

  @override
  String get setupWeight => 'Apunta tu peso';

  @override
  String get setupMeasures => 'Tómate las medidas';

  @override
  String get setupPhoto => 'Hazte la primera foto de progreso';

  @override
  String get progressTitle => 'Progreso';

  @override
  String get tileVolume30 => 'Volumen · 30d';

  @override
  String get tileAddWeight => 'Apúntalo';

  @override
  String get heatToneTitle => 'Color del mapa';

  @override
  String get heatToneHint => 'Solo cambia cómo se pintan la rejilla y el cuerpo.';

  @override
  String get thisWeekTitle => 'Esta semana';

  @override
  String get momentsEmptyTitle => 'Aquí no hay nada todavía';

  @override
  String get deletePhotoTitle => '¿Borrar esta foto?';

  @override
  String get deletePhotoBody => 'Se va para siempre.';

  @override
  String get awardsEarned => 'Conseguidas';

  @override
  String get awardsLocked => 'Por conseguir';

  @override
  String get awardStreak100Name => 'Cien días';

  @override
  String get awardWorkouts10Name => 'Diez entrenos';

  @override
  String get awardWorkouts10Line => 'Los diez primeros son los que deciden.';

  @override
  String get awardWorkouts365Name => 'Trescientos sesenta y cinco';

  @override
  String get awardWorkouts365Line => 'Un entreno por cada día del año, registrados uno a uno.';

  @override
  String get awardFood1Name => 'Primer bocado';

  @override
  String get awardFood1Line => 'Tu primera comida apuntada.';

  @override
  String get awardFood7Name => 'Una semana en el plato';

  @override
  String get awardFood7Line => 'Comida apuntada en siete días distintos.';

  @override
  String get awardWater30Name => 'Bien hidratado';

  @override
  String get awardWater30Line => 'Agua apuntada en treinta días distintos.';

  @override
  String get awardFood30Name => 'Costumbre en la cocina';

  @override
  String get awardFood30Line => 'Comida apuntada en treinta días distintos.';

  @override
  String get awardFood100Name => 'Guardián del combustible';

  @override
  String get awardFood100Line => 'Cien días de comidas apuntadas.';

  @override
  String get awardKm5Name => 'Primeros 5 km';

  @override
  String get awardKm5Line => 'Cinco kilómetros de cardio en total.';

  @override
  String get awardKm21Name => 'Media maratón';

  @override
  String get awardKm21Line => 'Veintiún kilómetros recorridos en total.';

  @override
  String get awardKm42Name => 'Maratón';

  @override
  String get awardKm42Line => 'Una maratón entera de distancia, a trozos.';

  @override
  String get awardKm100Name => 'Los cien';

  @override
  String get awardKm100Line => 'Cien kilómetros a tus espaldas.';

  @override
  String get awardKm250Name => 'Largo camino';

  @override
  String get awardKm250Line => 'Doscientos cincuenta kilómetros recorridos.';

  @override
  String get awardStreak365Name => 'Un año entero';

  @override
  String get awardStreak365Line => 'Una racha de 365 días. Muy pocos llegan aquí.';

  @override
  String get awardWorkouts500Name => 'Quinientos';

  @override
  String get awardWorkouts500Line => 'Quinientos entrenos registrados.';

  @override
  String get awardWorkouts1000Name => 'Los mil';

  @override
  String get awardWorkouts1000Line => 'Mil entrenos. Una vida entrenando.';

  @override
  String get awardTonnes1000Name => 'Mil toneladas';

  @override
  String get awardTonnes1000Line => 'Un millón de kilos levantados entre todas tus series.';

  @override
  String get awardHours500Name => 'Quinientas horas';

  @override
  String get awardHours500Line => 'Quinientas horas de entreno en el reloj.';

  @override
  String get awardRecords100Name => 'Cazarrécords';

  @override
  String get awardRecords100Line => 'Cien récords personales batidos.';

  @override
  String get awardHeavyDayName => 'Día pesado';

  @override
  String get awardHeavyDayLine => 'Diez toneladas movidas en un solo entreno.';

  @override
  String get awardEarlyBirdName => 'Madrugador';

  @override
  String get awardEarlyBirdLine => 'Veinticinco entrenos empezados antes de las 7.';

  @override
  String get awardExercises75Name => 'Explorador';

  @override
  String get awardExercises75Line => 'Setenta y cinco ejercicios distintos entrenados.';

  @override
  String get awardSets10000Name => 'Diez mil';

  @override
  String get awardSets10000Line => 'Diez mil series terminadas, una a una.';

  @override
  String get awardWinterName => 'Edición de invierno';

  @override
  String get awardWinterLine =>
      'Cinco entrenos entre el 20 de diciembre y el 6 de enero. Solo mientras dura el invierno.';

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
  String get festiveSetting => 'Navidad';

  @override
  String get festiveSettingHint => 'Nieve, gorro y luces hasta el 6 de enero';

  @override
  String get festiveEve => 'Nochebuena';

  @override
  String get festiveChristmas => 'Navidad';

  @override
  String get festiveNewYearsEve => 'Nochevieja';

  @override
  String get festiveNewYear => 'Año Nuevo';

  @override
  String get festiveKings => 'Reyes';

  @override
  String yearCardTitle(String year) {
    return 'Tu $year';
  }

  @override
  String get awardTonnes10Name => 'Diez toneladas';

  @override
  String get awardTonnes10Line => 'Diez mil kilos te han pasado por las manos.';

  @override
  String get awardHours100Name => 'Cien horas';

  @override
  String get awardHours100Line => 'Cien horas bajo la barra, cronómetro en mano.';

  @override
  String awardWonOn(String date) {
    return 'Conseguida el $date';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'gold': 'Dorada',
      'blue': 'Azul',
      'green': 'Verde',
      'other': 'Insignia',
    });
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return 'Desde $date';
  }

  @override
  String levelShort(int n) {
    return 'Nivel $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n entrenos para el nivel $next',
      one: '1 entreno para el nivel $next',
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
      'ember': 'Brasa',
      'green': 'Verde',
      'blue': 'Azul',
      'mono': 'Gris',
      'other': 'Color',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$n series';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return '$n de $goal esta semana';
  }

  @override
  String momentCount(int n) {
    return '$n fotos';
  }

  @override
  String photosSelected(int n) {
    return '$n seleccionadas';
  }

  @override
  String deletePhotosTitle(int n) {
    return '¿Borrar $n fotos?';
  }

  @override
  String get momentsEmptyHint =>
      'Hazle una foto al gimnasio, a la pizarra, a cómo cargaste la barra… lo que quieras recordar. Se quedan en el móvil y solo las ves tú.';

  @override
  String get awardStreak100Line => 'Cien días seguidos. Eso ya no es motivación, eres tú.';

  @override
  String get coverLabel => 'PORTADA';

  @override
  String get removeCover => 'Quitar portada';

  @override
  String get startTitle => 'Empezar entreno';

  @override
  String get logTitle => 'Apuntar un entreno';

  @override
  String get logHint => 'Sin cronómetro: solo rellenas lo que hiciste.';

  @override
  String get orStartFrom => 'O empieza por';

  @override
  String get pickExercisesOption => 'Elegir ejercicios';

  @override
  String get chooseFocusOption => 'Elegir por músculos';

  @override
  String get plannedRoutine => 'PREVISTA';

  @override
  String get logWorkoutAction => 'APUNTAR UN ENTRENO';

  @override
  String get logging => 'APUNTANDO';

  @override
  String get placesLabel => 'Mis sitios';

  @override
  String get undo => 'Deshacer';

  @override
  String get deleteSet => 'Borrar serie';

  @override
  String get setDeleted => 'Serie borrada';

  @override
  String get removeWarmup => 'Quitar calentamiento';

  @override
  String get addWeightAction => 'Añadir peso';

  @override
  String get workoutOverview => 'Este entreno';

  @override
  String get allExercisesShort => 'Todos';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total series';
  }

  @override
  String get nowLabel => 'Ahora';

  @override
  String get deleteWorkout => 'Borrar entreno';

  @override
  String get deleteWorkoutBody => 'Se borrará este entreno con todas sus series del historial.';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeAutoHint => 'Sigue al móvil';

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
  String get demoSizeTitle => 'Demo del ejercicio al entrenar';

  @override
  String get demoLarge => 'Grande';

  @override
  String get demoSmall => 'Pequeña';

  @override
  String get demoOff => 'Oculta';

  @override
  String get demoLoopTitle => 'Animación de la demo';

  @override
  String get demoLoopAlways => 'En bucle';

  @override
  String get demoLoopShort => '10 segundos';

  @override
  String get demoLoopHint =>
      'Se mueve unos 10 segundos y se queda en la postura inicial. Toca la demo para volver a verla.';

  @override
  String get alarmStyleTitle => 'Al acabar el descanso';

  @override
  String get alarmStyleLoud => 'Sonar siempre';

  @override
  String get alarmStyleQuiet => 'Respetar silencio';

  @override
  String get alarmStyleVibrate => 'Solo vibrar';

  @override
  String get alarmStyleHint =>
      '«Sonar siempre» usa el volumen de alarma, incluso en silencio. «Respetar el modo silencio» usa el de notificaciones y, si el móvil está silenciado, solo vibra.';

  @override
  String get suggestedPicks => 'Sugeridos para ti';

  @override
  String get moreOptions => 'Más opciones';

  @override
  String get suggestInWorkouts => 'Sugerir en entrenos rápidos';

  @override
  String get suggestInWorkoutsHint =>
      'Si lo apagas, no saldrá en lo que te proponemos. Podrás seguir añadiéndolo a mano.';

  @override
  String get onbPlaceTitle => '¿Dónde entrenas?';

  @override
  String get onbPlaceWhy =>
      'Marca todos los sitios donde entrenas. Solo te propondremos lo que puedas hacer en cada uno.';

  @override
  String get onbPlaceGear => '¿Qué tienes ahí?';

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
    return 'DISTANCIA ($unit)';
  }

  @override
  String get timeCol => 'TIEMPO';

  @override
  String get timePerSideCol => 'TIEMPO / LADO';

  @override
  String get timeMinutesTitle => 'Tiempo (minutos)';

  @override
  String get timeSecondsTitle => 'Tiempo (segundos)';

  @override
  String distanceTitle(String unit) {
    return 'Distancia ($unit)';
  }

  @override
  String get holdLabel => 'Aguanta';

  @override
  String get stopLabel => 'Parar';

  @override
  String startHold(String time) {
    return 'Empezar · $time';
  }

  @override
  String get exerciseTypeLabel => 'Se apunta por';

  @override
  String get typeReps => 'Repes y peso';

  @override
  String get typeTime => 'Tiempo';

  @override
  String get typeCardio => 'Distancia y tiempo';

  @override
  String get exerciseTypeHint =>
      'El cardio, como correr o nadar, apunta distancia y tiempo. Los isométricos, como la plancha, solo tiempo.';

  @override
  String get howToLabel => 'Cómo se hace (opcional)';

  @override
  String get howToHint => 'Un paso por línea';

  @override
  String get editExercise => 'Editar ejercicio';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get noStepsYet => 'Aún no hay pasos. Escribe los tuyos para acordarte de cómo lo haces.';

  @override
  String get addSteps => 'Escribir los pasos';

  @override
  String get setTypeRestPause => 'Rest-pause';

  @override
  String get setTypeNormalInfo => 'Una serie normal. Cuenta para tu volumen y tus récords.';

  @override
  String get setTypeWarmupInfo =>
      'Series ligeras para entrar en calor. No cuentan para el volumen ni para los récords.';

  @override
  String get setTypeDropInfo => 'Justo al acabar una serie, bajas el peso y sigues sin descansar.';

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
      'Sigues hasta que no sale otra repetición limpia. Apunta las que hiciste de verdad.';

  @override
  String get setTypeRestPauseInfo =>
      'Descansas de 10 a 20 segundos tras la serie y sacas unas pocas repeticiones más.';

  @override
  String get planFormatNotes =>
      'Usa los nombres de los ejercicios tal cual aparecen en la lista. \"sets\", \"reps\" (un número o un rango como \"8-12\"), \"weight\" (en la unidad indicada), \"rest\" en segundos y \"days\" son opcionales. En los ejercicios marcados como cardio o time en la lista, usa \"time\" (segundos, o como \"30:00\") y \"distance\" (en km) en lugar de \"reps\"; para dar a cada serie sus propios valores, ponlos en \"plan\", una entrada por serie con sus propios \"reps\" y \"weight\" (añade \"type\": \"warmup\" para las series de calentamiento). \"superset\": true une un ejercicio con el siguiente. Para varias semanas, agrupa las rutinas dentro de \"weeks\" como en el segundo ejemplo.';

  @override
  String get planSets => 'Planificar series';

  @override
  String get planSetsHint =>
      'Elige el tipo, las repes y el peso de cada serie. Deja el peso en Auto para partir de tu última sesión.';

  @override
  String get planHintReps => 'Elige el tipo y las repes de cada serie. Auto parte de tu última sesión.';

  @override
  String get planHintTime => 'Elige el tipo y el tiempo de cada serie. Auto parte de tu última sesión.';

  @override
  String get planHintTimeWeight =>
      'Elige el tipo, el tiempo y el peso de cada serie. Auto parte de tu última sesión.';

  @override
  String get planHintCardio =>
      'Elige la distancia y el tiempo de cada serie. Auto parte de tu última sesión.';

  @override
  String get timeOnly => 'Solo tiempo';

  @override
  String get autoValue => 'Auto';

  @override
  String get clearPlan => 'Quitar el plan';

  @override
  String get shareRoutine => 'Compartir rutina';

  @override
  String get shareWeek => 'Compartir mi semana';

  @override
  String get shareWeekHint => 'Todas tus rutinas y el día de cada una.';

  @override
  String shareMessage(String name) {
    return '$name: abre el archivo con StrideLift para añadirlo.';
  }

  @override
  String get importRoutines => 'Importar rutinas';

  @override
  String get importPasteHint =>
      'Pega aquí una rutina: una compartida desde StrideLift, la respuesta de una IA, JSON o CSV.';

  @override
  String get pasteAction => 'Pegar';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n rutinas', one: '1 rutina');
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => 'Usar también su plan semanal';

  @override
  String get useTheirScheduleHint => 'Los días que traiga sustituyen lo que tengas planificado en ellos.';

  @override
  String get addToMyRoutines => 'Añadir a mis rutinas';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rutinas añadidas',
      one: '1 rutina añadida',
    );
    return '$_temp0';
  }

  @override
  String get nothingToImport => 'Aquí no hay nada que StrideLift pueda importar';

  @override
  String get aiStepCopy =>
      'Copia la petición. Lleva tu lista de ejercicios y el formato que StrideLift entiende.';

  @override
  String get aiStepAsk =>
      'Pégala en cualquier IA y dile lo que quieres: días por semana, objetivo, cuántas semanas.';

  @override
  String get aiStepPaste => 'Pega su respuesta aquí abajo e impórtala. Sin crear ningún archivo.';

  @override
  String get copyForAi => 'Copiar para la IA';

  @override
  String get copiedDone => 'Copiado';

  @override
  String get aiPasteHint => 'Pega aquí la respuesta de la IA';

  @override
  String get importAction => 'Importar';

  @override
  String get showFormat => 'Ver el formato';

  @override
  String get shareAsFile => 'Compartir como archivo';

  @override
  String get recoveryTab => 'Recuperación';

  @override
  String recoveryOverall(int pct) {
    return 'Cuerpo recuperado al $pct%';
  }

  @override
  String get recoveryAllFresh => 'Todo está recuperado. Buen día para entrenar lo que quieras.';

  @override
  String recoveryStill(String muscles) {
    return 'Aún se recupera: $muscles';
  }

  @override
  String get recoveryTired => 'Fatigado';

  @override
  String get recoveryFresh => 'Fresco';

  @override
  String get recoveryHint =>
      'Toca un músculo para ver cuánto se ha recuperado. Las series recientes pesan más, y las más duras (por RPE), más aún.';

  @override
  String recoveryPct(int pct) {
    return '$pct% recuperado';
  }

  @override
  String readyInHours(int h) {
    return 'listo en ~$h h';
  }

  @override
  String get tplAbcd => 'Cuatro días: pecho y tríceps, espalda y bíceps, pierna, hombro y abdomen.';

  @override
  String get tplAbcde => 'Cinco días, un grupo cada uno: pecho, espalda, pierna, hombro y brazos.';

  @override
  String get elapsedCaps => 'TRANSCURRIDO';

  @override
  String get tapToChange => 'Toca para cambiar';

  @override
  String get swipeToSkipHint => 'Desliza el reloj a un lado para saltar el descanso.';

  @override
  String get screenLocked => 'Pantalla bloqueada';

  @override
  String get lockedHint => 'Mantén pulsada la huella de arriba para desbloquear';

  @override
  String get liveDoneSet => 'Serie hecha';

  @override
  String get liveSkipRest => 'Saltar descanso';

  @override
  String get livePause => 'Pausar';

  @override
  String get liveResume => 'Reanudar';

  @override
  String get liveNext => 'Siguiente';

  @override
  String liveUpNext(String name) {
    return 'Después: $name';
  }

  @override
  String get stickerOpen => 'Compartir en una foto';

  @override
  String get stickerNoPhoto => 'Sin foto';

  @override
  String get stickerWorkout => 'Entreno';

  @override
  String get stickerStreak => 'Racha';

  @override
  String get stickerDate => 'Fecha';

  @override
  String get stickerHint => 'Arrástrala para moverla y pellizca para cambiar su tamaño o girarla';

  @override
  String get stickerSaved => 'Guardada en tu galería';

  @override
  String get stickerAnimated => 'Animado';

  @override
  String get stickerMakingVideo => 'Creando el vídeo…';

  @override
  String get stickerVideoSaved => 'Vídeo guardado en tu galería';

  @override
  String get stickerMotionDraw => 'Trazo';

  @override
  String get stickerMotionComet => 'Cometa';

  @override
  String get stickerWeek => 'Esta semana';

  @override
  String get getReady => 'Prepárate';

  @override
  String sideOfTwo(String n) {
    return 'Lado $n de 2';
  }

  @override
  String get switchSides => 'Cambia de lado';

  @override
  String get stickerGallery => 'Galería';

  @override
  String get stickerCamera => 'Cámara';

  @override
  String get shareIntroTitle => 'Comparte esta rutina';

  @override
  String get shareIntroBody =>
      'Mándasela a tu pareja, a un amigo o a tu familia. Les llega un archivo pequeño que se abre con StrideLift y la añade de un toque, con sus series y pesos.';

  @override
  String get removedFromRoutine => 'Quitado de la rutina';

  @override
  String get radarTitle => 'Últimos 30 días';

  @override
  String get radarHint => 'Mira qué zonas necesitan más trabajo';

  @override
  String get radarEmpty => 'Entrena unos días para ver tu equilibrio';

  @override
  String get radarBalanced => 'Buen equilibrio por ahora';

  @override
  String radarFocus(String list) {
    return 'Necesita más: $list';
  }

  @override
  String get countdownReady => 'Prepárate';

  @override
  String get countdownSkip => 'Toca para empezar ya';

  @override
  String get countdownSetting => 'Cuenta atrás al empezar';

  @override
  String get effortSetting => 'Anotar el esfuerzo';

  @override
  String get effortHint =>
      'RPE: 10 es no poder con una más; 8, que te sobraban dos. RIR cuenta las repeticiones que te quedaban. Si la serie lo lleva, el 1RM estimado usa la tabla de RPE.';

  @override
  String get rirHint => '0 es no poder con una más; 2, que te sobraban dos.';

  @override
  String get addWeekWidget => 'Añadir widget de la semana';

  @override
  String get gamificationSetting => 'Medallas y niveles';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n reps', one: '$n rep');
    return '$_temp0';
  }

  @override
  String get prBestSet => 'Mejor serie';

  @override
  String get weekStartSetting => 'La semana empieza el';

  @override
  String get streakByGoalSetting => 'Racha por objetivo semanal';

  @override
  String get stepOutOfWorkout => 'Pausar y salir';

  @override
  String get saveToRoutine => 'GUARDAR CAMBIOS EN LA RUTINA';

  @override
  String get routineUpdated => 'Rutina actualizada';

  @override
  String saveChangesTitle(String name) {
    return '¿Guardar cambios en $name?';
  }

  @override
  String get saveChangesBody => 'La próxima vez que la empieces, la rutina tendrá estos cambios.';

  @override
  String get routineOrderChanged => 'Nuevo orden de ejercicios';

  @override
  String get mineOnly => 'Creados por ti';

  @override
  String createNamed(String name) {
    return '¿No está? Crear «$name»';
  }

  @override
  String get orStartWith => 'O empieza con';

  @override
  String get warmupFocus => 'Calentamiento';

  @override
  String get warmupFocusHint => 'Movilidad y activación, con o sin material';

  @override
  String get cardioFocus => 'Cardio';

  @override
  String get cardioPickHint => 'Tap what you want to do today, one or more.';

  @override
  String get cardioFocusHint => 'Correr, bici, remo o comba, por distancia y tiempo';

  @override
  String get homeRecommended => 'Recomendados en inicio';

  @override
  String get homeRoutines => 'Rutinas en inicio';

  @override
  String get homeRoutinesHint => 'La última que hiciste, primero';

  @override
  String get homeWeekStats => 'Esta semana en inicio';

  @override
  String get homeWeekStatsHint => 'Volumen, series y récords de la semana';

  @override
  String get stepsSetting => 'Pasos de Health Connect';

  @override
  String get stepsSettingHint => 'Los pasos de hoy en Inicio';

  @override
  String get stepsToday => 'Pasos hoy';

  @override
  String stepsOfGoal(String goal) {
    return 'de $goal';
  }

  @override
  String stepsTodayCount(String count) {
    return '$count pasos hoy';
  }

  @override
  String get stepsGoal => 'Objetivo de pasos diario';

  @override
  String get stepsNoAccess => 'Sin acceso a tus pasos';

  @override
  String get stepsGrant => 'Toca para permitirlo en Health Connect';

  @override
  String get stepsInfoRead => 'Solo lee tu número de pasos. Nunca lee nada más ni escribe en Health Connect.';

  @override
  String get stepsInfoLocal => 'Your steps stay on your phone and in your own backups.';

  @override
  String get stepsInfoOff => 'Puedes quitarlo cuando quieras, en Ajustes o en Health Connect.';

  @override
  String get stepsManage => 'Gestionar permiso';

  @override
  String get routineDoneToday => 'Hecha por hoy · buen trabajo';

  @override
  String get trainAgain => 'Entrenar otra vez';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Hace $n días',
      one: 'Hecha ayer',
      zero: 'Hecha hoy',
    );
    return '$_temp0';
  }

  @override
  String get archivedFilter => 'Archivados';

  @override
  String get archiveExercise => 'Archivar ejercicio';

  @override
  String get restoreExercise => 'Restaurar';

  @override
  String get archivedToast => 'Ejercicio archivado';

  @override
  String get archivedToastHint => 'Lo tienes en Ejercicios › Archivados';

  @override
  String get archivedBanner => 'Archivado. No sale en listas ni sugerencias; tu historial se conserva.';

  @override
  String get videoMarksHint => 'Pausa en un paso y toca la chincheta para saltar ahí la próxima vez.';

  @override
  String get videoMarkHere => 'Marcar este paso aquí';

  @override
  String get sectionGeneral => 'General';

  @override
  String get sectionTraining => 'Entreno';

  @override
  String get sectionAlerts => 'Avisos y alarma';

  @override
  String get sectionHome => 'Inicio';

  @override
  String get sectionWidgets => 'Widgets';

  @override
  String get sectionData => 'Datos y copia de seguridad';

  @override
  String get multiPlanSetting => 'Varias rutinas al día';

  @override
  String get multiPlanHint => 'Toca cada rutina de este día. Van en el orden en que las añadas.';

  @override
  String routineOfDay(int n, int total) {
    return '$n de $total hoy';
  }

  @override
  String get nextToday => 'Siguiente hoy';

  @override
  String get planAboutMe => 'Sobre mí:';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex, $age años, $height de altura, $weight.';
  }

  @override
  String planDays(int n) {
    return 'Quiero entrenar $n días a la semana.';
  }

  @override
  String get planNoHistory =>
      'Aún no he registrado entrenos: trátame como principiante y sé prudente con el volumen y los pesos.';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n entrenos registrados en los últimos 30 días.',
      one: '1 entreno registrado en los últimos 30 días.',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => 'Mejores series recientes';

  @override
  String get planAskFirst =>
      'Si no sabes mi objetivo (fuerza, músculo, perder grasa o forma general) o cuánto puede durar cada sesión, pregúntamelo primero en un mensaje corto. Cuando lo tengas, responde solo con JSON.';

  @override
  String get backToTop => 'Volver arriba';

  @override
  String get deleteExerciseTitle => '¿Borrar este ejercicio?';

  @override
  String deleteExerciseBody(String name) {
    return '\"$name\" se quitará de tu biblioteca y de tus rutinas. Tus series anteriores se conservan.';
  }

  @override
  String get exportForStravaHint =>
      'Súbelo desde el navegador en strava.com/upload/select (la app de Strava no importa archivos). Aparece como Entrenamiento con pesas, con tus series.';

  @override
  String get manualStartTime => 'Hora de inicio';

  @override
  String get manualDuration => 'Duración';

  @override
  String get manualDurationUnset => 'Añadir duración';

  @override
  String get stravaRow => 'Exportar a Strava (beta)';

  @override
  String get stravaBeta => 'BETA';

  @override
  String get stravaIntro =>
      'Elige un entreno para llevarlo a Strava. Te llevas un archivo .fit: súbelo desde el navegador en strava.com/upload/select y aparece como Entrenamiento con pesas, con tus series.';

  @override
  String shareTo(String app) {
    return 'Share to $app';
  }

  @override
  String get shareMore => 'More';

  @override
  String get shareFeed => 'My feed';

  @override
  String get stravaEmpty => 'Aún no hay entrenos para exportar.';

  @override
  String get tapToPause => 'Toca para pausar';

  @override
  String get holdPausedHint => 'En pausa · toca para seguir';

  @override
  String get finishHoldNow => 'Terminar la serie ya';

  @override
  String get barWeightExercise => 'Peso de la barra o carro';

  @override
  String get barWeightHint => 'Lo usa la calculadora de discos';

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
  String get barWeightCustom => 'Propio · toca para quitarlo';

  @override
  String get groupRename => 'Cambiar nombre';

  @override
  String get groupUngroup => 'Quitar el grupo, mantener rutinas';

  @override
  String get groupDeleteAll => 'Borrar grupo y rutinas';

  @override
  String groupDeleteTitle(String name) {
    return '¿Borrar «$name»?';
  }

  @override
  String groupDeleteBody(String count) {
    return 'Se borrarán $count. Tu historial de entrenos se mantiene.';
  }

  @override
  String get tplRr =>
      'El clásico de r/bodyweightfitness: cuerpo entero tres días a la semana. Sube un paso cuando te resulte fácil.';

  @override
  String get levelUpKicker => 'SIGUIENTE PASO';

  @override
  String levelUpBody(int reps, String name) {
    return '3×$reps en $name dos entrenos seguidos. ¿Listo para el siguiente paso?';
  }

  @override
  String levelUpSwap(String routine) {
    return 'Cambiarlo en $routine';
  }

  @override
  String get levelUpSee => 'Ver cómo se hace';

  @override
  String get levelUpLater => 'Ahora no';

  @override
  String get levelUpStay => 'Me quedo con este';

  @override
  String levelUpSwapped(String name, String routine) {
    return '$name ya está en $routine';
  }

  @override
  String get levelUpStayed => 'No te sugeriremos subir en este';

  @override
  String get levelHintsSetting => 'Sugerir el siguiente paso';

  @override
  String get heatmapLabelsSetting => 'Días y meses en el mapa de actividad';

  @override
  String get rmPercent => 'PORCENTAJE';

  @override
  String rmAtPercent(String pct) {
    return '$pct de tu máximo';
  }

  @override
  String get copyWorkout => 'Copiar como texto';

  @override
  String get goalSet => 'Ponte un objetivo';

  @override
  String get goalTargetReps => 'REPETICIONES OBJETIVO';

  @override
  String goalToGo(String value) {
    return 'Te faltan $value';
  }

  @override
  String get goalReached => 'Objetivo conseguido';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Quedan $n días', one: 'Queda 1 día');
    return '$_temp0';
  }

  @override
  String get goalOverdue => 'Se pasó la fecha';

  @override
  String get goalDeadline => 'FECHA LÍMITE';

  @override
  String get goalNoDeadline => 'Sin fecha';

  @override
  String get goalRemove => 'Quitar objetivo';

  @override
  String get exerciseNameMissing => 'Ponle un nombre';

  @override
  String get aliasesLabel => 'También se llama (opcional)';

  @override
  String get aliasesHint => 'Otros nombres, separados por comas';

  @override
  String alsoCalled(String names) {
    return 'También: $names';
  }

  @override
  String get addToRoutine => 'Añadir a rutina';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'En $n rutinas',
      one: 'En 1 rutina',
      zero: 'Aún no está en ninguna rutina',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => 'Ya está dentro';

  @override
  String get restInRoutine => 'Descanso en esta rutina';

  @override
  String get restInRoutineHint => 'El mismo que el del ejercicio';

  @override
  String get restInRoutineReset => 'Solo aquí · toca para quitar';

  @override
  String get swapExercise => 'Cambiar ejercicio';

  @override
  String get swapShort => 'Cambiar';

  @override
  String swapHint(String name) {
    return 'En lugar de $name, solo hoy. Al terminar podrás dejarlo en la rutina.';
  }

  @override
  String get swapKeepsDone => 'Las series que ya hiciste se quedan; el nuevo sigue con las que faltan.';

  @override
  String swapSameMuscle(String muscle) {
    return 'Mismo músculo · $muscle';
  }

  @override
  String get swapDoneBefore => 'Ya lo has hecho';

  @override
  String get multiPlanSettingHint => 'Más de una rutina el mismo día de la semana';

  @override
  String get levelHintsHint => 'Propone la versión más difícil';

  @override
  String get focusCardHint => 'La rutina de hoy, arriba del todo en Inicio';

  @override
  String get gamificationHint => 'Medallas, nivel y celebración';

  @override
  String get exerciseSettings => 'Ajustes de este ejercicio';

  @override
  String get exerciseSettingsHint => 'Descanso, progresión, calentamiento y más';

  @override
  String get appIcon => 'Icono de la app';

  @override
  String get appIconHint => 'Cómo se ve StrideLift en tu pantalla de inicio';

  @override
  String get appIconColors => 'Colores';

  @override
  String get appIconDesigns => 'Diseños';

  @override
  String get appIconNote => 'Tu pantalla de inicio puede tardar unos segundos en mostrar el cambio.';

  @override
  String get appIconDefault => 'Original';

  @override
  String get appIconLight => 'Claro';

  @override
  String get appIconSand => 'Arena';

  @override
  String get appIconGraphite => 'Grafito';

  @override
  String get appIconSage => 'Salvia';

  @override
  String get appIconNight => 'Noche';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => 'Medalla';

  @override
  String get appIconGlass => 'Cristal';

  @override
  String get appIconStopwatch => 'Cronómetro';

  @override
  String get appIconMarble => 'Mármol';

  @override
  String get nfcRow => 'Pegatina NFC';

  @override
  String get nfcRowHint => 'Acerca el móvil y ves el entreno de hoy';

  @override
  String get nfcTitle => 'Pegatina NFC';

  @override
  String get nfcSubtitle => 'Una pegatina para toda la semana';

  @override
  String get nfcPoint1 => 'El entreno de hoy, listo';

  @override
  String get nfcPoint1Body =>
      'Acercas el móvil y se abre la rutina que toca hoy con sus ejercicios. La empiezas tú cuando estés listo.';

  @override
  String get nfcPoint2 => 'Si es descanso, te lo dice';

  @override
  String get nfcPoint2Body => 'Si hoy toca descansar lo verás, y puedes entrenar igualmente si quieres.';

  @override
  String get nfcPoint3 => 'Se graba una vez';

  @override
  String get nfcPoint3Body => 'Cambia tu plan cuando quieras: la pegatina siempre abre lo que toca ese día.';

  @override
  String get nfcUse => 'Usar la pegatina';

  @override
  String get nfcUseHint => 'Si está apagado, acercar la pegatina no hace nada';

  @override
  String get nfcWrite => 'Grabar una pegatina';

  @override
  String get nfcOn => 'Activada';

  @override
  String get nfcOff => 'Apagada';

  @override
  String get todayRestBody => 'Descansar también es parte del plan. El músculo crece mientras te recuperas.';

  @override
  String get todayNotNow => 'Ahora no';

  @override
  String get nfcWaitTitle => 'Acerca la pegatina al móvil';

  @override
  String get nfcWaitBody => 'Ponla en la parte de atrás del móvil, cerca de la cámara, hasta que vibre.';

  @override
  String get nfcTip => 'Sirve cualquier pegatina NTAG213, 215 o 216. Son las más comunes y cuestan muy poco.';

  @override
  String get nfcDoneTitle => 'Pegatina lista';

  @override
  String get nfcDoneBody => 'Pégala donde la veas al llegar: la bolsa, la botella o la taquilla.';

  @override
  String get nfcOffTitle => 'El NFC está apagado';

  @override
  String get nfcOffBody => 'Activa el NFC en los ajustes del móvil para grabar la pegatina.';

  @override
  String get nfcOpenSettings => 'Abrir ajustes';

  @override
  String get nfcFailTitle => 'No se pudo grabar';

  @override
  String get nfcErrLocked => 'Esta pegatina está bloqueada y no se puede grabar.';

  @override
  String get nfcErrSmall => 'No cabe en esta pegatina. Usa una NTAG213 o mayor.';

  @override
  String get nfcErrLost => 'La pegatina se movió antes de acabar. Déjala quieta y prueba otra vez.';

  @override
  String get nfcErrUnsupported => 'Esta pegatina no es compatible. Usa una NTAG213, 215 o 216.';

  @override
  String get nfcRetry => 'Probar otra vez';

  @override
  String get raceTitle => 'Frente a tu última sesión';

  @override
  String raceSince(String date) {
    return 'Comparado con el $date';
  }

  @override
  String get raceAhead => 'Vas por delante';

  @override
  String get raceBehind => 'Aún por alcanzar';

  @override
  String get raceEven => 'Vas igual';

  @override
  String get raceToday => 'Hoy';

  @override
  String get raceThen => 'Entonces';

  @override
  String get raceHint => 'Se comparan las mismas series: si llevas 2, con tus 2 primeras de aquel día.';

  @override
  String get placeActiveNow => 'Estás aquí';

  @override
  String get placeTapToUse => 'toca para entrenar aquí';

  @override
  String get intervalDays => 'días';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target días';
  }

  @override
  String get toolNameRpe => 'Peso por RPE';

  @override
  String get toolTitleRpe => 'Peso por RPE';

  @override
  String get toolDescRpe => 'Qué peso poner según el esfuerzo';

  @override
  String get toolNameDots => 'Nivel de fuerza';

  @override
  String get toolTitleDots => 'Nivel de fuerza (DOTS)';

  @override
  String get toolDescDots => 'Tu fuerza según tu peso';

  @override
  String rpeResultHint(int reps, String rpe) {
    return 'Para $reps repes a RPE $rpe';
  }

  @override
  String get rpeYourSet => 'Una serie que acabas de hacer';

  @override
  String get rpeGoal => 'Lo que quieres hacer';

  @override
  String rpeOneRmLine(String value) {
    return '1RM estimado: $value';
  }

  @override
  String get rpeExplain => 'RPE 10 es no poder con una más; 8, que te sobraban dos.';

  @override
  String get dotsBestLifts => 'Tus mejores marcas';

  @override
  String get dotsSquat => 'SENTADILLA';

  @override
  String get dotsBench => 'PRESS DE BANCA';

  @override
  String get dotsDeadlift => 'PESO MUERTO';

  @override
  String dotsTotalLine(String value) {
    return 'Total: $value';
  }

  @override
  String get dotsExplain =>
      'Compara tu fuerza con la de cualquiera, pese lo que pese. Usa tu mejor marca a una repetición o tu 1RM estimado.';

  @override
  String get dotsLevel0 => 'Principiante';

  @override
  String get dotsLevel1 => 'Intermedio';

  @override
  String get dotsLevel2 => 'Avanzado';

  @override
  String get dotsLevel3 => 'Muy avanzado';

  @override
  String get dotsLevel4 => 'Élite';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Puntuación Wilks';

  @override
  String get toolDescWilks => 'La puntuación clásica del powerlifting';

  @override
  String get wilksExplain =>
      'La fórmula clásica del powerlifting. DOTS la sustituyó en 2020, pero muchas competiciones y rankings la siguen usando.';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => 'Índice de masa magra';

  @override
  String get toolDescFfmi => 'Cuánto músculo para tu altura';

  @override
  String get ffmiBodyFat => 'GRASA CORPORAL';

  @override
  String ffmiLeanLine(String value) {
    return 'Masa magra: $value';
  }

  @override
  String get ffmiExplain =>
      'Como el IMC, pero sin la grasa: solo cuenta tu masa magra. Ajustado a tu altura para comparar igual a altos y bajos.';

  @override
  String get ffmiLevel0 => 'Por debajo de la media';

  @override
  String get ffmiLevel1 => 'En la media';

  @override
  String get ffmiLevel2 => 'Por encima de la media';

  @override
  String get ffmiLevel3 => 'Excelente';

  @override
  String get ffmiLevel4 => 'Excepcional';

  @override
  String get rpeEffortLabel => 'Esfuerzo (RPE)';

  @override
  String get restRowHint => 'Entre series, si el ejercicio no tiene el suyo';

  @override
  String get effortRowHint => 'Anota RPE o RIR en cada serie';

  @override
  String get countdownHint => '3, 2, 1 antes de la primera serie';

  @override
  String get keepScreenOnHint => 'La pantalla no se apaga mientras entrenas';

  @override
  String get librePodsHrmSetting => 'Pulso de los AirPods con LibrePods';

  @override
  String get librePodsHrmHint =>
      'Enciende el pulso de tus AirPods Pro 3 con el entreno, lo muestra en directo y lo apaga al terminar';

  @override
  String get librePodsHrmMissing => 'LibrePods no está instalado, así que de momento no hace nada';

  @override
  String get demoSizeRowHint => 'El dibujo del ejercicio durante el entreno';

  @override
  String get demoLoopRowHint => 'Si la animación se repite o se para';

  @override
  String get trainReminderRowHint => 'Un aviso los días que te toca';

  @override
  String get alarmSoundRowHint => 'Lo que suena al acabar el descanso';

  @override
  String get alarmStyleRowHint => 'Si suena con el móvil en silencio';

  @override
  String get recommendedRowHint => 'Ejercicios que te proponemos en Inicio';

  @override
  String get weightStepSetting => 'Salto de peso';

  @override
  String get weightStepHint => 'Lo que suman los botones − y +';

  @override
  String get prBestWorkout => 'Mejor entreno';

  @override
  String get mergeExercise => 'Fusionar';

  @override
  String mergeExerciseInto(String name) {
    return 'Fusionar $name con…';
  }

  @override
  String get mergeExerciseTitle => '¿Fusionar ejercicios?';

  @override
  String mergeExerciseBody(String from, String to) {
    return 'Todo el historial de «$from» pasa a «$to». «$from» se queda en tu biblioteca. No se puede deshacer.';
  }

  @override
  String get mergedToast => 'Historial fusionado';

  @override
  String get nutrition => 'Nutrición';

  @override
  String get nutritionHomeEmpty => 'Agua, proteína y calorías';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · $protein g de proteína';
  }

  @override
  String get nutritionToday => 'Hoy';

  @override
  String get nutritionYesterday => 'Ayer';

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
  String get nutritionGoals => 'Objetivos diarios';

  @override
  String get kcalLabel => 'CALORÍAS';

  @override
  String get kcalOver => 'de más';

  @override
  String get waterLabel => 'AGUA';

  @override
  String get waterDone => 'Objetivo cumplido';

  @override
  String get waterCustom => 'Otra cantidad';

  @override
  String get glassSize => 'Tamaño del vaso';

  @override
  String get supplementsLabel => 'SUPLEMENTOS';

  @override
  String get suppDoctor => 'From my doctor, such as iron';

  @override
  String get supplementsEmpty => 'Toca uno para añadirlo o + para el tuyo.';

  @override
  String get supplementsOwn => 'If you take something regularly, you can add it here.';

  @override
  String get addSupplement => 'Nuevo suplemento';

  @override
  String get supplementNameHint => 'Creatina, vitamina D…';

  @override
  String removeSupplementTitle(String name) {
    return '¿Quitar $name?';
  }

  @override
  String get removeSupplementBody => 'Se borran también los días que lo marcaste.';

  @override
  String get suppCreatine => 'Creatina';

  @override
  String get suppVitaminD => 'Vitamina D';

  @override
  String get suppOmega3 => 'Omega 3';

  @override
  String get suppMagnesium => 'Magnesio';

  @override
  String get suppMultivitamin => 'Multivitamínico';

  @override
  String get suppCaffeine => 'Cafeína';

  @override
  String get myFoods => 'Mis alimentos';

  @override
  String get newFood => 'Nuevo alimento';

  @override
  String get editFood => 'Editar alimento';

  @override
  String get foodNameHint => 'Proteína whey, avena, pan…';

  @override
  String get servingLabel => 'RACIÓN';

  @override
  String get servingHint => '1 cacito · 30 g';

  @override
  String get perServing => 'POR RACIÓN';

  @override
  String get servingsLabel => 'Raciones';

  @override
  String get foodPhotoHint => 'Sobre un fondo liso se convierte en pegatina.';

  @override
  String get cutoutWorking => 'Recortando…';

  @override
  String get cutoutTry => 'Recortar';

  @override
  String get cutoutKeep => 'Foto entera';

  @override
  String deleteFoodTitle(String name) {
    return '¿Borrar $name?';
  }

  @override
  String get deleteFoodBody => 'Desaparece de tus alimentos. Lo que ya apuntaste se queda.';

  @override
  String get mealBreakfast => 'Desayuno';

  @override
  String get mealLunch => 'Comida';

  @override
  String get mealDinner => 'Cena';

  @override
  String get mealSnacks => 'Picoteo';

  @override
  String get nothingLogged => 'Aún no has apuntado nada.';

  @override
  String addToMeal(String meal) {
    return 'Añadir a $meal';
  }

  @override
  String get quickAdd => 'Añadido rápido';

  @override
  String get quickAddHint => 'Solo los números, sin guardar ningún alimento.';

  @override
  String get quickAddName => '¿Qué era? (opcional)';

  @override
  String get logFood => 'Añadir';

  @override
  String loggedToast(String meal) {
    return 'Añadido a $meal';
  }

  @override
  String get entryRemoved => 'Quitado';

  @override
  String get goalsFromProfile => 'Calcular con mi perfil';

  @override
  String get goalsFromPlan => 'Use the numbers of My plan';

  @override
  String get goalsFromProfileHint =>
      'Calorías según tu perfil, 1,8 g de proteína y 35 ml de agua por kg de peso.';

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
  String get kcalEaten => 'Comido';

  @override
  String get kcalRemaining => 'Quedan';

  @override
  String waterTapHint(String amount) {
    return 'Toca el vaso: + $amount';
  }

  @override
  String get shakeEmpty => 'Toca para elegir tu batido';

  @override
  String shakeTapHint(String name) {
    return 'Toca: + $name';
  }

  @override
  String get shakePick => 'Tu batido';

  @override
  String get shakePickHint => 'Tocas el shaker y se apunta de una vez.';

  @override
  String get proteinLetter => 'P';

  @override
  String get carbsLetter => 'H';

  @override
  String get fatLetter => 'G';

  @override
  String get addBurnedLabel => 'Sumar lo quemado';

  @override
  String get addBurnedHint =>
      'Tu objetivo ya cuenta tu actividad habitual. Actívalo solo si pusiste sedentario: suma lo que quema cada entreno por encima del reposo.';

  @override
  String get amountLabel => 'Cantidad';

  @override
  String amountIn(String unit) {
    return 'Cantidad ($unit)';
  }

  @override
  String get bodyweightLabel => 'Peso';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alimentos copiados',
      one: '1 alimento copiado',
    );
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => 'Lo que ya apuntaste se queda como está.';

  @override
  String get fiberLabel => 'Fibra';

  @override
  String get sugarLabel => 'Azúcar';

  @override
  String get sodiumLabel => 'Sodio';

  @override
  String get foodDatabase => 'Base de alimentos';

  @override
  String get kcalBurned => 'Quemado';

  @override
  String get mealOptions => 'Opciones de la comida';

  @override
  String get moreNutrients => 'Fibra, azúcar y sodio';

  @override
  String ofGoal(String goal, String unit) {
    return 'de $goal $unit';
  }

  @override
  String per100(String unit) {
    return 'por 100 $unit';
  }

  @override
  String get perServingShort => 'por ración';

  @override
  String get foodCategory => 'CATEGORÍA';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unidades',
      one: '1 unidad',
    );
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lonchas',
      one: '1 loncha',
    );
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cacitos',
      one: '1 cacito',
    );
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cucharadas',
      one: '1 cucharada',
    );
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cucharaditas',
      one: '1 cucharadita',
    );
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count tazas', one: '1 taza');
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count vasos', one: '1 vaso');
    return '$_temp0';
  }

  @override
  String get recentFoods => 'Recientes';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alimentos',
      one: '1 alimento',
    );
    return '$_temp0';
  }

  @override
  String get renameLabel => 'Renombrar';

  @override
  String get repeatFrom => 'Repetir de';

  @override
  String get repeatNone => 'Aún no hay nada apuntado en esta comida otros días.';

  @override
  String get restDayGoals => 'Objetivos distintos en descanso';

  @override
  String get trainingDays => 'Días de entreno';

  @override
  String get restDays => 'Días de descanso';

  @override
  String get trainingDay => 'Día de entreno';

  @override
  String get saveAsMeal => 'Guardar como comida';

  @override
  String get savedMealNameHint => 'p. ej. Desayuno de siempre';

  @override
  String get savedMealToast => 'Comida guardada';

  @override
  String get savedMeals => 'Comidas guardadas';

  @override
  String get searchFoodsHint => 'Buscar alimentos';

  @override
  String get searchFoodsEmpty => 'Busca entre más de 500 alimentos con foto o crea los tuyos.';

  @override
  String searchFoodsNone(String query) {
    return 'Nada para «$query». Créalo como alimento tuyo.';
  }

  @override
  String get servingWeight => 'GRAMOS';

  @override
  String get weekAverage => 'Esta semana';

  @override
  String get weekAvgEnergy => 'Media al día';

  @override
  String get weekAvgProtein => 'Proteína al día';

  @override
  String get weekEnergyOnTarget => 'Calorías en objetivo';

  @override
  String get weekProteinOnTarget => 'Proteína en objetivo';

  @override
  String weekProteinAvg(int grams) {
    return '$grams g de proteína al día';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$met de $days días en objetivo';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días apuntados',
      one: '1 día apuntado',
    );
    return '$_temp0';
  }

  @override
  String get weekNoData => 'Aún sin apuntar';

  @override
  String get weekOnTargetHint =>
      'En objetivo: calorías a menos de un 10 % del objetivo y al menos un 90 % de la proteína.';

  @override
  String get weightGoalLabel => 'Peso objetivo';

  @override
  String weightGoalTitle(String unit) {
    return 'Peso objetivo ($unit)';
  }

  @override
  String weightGoalLine(String weight) {
    return 'Objetivo $weight';
  }

  @override
  String get weightGoalNone => 'Mantén para poner objetivo';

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
  String get weightGoalReached => 'Objetivo alcanzado';

  @override
  String weightToLose(String weight) {
    return 'Faltan $weight por bajar';
  }

  @override
  String weightToGain(String weight) {
    return 'Faltan $weight por subir';
  }

  @override
  String get aminoHis => 'histidina';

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
  String get aminoTrp => 'triptófano';

  @override
  String get aminoVal => 'valina';

  @override
  String get animalProtein => 'Proteína animal';

  @override
  String get proteinQuality => 'Calidad de la proteína';

  @override
  String get qualityComplete => 'Completa';

  @override
  String get qualityAlmost => 'Casi completa';

  @override
  String get qualityIncomplete => 'Incompleta';

  @override
  String get qualityNoData => 'Sin datos aún';

  @override
  String get qualityNoDataHint => 'Apunta alimentos de la base para ver tus aminoácidos.';

  @override
  String get qualityAllCovered => 'Cubres los nueve aminoácidos esenciales.';

  @override
  String qualityLimiting(String amino) {
    return 'Te falta $amino. Combínalo con alimentos que la tengan.';
  }

  @override
  String qualityCoverage(int pct) {
    return 'Calculado con el $pct % de tu proteína: tus alimentos propios no traen aminoácidos.';
  }

  @override
  String get fatTypes => 'Tipos de grasa';

  @override
  String get fatSaturated => 'Saturadas';

  @override
  String get fatMono => 'Mono';

  @override
  String get fatPoly => 'Poli';

  @override
  String satLimitLine(String grams, int limit) {
    return 'Saturadas $grams g de $limit g máx. (10 % de las calorías)';
  }

  @override
  String get sugarSodium => 'Azúcar y sodio';

  @override
  String get shakeCard => 'Batido de proteína';

  @override
  String get mealOther => 'Comida';

  @override
  String get mealAdd => 'Añadir comida';

  @override
  String get mealAddHint => 'p. ej. Preentreno';

  @override
  String get mealsOfDay => 'Comidas del día';

  @override
  String get mealsHint => 'Crea tantas como quieras. Si quitas una, lo apuntado pasa a la de arriba.';

  @override
  String get trackersTitle => 'Personalizar';

  @override
  String get trackersHint => 'Deja solo lo que quieras seguir.';

  @override
  String get trackersDaily => 'Resumen del día';

  @override
  String get trackersDetail => 'En detalle';

  @override
  String get trackersCards => 'Tarjetas';

  @override
  String get prepTitle => 'Meal prep';

  @override
  String get prepNewShort => 'Nuevo lote';

  @override
  String get prepNew => 'Nuevo lote';

  @override
  String get prepEdit => 'Editar lote';

  @override
  String get prepHint => 'Apunta la olla entera una vez y ve comiendo de ella.';

  @override
  String get prepEmpty =>
      '¿Cocinaste para varios días? Apúntalo una vez y luego di cuánto comes de lo que queda.';

  @override
  String get prepNameHint => 'p. ej. Pollo con arroz';

  @override
  String get prepDefaultName => 'Lote';

  @override
  String get prepIngredients => 'Ingredientes';

  @override
  String get prepAddIngredient => 'Añadir ingrediente';

  @override
  String get prepCookedWeight => 'PESO COCINADO';

  @override
  String prepCookedHint(String grams) {
    return 'Pesa la olla ya cocinada para que salga exacto. Si lo dejas vacío se usa el total en crudo ($grams g).';
  }

  @override
  String get prepNeedWeight => 'Pon el peso cocinado: hay ingredientes sin gramos.';

  @override
  String prepLeftOf(String left, String total) {
    return 'Quedan $left de $total';
  }

  @override
  String get prepOfWhatsLeft => '% de lo que queda';

  @override
  String get prepAll => 'Todo';

  @override
  String prepLogAmount(String grams) {
    return 'Apuntar $grams';
  }

  @override
  String get prepWeighLeft => 'Pesar lo que queda';

  @override
  String get prepFinished => 'Este lote se ha terminado.';

  @override
  String get approxValues => 'Aproximado';

  @override
  String get editValues => 'Editar valores';

  @override
  String get editValuesHint =>
      'Solo cambia esta entrada. Para corregir el alimento la próxima vez, edítalo desde Mis alimentos.';

  @override
  String get editLibraryHint => 'Se guarda como alimento tuyo, con la misma foto';

  @override
  String per100Line(String energy, String unit) {
    return '$energy por 100 $unit';
  }

  @override
  String get rawLabel => 'Crudo';

  @override
  String get cookedLabel => 'Cocido';

  @override
  String get rawHint => 'Peso antes de cocinar';

  @override
  String cookedHint(String factor) {
    return 'Peso ya cocinado (×$factor el peso en crudo)';
  }

  @override
  String get servingsUnit => 'raciones';

  @override
  String logAmount(String energy) {
    return 'Apuntar · $energy';
  }

  @override
  String get catFruit => 'Fruta';

  @override
  String get catVeg => 'Verdura';

  @override
  String get catMeat => 'Carne';

  @override
  String get catFish => 'Pescado';

  @override
  String get catEgg => 'Huevos';

  @override
  String get catDairy => 'Lácteos';

  @override
  String get catGrain => 'Cereales';

  @override
  String get catBakery => 'Pan';

  @override
  String get catLegume => 'Legumbres';

  @override
  String get catNut => 'Frutos secos';

  @override
  String get catOil => 'Aceites';

  @override
  String get catPantry => 'Despensa';

  @override
  String get catDrink => 'Bebidas';

  @override
  String get catSauce => 'Salsas';

  @override
  String get catSpice => 'Especias';

  @override
  String get searchFoodsPrompt => '¿Qué has comido?';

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
  String get shelfEmpty => 'Busca un alimento o hazle una foto al tuyo: aquí saldrán los que más apuntes.';

  @override
  String get repeatEntry => 'Repetir';

  @override
  String get notifSuppChannel => 'Suplementos';

  @override
  String get notifSuppChannelWhy => 'Aviso diario para tomar tus suplementos';

  @override
  String get energySplit => 'De dónde vienen las calorías';

  @override
  String get typicalServing => 'Ración típica';

  @override
  String cookedYieldLine(String factor) {
    return 'Pesa $factor veces lo que en crudo';
  }

  @override
  String get readyDishes => 'Platos';

  @override
  String weightLastLine(String weight) {
    return 'Última pesada $weight';
  }

  @override
  String get proteinAnimalShort => 'Animal';

  @override
  String get proteinPlantShort => 'Vegetal';

  @override
  String kcalFromMacros(String value) {
    return 'Estos macros suman unos $value';
  }

  @override
  String get useValue => 'Usar';

  @override
  String get suppRowHint => 'Toca para marcar · mantén para ver';

  @override
  String get suppPhoto => 'Foto';

  @override
  String get suppDose => 'Dosis';

  @override
  String get suppDoseHint => '5 g, 2 cápsulas…';

  @override
  String get suppRemind => 'Avisarme';

  @override
  String mealPlanDefault(int n) {
    return 'Plan $n';
  }

  @override
  String get mealPlansTitle => 'Planes de comida';

  @override
  String get mealPlanNew => 'Nuevo plan';

  @override
  String fromPlan(String name) {
    return 'Del plan $name';
  }

  @override
  String get logPlan => 'Apuntar';

  @override
  String get planFromDay => 'Copiar este día';

  @override
  String get planNewHint => 'Planea tus días como tus rutinas y luego apunta una comida entera de un toque.';

  @override
  String get planLogDay => 'Apuntar las comidas vacías';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n alimentos apuntados',
      one: '1 alimento apuntado',
    );
    return '$_temp0';
  }

  @override
  String get planNoPlan => 'Sin plan';

  @override
  String get planWeekHint => 'Toca un día para darle un plan.';

  @override
  String get planDuplicate => 'Duplicar';

  @override
  String planDeleteTitle(String name) {
    return '¿Borrar $name?';
  }

  @override
  String get planDeleteBody => 'Lo que ya apuntaste se queda como está.';

  @override
  String get sectionBeta => 'Beta';

  @override
  String get nutritionBeta => 'Nutrición';

  @override
  String get nutritionBetaHint => 'Comidas, agua y suplementos';

  @override
  String get nutritionAboutTitle => 'Sobre Nutrición';

  @override
  String get nutritionAboutSub => 'Qué es y qué no será nunca.';

  @override
  String get nutritionAboutWhatTitle => 'Parte de tu entreno';

  @override
  String get nutritionAboutWhat =>
      'Una forma sencilla de apuntar comidas, agua, proteína y suplementos junto a tus entrenos. StrideLift es ante todo una app de gimnasio: Nutrición está para que lo tengas todo en un mismo sitio, no para sustituir a una app de dietas.';

  @override
  String get nutritionAboutScanTitle => 'Sin escáner, nunca';

  @override
  String get nutritionAboutScan =>
      'Escanear un código de barras y que se rellene todo solo sería cómodo. Pero necesita internet y una base de datos enorme en línea, y lo que comes acaba en servidores ajenos. Esos datos dicen cuándo comes, qué comes y cómo cuidas tu cuerpo, y pueden usarse para publicidad o acabar en manos de grandes empresas. Por eso no hay escáner, ni lo habrá.';

  @override
  String get nutritionAboutLocalTitle => 'Todo en tu móvil';

  @override
  String get nutritionAboutLocal =>
      'Hundreds of foods come inside the app, many with photos. You can add your own and change their values. What you log stays on your phone and in your own backups.';

  @override
  String get nutritionAboutBetaTitle => 'Todavía en beta';

  @override
  String get nutritionAboutIdeasTitle => 'Ideas y sugerencias';

  @override
  String get nutritionAboutBeta =>
      'Si echas algo en falta, proponlo en GitHub. Eso sí, ni escáner ni una base de datos más grande: además de tu privacidad, haría la app mucho más pesada. ¿No necesitas Nutrición? Apágala en Ajustes y tus datos se quedan.';

  @override
  String get nutritionAboutSuggest => 'Proponer una idea';

  @override
  String get betaAboutTitle => 'Sobre la beta';

  @override
  String get betaAboutWhyTitle => 'Por qué están en beta';

  @override
  String get betaAboutWhy =>
      'Rutas y Recuperación ya funcionan, pero son jóvenes. Algunas pantallas y detalles aún pueden cambiar mientras se pulen.';

  @override
  String get betaAboutDataTitle => 'Tus datos están a salvo';

  @override
  String get betaAboutData =>
      'Lo que apuntas aquí se guarda como lo demás y entra en tu copia de seguridad. Apagar una beta solo la esconde: tus datos se quedan.';

  @override
  String get betaAboutNextTitle => 'Lo que viene';

  @override
  String get betaAboutNext =>
      'Mejoran con cada versión, en parte gracias a lo que me cuentas. Cuando estén acabadas saldrán de la beta, como hizo Nutrición.';

  @override
  String get betaAboutIdeas => '¿Algo raro o echas algo en falta? Cuéntamelo en GitHub y va a la lista.';

  @override
  String get nutritionAboutOk => 'Entendido';

  @override
  String get planShare => 'Compartir';

  @override
  String get planImport => 'Importar un plan';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n planes importados',
      one: '1 plan importado',
    );
    return '$_temp0';
  }

  @override
  String get planImportNone => 'Ese archivo no trae planes de comida.';

  @override
  String get planMoveUp => 'Subir';

  @override
  String get planMoveDown => 'Bajar';

  @override
  String get cutoutEdit => 'Retocar recorte';

  @override
  String get cutoutEditHint =>
      'Desliza para borrar o recuperar. Toca una zona para quitarla o devolverla entera. Con dos dedos, zoom.';

  @override
  String get cutoutErase => 'Borrar';

  @override
  String get cutoutRestore => 'Recuperar';

  @override
  String get cutoutReset => 'Volver al automático';

  @override
  String get cutoutByHand => 'Recortar a mano';

  @override
  String notifSuppTitleFor(String names) {
    return 'Te toca: $names';
  }

  @override
  String get notifSuppTap => 'Márcalo en StrideLift cuando lo tomes.';

  @override
  String get suppNoneToday => 'Hoy no te toca ninguno.';

  @override
  String get suppOtherDays => 'Otros días';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Cada $n días', one: 'Cada día');
    return '$_temp0';
  }

  @override
  String get suppDaily => 'Cada día';

  @override
  String suppFromDate(String date) {
    return 'desde el $date';
  }

  @override
  String suppUntilDate(String date) {
    return 'hasta el $date';
  }

  @override
  String get suppSomeDays => 'Algunos días';

  @override
  String get suppEveryShort => 'Cada X días';

  @override
  String get suppWhen => 'Cuándo';

  @override
  String get suppEveryLead => 'Cada';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'días', one: 'día');
    return '$_temp0';
  }

  @override
  String get suppStarts => 'Empieza';

  @override
  String get suppEnds => 'Termina';

  @override
  String get suppTomorrow => 'Mañana';

  @override
  String get suppPickDate => 'Elegir fecha';

  @override
  String get suppNever => 'Nunca';

  @override
  String get suppOneWeek => 'En 1 semana';

  @override
  String get suppOneMonth => 'En 1 mes';

  @override
  String get planPickHint => 'Elige el plan de este día o crea uno nuevo.';

  @override
  String planSetForDay(String day) {
    return 'Plan puesto para el $day';
  }

  @override
  String get planSaved => 'Plan guardado';

  @override
  String get planDiscardTitle => '¿Descartar los cambios?';

  @override
  String get planDiscardBody => 'Lo que has cambiado no se guardará.';

  @override
  String get planDiscard => 'Descartar';

  @override
  String get planEdit => 'Editar plan';

  @override
  String get planNameHint => 'Nombre del plan';

  @override
  String get planDaysQuestion => '¿Qué días?';

  @override
  String get planDaysHint => 'Esos días saldrá en Nutrición para apuntarlo de un toque.';

  @override
  String get planDaysNone => 'Elige al menos un día o no saldrá en ningún sitio.';

  @override
  String get planNothingToLog => 'Esas comidas ya están apuntadas';

  @override
  String get planSave => 'Guardar plan';

  @override
  String get planToday => 'Plan de hoy';

  @override
  String get planLogRest => 'Apuntar el resto';

  @override
  String get dishNew => 'Crear mi plato';

  @override
  String get dishNewHint => 'Elige ingredientes y cantidades, guárdalo y apúntalo de un toque.';

  @override
  String get dishEdit => 'Editar plato';

  @override
  String get dishNameHint => 'Ej. Lentejas de mi madre';

  @override
  String get dishIngredients => 'Ingredientes';

  @override
  String get dishEmptyHint => 'Añade lo que lleva con la cantidad que sueles comer.';

  @override
  String get dishSave => 'Guardar plato';

  @override
  String get dishNeedsName => 'Ponle un nombre';

  @override
  String get dishNeedsItems => 'Añade al menos un ingrediente';

  @override
  String get suppHistory => 'Últimos 14 días';

  @override
  String suppTakenOf(int n, int total) {
    return '$n de $total tomados';
  }

  @override
  String get suppNoReminder => 'Sin aviso';

  @override
  String get suppMarkTaken => 'Marcar como tomado';

  @override
  String get suppUnmark => 'Desmarcar';

  @override
  String get suppEdit => 'Editar';

  @override
  String get mealMoveTo => 'Mover a';

  @override
  String get mealClear => 'Vaciar comida';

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
  String get mealCleared => 'Comida vaciada';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alimentos movidos',
      one: '1 alimento movido',
    );
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => 'Repetir el día entero';

  @override
  String createFoodNamed(String name) {
    return 'Crear «$name»';
  }

  @override
  String get entryDay => 'Día';

  @override
  String get movedToDay => 'Movido';

  @override
  String get favFoodsHint => 'Toca ☆ en un alimento';

  @override
  String get favFoodsEmpty => 'Toca la estrella de cualquier alimento para tenerlo aquí, a un toque.';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comidas',
      one: '1 comida',
    );
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty => 'Guarda una comida desde su menú ••• o crea tu propio plato.';

  @override
  String get sugarLimitLabel => 'Tope de azúcar';

  @override
  String get sodiumLimitLabel => 'Tope de sodio';

  @override
  String get waterOptions => 'Opciones del agua';

  @override
  String get waterNone => 'Aún no has apuntado agua.';

  @override
  String get waterDailyGoal => 'Agua al día';

  @override
  String get trackersScreen => 'Pantalla';

  @override
  String get vesselMotion => 'Agua y batido en movimiento';

  @override
  String get vesselMotionHint =>
      'Apágalo si notas la pantalla lenta: los vasos se siguen llenando, solo dejan de moverse.';

  @override
  String get planFixedWeek => 'Semana fija';

  @override
  String get planRotation => 'Rotación';

  @override
  String get rotationTitle => 'ROTACIÓN';

  @override
  String get rotationHint => 'Te toca la siguiente de la lista, sea el día que sea.';

  @override
  String get rotationEmpty => 'Añade tus rutinas en el orden en que las harás: A, B, C…';

  @override
  String rotationProgress(int done, int total) {
    return '$done de $total hechas en esta vuelta';
  }

  @override
  String get rotationNext => 'Siguiente';

  @override
  String get rotationAdd => 'Añadir rutinas';

  @override
  String get rotationPickHint => 'Se añaden en el orden en que las tocas.';

  @override
  String get rotationSkip => 'Saltar a la siguiente';

  @override
  String get rotationRestart => 'Empezar vuelta nueva';

  @override
  String get rotationMakeNext => 'Que sea la siguiente';

  @override
  String get rotationRemove => 'Quitar de la rotación';

  @override
  String rotationPlace(int n, int total) {
    return '$n de $total de la rotación';
  }

  @override
  String get moveToDay => 'Mover a otro día';

  @override
  String get moveToDayHint => 'Solo esta vez; tu plan semanal no cambia.';

  @override
  String get movedToast => 'Entreno movido';

  @override
  String get backToPlan => 'Volver al plan semanal';

  @override
  String get tomorrow => 'Mañana';

  @override
  String get untrainedTab => 'Sin entrenar';

  @override
  String get untrainedRecent => 'Reciente';

  @override
  String get untrainedLong => 'Hace mucho';

  @override
  String untrainedWaiting(String list) {
    return 'Llevan más tiempo esperando: $list';
  }

  @override
  String get untrainedAllRecent => 'Todos los músculos han trabajado esta semana. Bien.';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Hace $n días',
      one: 'Entrenado ayer',
      zero: 'Entrenado hoy',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => 'Aún sin entrenar';

  @override
  String get layoutSetting => 'Vista del entreno';

  @override
  String get layoutCards => 'Tarjetas';

  @override
  String get layoutList => 'Lista';

  @override
  String get layoutHint =>
      'Tarjetas enseña un ejercicio cada vez. Lista enseña todo el entreno en una pantalla, serie a serie.';

  @override
  String get layoutRowHint => 'Un ejercicio cada vez o todo el entreno en lista';

  @override
  String get previousCol => 'ANTERIOR';

  @override
  String get usePrevious => 'Usar lo de la última vez';

  @override
  String get skipShort => 'Saltar';

  @override
  String get moveUp => 'Subir';

  @override
  String get moveDown => 'Bajar';

  @override
  String get widgetNutritionOff => 'Activa Nutrición en Ajustes › Beta para usar este widget.';

  @override
  String get widgetNutritionOffHome => 'Activa Nutrición en Ajustes › Inicio para usar este widget.';

  @override
  String get widgetPickShake => 'Elige tu batido';

  @override
  String get heatRangeSetting => 'Calendario de actividad';

  @override
  String get heatRangeWeeks => '12 semanas';

  @override
  String get heatRangeYear => '12 meses';

  @override
  String get heatRangeHint =>
      '12 meses enseña el año entero. Deslízalo de lado para ir hacia atrás, hasta tu primer entreno.';

  @override
  String get pdfPlan => 'Plan en PDF';

  @override
  String get pdfPlanHint => 'Una hoja limpia con tu semana y cada rutina, lista para imprimir o enviar.';

  @override
  String get pdfExport => 'Exportar en PDF';

  @override
  String get pdfFooter => 'Free and open source';

  @override
  String get shakeTag => 'Es un batido';

  @override
  String get shakeTagHint => 'Sale en «Tu batido»';

  @override
  String get shakeNone => 'Marca tus batidos y aquí saldrán solo esos.';

  @override
  String get shakeMarkLabel => 'MARCAR COMO BATIDO';

  @override
  String get shakeNew => 'Nuevo batido';

  @override
  String get shakeUntag => 'No es un batido';

  @override
  String get pdfKicker => 'PLAN DE ENTRENAMIENTO';

  @override
  String get pdfStatDays => 'DÍAS / SEMANA';

  @override
  String get pdfStatMinutes => 'MIN / ENTRENO';

  @override
  String pdfMinutes(int n) {
    return '≈ $n min';
  }

  @override
  String get workoutNotesTitle => 'Notas del ejercicio';

  @override
  String get workoutNoteEvery => 'Siempre';

  @override
  String get workoutNoteNext => 'La próxima vez';

  @override
  String get workoutNoteEveryHint =>
      'Sale cada vez que haces este ejercicio. Ideal para la altura del asiento o la polea.';

  @override
  String get workoutNoteNextHint => 'Sale solo la próxima vez y luego desaparece.';

  @override
  String workoutNoteFromLast(String date) {
    return 'De la última vez · $date';
  }

  @override
  String get workoutNoteHint => 'Asiento en el agujero 2, polea a 19…';

  @override
  String get notePinWorkout => 'Ver durante el entreno';

  @override
  String get assistedSetting => 'Máquina asistida';

  @override
  String get assistedSettingHint =>
      'El peso te ayuda, así que menos es mejor: tus récords y sugerencias van a la baja.';

  @override
  String get assistedRecordHint => 'Menos ayuda';

  @override
  String get trainAgainLabel => '¿Aún no has entrenado? Recordar otra vez';

  @override
  String get trainAgainOff => 'No';

  @override
  String trainAgainAfter(int n) {
    return '+$n h';
  }

  @override
  String get trainAgainHint => 'Solo una vez, y solo si ese día no has apuntado ningún entreno.';

  @override
  String get notifTrainAgainBody => 'Todavía estás a tiempo de entrenar hoy.';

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
    return 'más ligero: $n entrenos seguidos sin todas las repes';
  }

  @override
  String get historyTitle => 'Historial';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n ENTRENOS', one: '1 ENTRENO');
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Ningún entreno este mes';

  @override
  String get historyEmptyHint => 'Desliza de lado o usa las flechas para ver otros meses.';

  @override
  String historyMore(int n) {
    return '+$n más';
  }

  @override
  String get stopwatch => 'Cronómetro';

  @override
  String get proteinSource => 'Origen de la proteína';

  @override
  String get proteinMixedShort => 'Mixta';

  @override
  String get kcalActive => 'activas';

  @override
  String get kcalEstimated => 'estimado';

  @override
  String get kcalYours => 'tu valor';

  @override
  String kcalTotalRest(String value) {
    return '$value en total, contando lo que gastas en reposo';
  }

  @override
  String get inclineLabel => 'Inclinación';

  @override
  String get kcalUseOwn => 'Usar mi valor';

  @override
  String get kcalBackToEstimate => 'Volver al estimado';

  @override
  String get kcalNeedsData => 'Pon distancia y tiempo para estimar las calorías';

  @override
  String get kcalHowEstimated =>
      'Estimado con la distancia, el tiempo, la inclinación y tu peso (fórmula ACSM).';

  @override
  String get kcalOwnTitle => 'Calorías activas';

  @override
  String get planMine => 'Mi plan';

  @override
  String get planNew => 'Nuevo plan';

  @override
  String get planSaveWeek => 'Guardar esta semana';

  @override
  String get planSaveWeekHint => 'Guarda la semana actual como un plan al que volver';

  @override
  String get planEmptyWeek => 'Empezar una semana vacía';

  @override
  String get planEmptyWeekHint => 'Tu semana actual se queda guardada como plan';

  @override
  String get planName => 'Nombre del plan';

  @override
  String get planRename => 'Cambiar nombre';

  @override
  String get planDelete => 'Borrar plan';

  @override
  String get plansHint => 'Los cambios en la semana se guardan en el plan elegido';

  @override
  String get progression => 'Progresión';

  @override
  String get progManual => 'Manual';

  @override
  String get progManualHint => 'Sin sugerencias: tú eliges cada peso.';

  @override
  String get progLinear => 'Lineal';

  @override
  String get progLinearHint => 'Si cumples todas las repes, sube el peso.';

  @override
  String get progDouble => 'Doble progresión';

  @override
  String get progDoubleHint => 'Más repes hasta el tope del rango y luego más peso.';

  @override
  String get progVolume => 'Repes, series y peso';

  @override
  String get progVolumeHint => 'Repes hasta el tope, luego una serie más y luego más peso.';

  @override
  String get progAmrap => 'Última serie a tope';

  @override
  String get progAmrapHint =>
      'Última serie: todas las repes que puedas. Si doblas el objetivo, sube el doble.';

  @override
  String get progStep => 'Salto de peso';

  @override
  String get progRange => 'Rango de repes';

  @override
  String get progSets => 'Series';

  @override
  String get progDeload => 'Más ligero tras';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n fallos', one: '1 fallo');
    return '$_temp0';
  }

  @override
  String get progDeloadPct => 'Bajar un';

  @override
  String get progApply => 'Rellenar el siguiente entreno';

  @override
  String get progApplyHint => 'Apagado, solo sale como sugerencia.';

  @override
  String get nextMoreReps => 'mismo peso, una repe más';

  @override
  String get nextAddSet => 'una serie más';

  @override
  String get nextAmrap => 'última serie: todas las que puedas';

  @override
  String leftAfterKcal(String kcal) {
    return 'Te quedarán $kcal';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return 'Te quedarán $kcal y $grams g de proteína';
  }

  @override
  String leftAfterOver(String kcal) {
    return '$kcal por encima de tu objetivo';
  }

  @override
  String perDayUnit(String unit) {
    return '$unit al día';
  }

  @override
  String get byZone => 'Por zona';

  @override
  String get importAlreadyHave => 'Ya tienes estas rutinas. Puedes añadirlas otra vez como copia.';

  @override
  String get importAsCopy => 'Añadir como copia';

  @override
  String get routineExerciseNote => 'Nota de la rutina';

  @override
  String get importRoutineNotes => 'Añadir las notas de rutina que falten';

  @override
  String get routineNotesAdded => 'Notas de rutina añadidas';

  @override
  String get importOwned => 'Ya la tienes';

  @override
  String get setDuplicated => 'Serie duplicada';

  @override
  String get setTypeCluster => 'Cluster';

  @override
  String get setTypeClusterInfo =>
      'Una serie partida en bloques pequeños con 15–30 segundos entre ellos. Apunta las repeticiones totales.';

  @override
  String timesBodyweight(String value) {
    return '$value× tu peso corporal';
  }

  @override
  String get archiveRoutine => 'Archivar rutina';

  @override
  String get routineArchived => 'Rutina archivada';

  @override
  String get archivedRoutines => 'Archivadas';

  @override
  String get autoBackup => 'Copia automática';

  @override
  String get autoBackupHint =>
      'Guarda un ZIP con todos tus datos en la carpeta que elijas. Sincroniza esa carpeta con Nextcloud, Syncthing o la app que uses para tener la copia fuera del móvil.';

  @override
  String get autoBackupFolder => 'Elegir carpeta';

  @override
  String get autoBackupNoFolder => 'Sin carpeta';

  @override
  String get autoBackupOff => 'Desactivada';

  @override
  String get autoBackupWorkout => 'Tras cada entreno';

  @override
  String get autoBackupDaily => 'Una vez al día';

  @override
  String get autoBackupWeekly => 'Una vez a la semana';

  @override
  String get autoBackupOnLeave => 'Al salir de la app';

  @override
  String get autoBackupKeep => 'Copias a guardar';

  @override
  String get autoBackupNow => 'Hacer copia ahora';

  @override
  String autoBackupLast(String when) {
    return 'Última copia $when';
  }

  @override
  String get autoBackupNever => 'Aún no hay copias';

  @override
  String get autoBackupLost => 'No se pudo guardar la última copia. Vuelve a elegir la carpeta.';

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
  String get autoBackupSaved => 'Copia guardada';

  @override
  String get prepPortions => 'Raciones';

  @override
  String get rotationAddRest => 'Añadir día de descanso';

  @override
  String get rotationRestHint => 'Pasa solo al día siguiente';

  @override
  String get rotationRestToday => 'Hoy';

  @override
  String get rotationSkipRest => 'Saltar este descanso';

  @override
  String rotationRestUpNext(String name) {
    return 'Después: $name';
  }

  @override
  String get trainAnyway => 'Entrenar igualmente';

  @override
  String get healthTitle => 'Salud';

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
  String get healthSetting => 'Datos de salud';

  @override
  String get healthSettingHint => 'Datos de Health Connect en Progreso';

  @override
  String get healthPickTitle => 'Datos de salud';

  @override
  String get healthPickHint =>
      'Pick what to bring from Health Connect. Android asks once for each one. It\'s only read. It stays on your phone and in your own backups.';

  @override
  String get healthGroupHeart => 'Corazón';

  @override
  String get healthGroupVitals => 'Constantes';

  @override
  String get healthGroupActivity => 'Actividad';

  @override
  String get healthRestingHr => 'Pulso en reposo';

  @override
  String get healthHeartRate => 'Pulso medio';

  @override
  String get healthHrv => 'Variabilidad cardiaca';

  @override
  String get healthSpo2 => 'Oxígeno en sangre';

  @override
  String get healthRespiration => 'Frecuencia respiratoria';

  @override
  String get healthBloodPressure => 'Tensión arterial';

  @override
  String get healthTemperature => 'Temperatura corporal';

  @override
  String get healthSleep => 'Sueño';

  @override
  String get healthDistance => 'Distancia';

  @override
  String get healthFloors => 'Pisos subidos';

  @override
  String get healthElevation => 'Desnivel subido';

  @override
  String get healthActiveKcal => 'Calorías activas';

  @override
  String get healthNoData => 'Aún sin datos';

  @override
  String get healthReadFailed => 'No se pudo leer';

  @override
  String get healthAllow => 'Toca para permitir';

  @override
  String get healthLast7 => 'Últimos 7 días';

  @override
  String get healthAvg30 => 'Media 30 días';

  @override
  String get healthLow => 'Mínimo';

  @override
  String get healthHigh => 'Máximo';

  @override
  String get healthFrom => 'De Health Connect · últimos 30 días';

  @override
  String get healthBpm => 'lpm';

  @override
  String get healthBreaths => 'resp/min';

  @override
  String get weekTab => 'Semana';

  @override
  String get muscleSetsList => 'Series por músculo';

  @override
  String get fatTrans => 'Trans';

  @override
  String get fatTypesHint => 'Opcional. Deja en blanco lo que no ponga la etiqueta.';

  @override
  String get sessionPhotos => 'Fotos del entreno';

  @override
  String get sessionPhotosAdd => 'Añadir fotos';

  @override
  String get sessionPhotosHint => 'También se guardan en Tus fotos.';

  @override
  String get ladderTitle => 'Progresión';

  @override
  String get ladderHint =>
      'Ordena los pasos de más fácil a más difícil. Cuando hagas 3 series de 8 dos sesiones seguidas (5 en los lentos), StrideLift te propone el siguiente.';

  @override
  String get ladderBuiltIn =>
      'Parte de la progresión de la app. Añade, quita u ordena pasos y pasa a ser la de esta rutina.';

  @override
  String get ladderNone => 'Aún no tiene. Toca para crear una.';

  @override
  String ladderStep(int n, int total) {
    return 'Paso $n de $total';
  }

  @override
  String get ladderAdd => 'Añadir paso';

  @override
  String get ladderInRoutine => 'En la rutina';

  @override
  String get ladderClear => 'Usar la de la app';

  @override
  String get ladderPick => 'Elige un paso';

  @override
  String get periodWeek => 'esta semana';

  @override
  String get periodMonth => 'este mes';

  @override
  String get periodYear => 'este año';

  @override
  String get periodAll => 'desde siempre';

  @override
  String get settingsSearch => 'Busca un ajuste o pregunta';

  @override
  String get settingsNoResults => 'Ningún ajuste se llama así';

  @override
  String get settingsGroupApp => 'Tu app';

  @override
  String get settingsGroupHome => 'Inicio y extras';

  @override
  String get settingsGroupData => 'Datos y ayuda';

  @override
  String get healthAllowAll => 'Activar todo';

  @override
  String get healthSeeAll => 'Ver todo';

  @override
  String get healthPinTitle => 'En la tarjeta';

  @override
  String get healthPinHint => 'Elige hasta 3 para la tarjeta de Progreso.';

  @override
  String get blurSetting => 'Desenfoque';

  @override
  String get blurSettingHint => 'Quítalo si el móvil va lento';

  @override
  String get lowEndTitle => 'Tu móvil va justo de memoria';

  @override
  String get lowEndBody =>
      'Sin desenfoque todo irá más fluido en él. Puedes volver a ponerlo en Ajustes → General.';

  @override
  String get lowEndOff => 'Quitar desenfoque';

  @override
  String get lowEndKeep => 'Dejarlo';

  @override
  String get momentsThisMonth => 'Este mes';

  @override
  String get momentsDays => 'Días con foto';

  @override
  String get awardsPick => 'Elegir para tu perfil';

  @override
  String get awardsPickHint => 'Toca las que quieres en tu perfil';

  @override
  String get gymPassPicture => 'Guardar una foto del código';

  @override
  String get gymPassPictureHint => 'Para códigos que la app no lee: enseña tu foto con el brillo al máximo';

  @override
  String get gymPassPictureFormat => 'Foto';

  @override
  String get gymPassUsePicture => 'Guardar la foto';

  @override
  String get gymPassChangePicture => 'Cambiar la foto';

  @override
  String get cropTitle => 'Recorta el código';

  @override
  String get cropHint => 'Mueve las esquinas para que solo quede el código';

  @override
  String get rotatePhoto => 'Girar';

  @override
  String get cardioNoSets => 'El cardio no suma a tus series por músculo de la semana';

  @override
  String get countsAsWater => 'Cuenta como agua';

  @override
  String get countsAsWaterHint => 'Para batidos con agua: al apuntarlo también suma a tu agua';

  @override
  String get waterPerServing => 'Agua por ración';

  @override
  String get estOneRm => '1RM estimado';

  @override
  String get newInWorkout => 'Nuevo en este entreno';

  @override
  String newInWorkoutHint(String routine) {
    return 'Añádelo a $routine con las series que acabas de hacer. El resto de la rutina no cambia.';
  }

  @override
  String get addedToRoutine => 'Añadido';

  @override
  String get addShort => 'Añadir';

  @override
  String get allTimeLifted => 'LEVANTADO';

  @override
  String get pctBodyweight => '% de tu peso';

  @override
  String get ofBodyweight => 'de tu peso';

  @override
  String get recoveryStateMid => 'Recuperando';

  @override
  String get recoveryStateReady => 'Listo';

  @override
  String recoveringIn(String time) {
    return 'Recuperando en $time';
  }

  @override
  String readyIn(String time) {
    return 'Listo en $time';
  }

  @override
  String get recoveryReadyNow => 'Listo para entrenarlo otra vez';

  @override
  String get restAfterThisSet => 'Descanso tras esta serie';

  @override
  String restUsual(String time) {
    return 'El de siempre: $time';
  }

  @override
  String get restJustToday => 'Solo para esta serie, hoy';

  @override
  String get restUseUsual => 'Volver al descanso de siempre';

  @override
  String get restChange => 'Cambiar';

  @override
  String get noRestTimer => 'Sin temporizador';

  @override
  String get sessionMuscles => 'Músculos de este entreno';

  @override
  String get sessionMusclesHint =>
      'Lo tenue está por hacer, lo vivo ya está hecho. Series por músculo; los secundarios cuentan la mitad.';

  @override
  String get miniBodySetting => 'Mapa muscular pequeño en las rutinas';

  @override
  String get miniBodySettingHint => 'Músculos de cada rutina';

  @override
  String get balanceTitle => 'Equilibrio de fuerza';

  @override
  String get balanceWhy => 'Cómo funciona';

  @override
  String get balanceGood => 'Tus ejercicios básicos están equilibrados';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift va atrasado: te faltan unos $gap';
  }

  @override
  String get balanceHint =>
      'Compara tus 1RM estimados de los últimos 4 meses con proporciones clásicas: sentadilla 100 %, peso muerto 120 %, banca 75 %, remo 52 %, press militar 45 %. Un ejercicio muy por debajo del resto suele ser un punto débil al que darle más trabajo.';

  @override
  String get balanceEven => 'En equilibrio';

  @override
  String get balanceBehindShort => 'Atrasado';

  @override
  String get balanceAheadShort => 'Adelantado';

  @override
  String get holdProgress => 'Progresión por tiempo';

  @override
  String get holdProgressHint => 'Suma segundos cuando aguantas todas las series';

  @override
  String holdProgressOn(int s) {
    return '+$s s cada vez que aguantas todas las series';
  }

  @override
  String get paceTitle => 'Ritmo semanal';

  @override
  String get paceOn => 'Vas a buen ritmo';

  @override
  String get paceTooFast => 'Más rápido que el rango que pusiste';

  @override
  String get paceTooSlow => 'Más lento que el rango que pusiste';

  @override
  String get paceWrongWay => 'Vas en la dirección contraria';

  @override
  String get paceDrifting => 'Te mueves más de lo que permite mantener';

  @override
  String get paceSetAim => 'Toca para poner qué buscas';

  @override
  String get paceBasis =>
      'Tendencia de tus pesajes de las últimas 3 semanas, para que una cena salada no te engañe.';

  @override
  String get paceAimTitle => '¿Qué buscas?';

  @override
  String get paceAimHint => 'La tarjeta te dice si tu ritmo semanal encaja';

  @override
  String get paceLose => 'Perder';

  @override
  String get paceHold => 'Mantener';

  @override
  String get paceGain => 'Ganar';

  @override
  String get paceAuto => 'Automático';

  @override
  String get paceLoseRange => 'Entre 0,5 y 1 % de tu peso por semana';

  @override
  String get paceHoldRange => 'Dentro de un 0,25 % por semana';

  @override
  String get paceGainRange => 'Entre 0,25 y 0,5 % de tu peso por semana';

  @override
  String get paceAutoHint => 'Según tu objetivo de peso';

  @override
  String get weekShort => 'sem';

  @override
  String get weightStack => 'Pila de pesos';

  @override
  String get weightStackHint =>
      'Los pesos que tiene de verdad esta máquina. Los botones + y −, la progresión y las descargas solo caen en ellos.';

  @override
  String get weightStackOff => 'Apagada: saltos de peso normales';

  @override
  String get stackFrom => 'Desde';

  @override
  String get stackTo => 'Hasta';

  @override
  String get stackEvery => 'Cada';

  @override
  String get stackFill => 'Rellenar la pila';

  @override
  String get stackTapToFix => 'Toca un peso para corregir uno raro o quitarlo.';

  @override
  String get stackAddWeight => 'Añadir un peso';

  @override
  String get stackEditWeight => 'Peso en el pasador';

  @override
  String get stackClear => 'Quitar la pila';

  @override
  String stackCount(int n) {
    return '$n pesos';
  }

  @override
  String get healthLinksTitle => 'Con tus entrenos';

  @override
  String get healthLinkHeart => 'Pulso de tu reloj';

  @override
  String get healthLinkHeartHint =>
      'Pulso medio y máximo de cada entreno, sea cual sea el reloj que lo grabó';

  @override
  String get healthLinkWorkouts => 'Entrenos de tu reloj';

  @override
  String get healthLinkWorkoutsHint =>
      'Carreras, bici, natación y deportes de los últimos 30 días. Nunca duplica uno que hayas apuntado aquí.';

  @override
  String get healthLinkWeight => 'Pesajes de otras apps';

  @override
  String get healthLinkWeightHint =>
      'Los pesajes de tu báscula de los últimos 30 días. Nunca pisa uno que hayas escrito tú.';

  @override
  String get healthLinkDenied => 'Health Connect no dio permiso';

  @override
  String get healthOpenSettings => 'Abrir';

  @override
  String hrMaxShort(int bpm) {
    return 'máx $bpm';
  }

  @override
  String get setNote => 'Nota de esta serie';

  @override
  String get setNoteHint => 'Agarre, una molestia, algo que te funcionó…';

  @override
  String setNoteLast(String note) {
    return 'La última vez: $note';
  }

  @override
  String get lastTimeNotes => 'La última vez';

  @override
  String setNoteLine(int n, String note) {
    return 'Serie $n · $note';
  }

  @override
  String get newMeasure => 'Nueva medida';

  @override
  String get newMeasureHint => 'Lo que quieras seguir: muñeca, pulso en reposo, agua corporal…';

  @override
  String get measureKindLength => 'Longitud';

  @override
  String get measureKindLengthHint => 'En cm o pulgadas, como las demás';

  @override
  String get measureKindOther => 'Otra';

  @override
  String get measureKindOtherHint => 'Con tu propia unidad';

  @override
  String get measureUnit => 'Unidad';

  @override
  String get measureUnitHint => 'mm, ppm, kg…';

  @override
  String get measureNameHint => 'Muñeca, pulso en reposo…';

  @override
  String get measureRename => 'Cambiar nombre';

  @override
  String measureDeleteTitle(String name) {
    return '¿Borrar $name?';
  }

  @override
  String get measureDeleteBody => 'Se borran también todos los valores que apuntaste.';

  @override
  String get measureDelete => 'Borrar esta medida';

  @override
  String get measureEvery => 'Recordarme medir';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'En $n días',
      one: 'Mañana',
      zero: 'Hoy',
    );
    return '$_temp0';
  }

  @override
  String get measureDueNow => 'Toca medir';

  @override
  String get notifMeasureChannel => 'Medidas corporales';

  @override
  String get notifMeasureChannelWhy => 'Un aviso cuando toca volver a medirte.';

  @override
  String get notifMeasureTitle => 'Toca medirte';

  @override
  String notifMeasureBody(int n) {
    return '$n días desde la última vez. Mismo sitio, misma hora del día.';
  }

  @override
  String get healthLinkWrite => 'Guardar tus entrenos';

  @override
  String get healthLinkWriteHint =>
      'Cada entreno que acabes va a Health Connect con su hora y su tipo, para que otras apps también lo cuenten. Manda también los últimos 30 días.';

  @override
  String get healthWorkoutTitle => 'Entreno';

  @override
  String get circuits => 'Circuitos por tiempo';

  @override
  String get circuitsHint => 'Trabajo y pausa al reloj, ronda tras ronda';

  @override
  String get newCircuit => 'Nuevo circuito';

  @override
  String get editCircuit => 'Editar circuito';

  @override
  String get circuitDefaultName => 'Circuito';

  @override
  String get circuitNameHint => 'Nombre, como Remate de core';

  @override
  String get circuitRounds => 'Rondas';

  @override
  String get circuitRoundRest => 'Descanso entre rondas';

  @override
  String get circuitWork => 'Trabajo';

  @override
  String get circuitRest => 'Pausa';

  @override
  String get circuitAdd => 'Añadir ejercicio';

  @override
  String get circuitEmpty =>
      'Añade los ejercicios en el orden en que los harás. Uno puede ir dos veces, como la plancha lateral de cada lado.';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps ejercicios',
      one: '1 ejercicio',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds rondas',
      one: '1 ronda',
    );
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => 'Empezar';

  @override
  String get circuitGetReady => 'Prepárate';

  @override
  String circuitRoundOf(int n, int total) {
    return 'Ronda $n de $total';
  }

  @override
  String circuitNext(String name) {
    return 'Siguiente: $name';
  }

  @override
  String get circuitFinishLine => 'El último y listo';

  @override
  String get circuitDone => 'Circuito hecho';

  @override
  String circuitDoneBody(String time) {
    return '$time · guardado en tu historial';
  }

  @override
  String get circuitStopTitle => '¿Parar el circuito?';

  @override
  String get circuitStopBody => 'Lo que llevas hecho se guarda en tu historial.';

  @override
  String get circuitStop => 'Parar';

  @override
  String get circuitKeepGoing => 'Seguir';

  @override
  String circuitDeleteTitle(String name) {
    return '¿Borrar $name?';
  }

  @override
  String get circuitDeleteBody => 'Los entrenos que ya hiciste con él se quedan en tu historial.';

  @override
  String get circuitPickExercise => 'Elige un ejercicio';

  @override
  String get circuitNoSteps => 'Añade al menos un ejercicio';

  @override
  String get circuitPrevious => 'Anterior';

  @override
  String get circuitUpNext => 'Ahora viene';

  @override
  String get foodGroupNew => 'Nueva categoría';

  @override
  String get foodGroupHint => 'Platos preparados, congelados…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n alimentos',
      one: '1 alimento',
      zero: 'Aún sin alimentos',
    );
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return '¿Borrar $name?';
  }

  @override
  String get foodGroupDeleteBody => 'Tus alimentos se quedan, solo pierden esta categoría.';

  @override
  String onbHello(String name) {
    return 'Hola, $name';
  }

  @override
  String get onbPlaceHero => 'ejercicios que podrás hacer';

  @override
  String get settingsRests => 'Descansos';

  @override
  String get settingsDuring => 'Durante el entreno';

  @override
  String get settingsLook => 'Cómo se ve';

  @override
  String get importCardTitle => 'Trae aquí tus entrenos';

  @override
  String get importCardBody => 'Desde Hevy, Strong, FitNotes y más';

  @override
  String get checkInTitle => '¿Cómo llegabas?';

  @override
  String get checkInSleep => 'Sueño';

  @override
  String get checkInEnergy => 'Energía';

  @override
  String get checkInSkip => 'Opcional';

  @override
  String get checkInLevel1 => 'Fatal';

  @override
  String get checkInLevel2 => 'Mal';

  @override
  String get checkInLevel3 => 'Normal';

  @override
  String get checkInLevel4 => 'Bien';

  @override
  String get checkInLevel5 => 'Genial';

  @override
  String get checkInSetting => 'Sueño y energía';

  @override
  String get checkInSettingHint => 'Preguntar al acabar el entreno';

  @override
  String get readinessTitle => 'Sueño y energía';

  @override
  String get readinessWaiting => 'Sigue anotando tus entrenos';

  @override
  String get readinessWaitingHint => 'Con unos cuantos días buenos y malos verás cómo cambian tus marcas.';

  @override
  String readinessSleepLess(int n) {
    return 'Los días que duermes mal levantas un $n % menos';
  }

  @override
  String readinessSleepMore(int n) {
    return 'Curioso: los días que duermes mal levantas un $n % más';
  }

  @override
  String get readinessSleepNone => 'El sueño apenas cambia tus marcas';

  @override
  String readinessEnergyLess(int n) {
    return 'Los días con poca energía levantas un $n % menos';
  }

  @override
  String readinessEnergyMore(int n) {
    return 'Los días con poca energía levantas incluso un $n % más';
  }

  @override
  String get readinessEnergyNone => 'Tu energía apenas cambia tus marcas';

  @override
  String get readinessHint => 'Compara cada 1RM estimado con tu mejor marca de los 90 días anteriores.';

  @override
  String get readinessLast30 => 'Media de los últimos 30 días';

  @override
  String get kindSport => 'Deporte';

  @override
  String get clearWorkouts => 'Borrar solo los entrenos';

  @override
  String get clearWorkoutsNone => 'No hay entrenos que borrar';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '¿Borrar $n entrenos?',
      one: '¿Borrar 1 entreno?',
    );
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      'Se van el historial, los récords y las medallas. Se quedan rutinas, ejercicios, fotos, medidas, nutrición y ajustes. Exporta una copia antes si crees que los querrás.';

  @override
  String get clearWorkoutsConfirm => 'Borrar entrenos';

  @override
  String get clearWorkoutsDone => 'Entrenos borrados';

  @override
  String get reportTitle => 'Informe';

  @override
  String get reportHint => 'Elige las fechas y compártelo en PDF o CSV';

  @override
  String get reportCustom => 'Otras';

  @override
  String get reportPickRange => 'Elegir fechas';

  @override
  String get reportEmpty => 'No hay nada apuntado entre esas fechas.';

  @override
  String get reportKicker => 'INFORME DE ENTRENAMIENTO';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n días', one: '1 día');
    return '$_temp0';
  }

  @override
  String get reportWorkouts => 'ENTRENOS';

  @override
  String get reportPerWeek => 'POR SEMANA';

  @override
  String get reportHours => 'HORAS';

  @override
  String get reportVsPrev => 'Los porcentajes comparan con los mismos días justo antes.';

  @override
  String get reportRecords => 'Récords nuevos';

  @override
  String get reportLifts => 'Ejercicios';

  @override
  String get reportSessionsCol => 'DÍAS';

  @override
  String get reportBestCol => 'MEJOR 1RM';

  @override
  String get reportChangeCol => 'CAMBIO';

  @override
  String get reportBestHint =>
      'El mejor 1RM se estima con tus series. El cambio compara el primer y el último día del ejercicio en este informe.';

  @override
  String get reportMuscles => 'Series por músculo';

  @override
  String get reportBody => 'Cuerpo y recuperación';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Nutrición · media de $n días',
      one: 'Nutrición · media de 1 día',
    );
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n récords nuevos',
      one: '1 récord nuevo',
    );
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n ejercicios', one: '1 ejercicio');
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return '$kcal y $protein g de proteína al día · $days días apuntados';
  }

  @override
  String get reportSharePdf => 'Compartir PDF';

  @override
  String get reportShareCsv => 'Exportar CSV';

  @override
  String get reportChooseCsv => 'Elige qué archivos CSV compartir.';

  @override
  String get reportWeighIns => 'Registros de peso';

  @override
  String get reportSessionDetails => 'Detalles de las sesiones';

  @override
  String get reportShareCsvBoth => 'Exportar CSV (entrenos y nutrición)';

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
  String get fastTracker => 'Ayuno intermitente';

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
    return 'Ayuno $fast:$eat';
  }

  @override
  String get fastOptions => 'Opciones del ayuno';

  @override
  String get fastWindowOpen => 'Ventana de comida abierta';

  @override
  String get fastLeft => 'Quedan';

  @override
  String get fastDoneLabel => 'Objetivo cumplido';

  @override
  String get fastIdle => 'Empiézalo después de tu última comida';

  @override
  String fastLast(String time) {
    return 'Último ayuno: $time';
  }

  @override
  String fastStreak(int n) {
    return '$n seguidos';
  }

  @override
  String fastReached(String time) {
    return '$time más de tu objetivo';
  }

  @override
  String fastEndsAt(String time) {
    return 'Termina a las $time';
  }

  @override
  String fastSince(String time) {
    return 'Desde las $time';
  }

  @override
  String get fastStartedAt => '¿Cuándo empezaste el ayuno?';

  @override
  String get fastStart => 'Empezar ayuno';

  @override
  String fastFromMeal(String time) {
    return 'Desde las $time';
  }

  @override
  String get fastEnd => 'Terminar';

  @override
  String get fastCancel => 'Cancelar este ayuno';

  @override
  String get fastPlan => 'Plan de ayuno';

  @override
  String get fastPlanHint => 'Horas de ayuno : horas para comer';

  @override
  String get fastThisWeek => 'Últimos 7 días';

  @override
  String get fastCount => 'Ayunos';

  @override
  String get fastReachedCount => 'Cumplidos';

  @override
  String get fastAverage => 'Media';

  @override
  String get fastHistory => 'Últimos ayunos';

  @override
  String get notifFastLiveChannel => 'Ayuno en curso';

  @override
  String get notifFastLiveChannelWhy => 'Una cuenta atrás silenciosa mientras ayunas.';

  @override
  String get notifRecoveryChannel => 'Temporizador de recuperación';

  @override
  String get notifRecoveryChannelWhy => 'Te avisa cuando termina una fase de sauna o de frío';

  @override
  String get notifRecoveryLiveChannel => 'Recuperación en marcha';

  @override
  String get notifRecoveryLiveChannelWhy => 'Muestra el temporizador de sauna o de frío en marcha.';

  @override
  String notifRecoveryGoalAt(String time) {
    return 'Objetivo a las $time';
  }

  @override
  String get notifRecoveryGoal => 'Objetivo cumplido';

  @override
  String notifRecoveryPhaseNow(String done, String next) {
    return '$done terminado · ahora $next';
  }

  @override
  String get notifFastChannel => 'Ayuno';

  @override
  String get notifFastChannelWhy => 'Te avisa cuando termina tu ayuno.';

  @override
  String get notifFastLiveTitle => 'Ayunando';

  @override
  String notifFastLiveBody(String time) {
    return 'Tu ventana de comida se abre a las $time';
  }

  @override
  String get notifFastDoneTitle => 'Ayuno terminado';

  @override
  String notifFastDoneBody(int n) {
    return '$n horas. Ya puedes comer.';
  }

  @override
  String get newExerciseHint => 'Solo hace falta el nombre. Lo demás ayuda, pero puedes añadirlo luego.';

  @override
  String get supportThanksTitle => 'Gracias por estar aquí 🤍';

  @override
  String get supportThanksBody =>
      'StrideLift es gratis y lo será siempre, sin anuncios ni nada escondido.\n\nSi te ayuda a entrenar, invitarme a un café me alegra el día ☕\nY si no puedes, no pasa nada: una estrella en GitHub también ⭐';

  @override
  String get perfSetting => 'Rendimiento';

  @override
  String get perfSheetHint => 'Cuánto exprime StrideLift tu móvil. Debajo puedes cambiar cada parte.';

  @override
  String get perfLite => 'Ahorro';

  @override
  String get perfLiteHint => 'Sin desenfoque y con menos animación. Para móviles que van justos.';

  @override
  String get perfBalanced => 'Equilibrado';

  @override
  String get perfBalancedHint => 'Desenfoque y animaciones sin gastar batería de más.';

  @override
  String get perfMax => 'Máximo';

  @override
  String perfMaxHint(int hz) {
    return 'Desenfoque más fino y la pantalla a $hz Hz. Para móviles potentes.';
  }

  @override
  String get perfMaxHintNoHz => 'Desenfoque más fino en todo. Para móviles potentes.';

  @override
  String get perfCustom => 'Personalizado';

  @override
  String get perfTweak => 'Ajuste fino';

  @override
  String get perfFine => 'Desenfoque fino';

  @override
  String get perfFineHint => 'Bordes más suaves y un fondo más nítido detrás de las hojas';

  @override
  String perfHz(int hz) {
    return 'Pantalla a $hz Hz';
  }

  @override
  String get perfHzHint => 'Todo se desliza más suave, a cambio de algo más de batería';

  @override
  String get lowEndLiteBody =>
      'Con el modo Ahorro (sin desenfoque y con menos animación) irá más fluido. Lo cambias en Ajustes → General → Rendimiento.';

  @override
  String get lowEndLiteOn => 'Activar Ahorro';

  @override
  String get dayOffHint => 'Tu racha y el aviso respetan este día';

  @override
  String get dayOffTrained => 'Entrené, pero no lo apunté';

  @override
  String get dayOffSick => 'Enfermedad';

  @override
  String get dayOffTravel => 'Viaje';

  @override
  String get dayOffInjury => 'Lesión';

  @override
  String get dayOffRest => 'Descanso';

  @override
  String get altsTitle => 'Reservas';

  @override
  String get altsHint => 'Por si la máquina está ocupada';

  @override
  String altsPickHint(int count) {
    return 'Elige hasta $count. Si la máquina está ocupada, cambias con un toque.';
  }

  @override
  String get placeDumbbells => 'Mancuernas';

  @override
  String get dumbbellsHint =>
      'El peso de una mancuerna. Aquí la progresión y los botones + y − solo caerán en estos.';

  @override
  String get dumbbellOther => 'Otro peso';

  @override
  String get tuneTitle => 'Volumen de hoy';

  @override
  String get tuneHint => 'Dime qué tal cada músculo y ajusto las series para la próxima vez.';

  @override
  String get tuneLess => 'Me faltó';

  @override
  String get tuneRight => 'Justo';

  @override
  String get tuneMore => 'Me pasé';

  @override
  String tuneNext(String sets, String name) {
    return 'Próxima vez: $sets de $name';
  }

  @override
  String get tuneSame => 'La próxima vez queda igual';

  @override
  String get tuneSetting => 'Ajustar series por músculo';

  @override
  String get tuneSettingHint => 'Al acabar una rutina, valoras cada músculo y se ajustan las series';

  @override
  String insightLoad(int pct) {
    return '$pct % más series que tu semana normal. Ojo con la recuperación.';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle: $days días sin tocar.';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return 'Empujas más de lo que tiras: $a series frente a $b en cuatro semanas.';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return 'Tiras más de lo que empujas: $a series frente a $b en cuatro semanas.';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name: un $pct % más fuerte que el mes pasado.';
  }

  @override
  String recapPull(String month) {
    return 'Sigue tirando para ver tu $month';
  }

  @override
  String get recapRelease => 'Suelta';

  @override
  String recapHi(String name) {
    return 'Hola, $name';
  }

  @override
  String recapReady(String month) {
    return '¿Vemos lo que hiciste en $month?';
  }

  @override
  String get recapGo => 'Vamos';

  @override
  String recapEmpty(String month) {
    return 'Aún no hay entrenos en $month. El primero lo abre todo.';
  }

  @override
  String get recapClose => 'Cerrar';

  @override
  String get recapShare => 'Compartir';

  @override
  String get recapWorkoutsKicker => 'Este mes entrenaste';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'entrenos', one: 'entreno');
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'En $n días distintos',
      one: 'En un solo día',
    );
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => 'Tiempo bajo la barra';

  @override
  String recapLongest(String time, String date) {
    return 'Tu sesión más larga: $time, el $date';
  }

  @override
  String get recapVolumeKicker => 'Moviste';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Como levantar $count coches',
      one: 'Como levantar un coche',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return 'Lo que más: $name, $volume';
  }

  @override
  String get recapMuscleKicker => 'Tu músculo del mes';

  @override
  String get recapRecordsKicker => 'Récords nuevos';

  @override
  String recapNoRecords(int n) {
    return 'Esta vez no hubo récords, pero sumaste $n series.';
  }

  @override
  String get recapHabitKicker => 'Tu momento';

  @override
  String recapHabitStart(String time) {
    return 'Sueles empezar a las $time';
  }

  @override
  String get recapShareKicker => 'Tu mes, listo para compartir';

  @override
  String get recapTickWorkouts => 'Entrenos';

  @override
  String get recapTickTime => 'Tiempo';

  @override
  String get recapTickVolume => 'Carga';

  @override
  String get recapTickRecords => 'Récords';

  @override
  String recapAvg(int n) {
    return '$n min de media por entreno';
  }

  @override
  String get recapLiftKicker => 'Tu ejercicio del mes';

  @override
  String get recapBest => 'Mejor';

  @override
  String get recapTimes => 'Días';

  @override
  String get recapDaysLabel => 'Días';

  @override
  String get recapAvgLabel => 'Media';

  @override
  String recapCalendarLine(int workouts, int days) {
    return '$workouts entrenos en $days días';
  }

  @override
  String get recapFavLabel => 'Tu día';

  @override
  String get recapWatermark => 'tu diario de gym, gratis';

  @override
  String get recapTickSteps => 'Pasos';

  @override
  String get recapTickFood => 'Comida';

  @override
  String get recapCardioKicker => 'Cardio';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n entrenos', one: 'un entreno');
    return '$minutes min en $_temp0';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n entrenos de cardio',
      one: 'Un entreno de cardio',
    );
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return 'Tu favorito: $name';
  }

  @override
  String get recapStepsKicker => 'Caminaste';

  @override
  String get recapStepsWord => 'pasos';

  @override
  String recapStepsAvg(String value) {
    return '$value al día de media';
  }

  @override
  String recapStepsBest(String value, String date) {
    return 'Tu mejor día: $value, el $date';
  }

  @override
  String get recapFoodKicker => 'En tu plato';

  @override
  String get recapLiftRest => 'Le siguen';

  @override
  String recapSameAs(String month) {
    return 'Igual que en $month';
  }

  @override
  String recapMoreThan(String value, String month) {
    return '$value más que en $month';
  }

  @override
  String recapLessThan(String value, String month) {
    return '$value menos que en $month';
  }

  @override
  String get recapTickMedals => 'Medallas';

  @override
  String get recapTickSleep => 'Sueño';

  @override
  String get recapMedalsKicker => 'Medallas que ganaste';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Y $n más', one: 'Y una más');
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => 'Dormiste';

  @override
  String get recapSleepAvg => 'por noche de media';

  @override
  String recapSleepBest(String value, String date) {
    return 'Tu mejor noche: $value, el $date';
  }

  @override
  String get recapCardSummary => 'Resumen';

  @override
  String get recapCardCalendar => 'Calendario';

  @override
  String get recapCardLift => 'Ejercicio';

  @override
  String get recapPeakKicker => 'Tu sesión más dura';

  @override
  String get recapTickPeak => 'Sesión';

  @override
  String get recapFreshKicker => 'Lo probaste por primera vez';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ejercicios nuevos',
      one: 'ejercicio nuevo',
    );
    return '$_temp0';
  }

  @override
  String get recapTickFresh => 'Nuevo';

  @override
  String get recapYearWorkoutsKicker => 'Este año entrenaste';

  @override
  String get recapYearMuscleKicker => 'Tu músculo del año';

  @override
  String get recapYearShareKicker => 'Tu año, listo para compartir';

  @override
  String get recapYearLiftKicker => 'Tu ejercicio del año';

  @override
  String get recapYearFreshKicker => 'Lo probaste por primera vez este año';

  @override
  String get recapYearFoodStarKicker => 'Tu comida del año';

  @override
  String recapBestMonth(String month, int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n entrenos', one: '1 entreno');
    return 'Tu mejor mes: $month, con $_temp0';
  }

  @override
  String recapStreak(int n) {
    return '$n días seguidos, tu racha más larga';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n entrenos', one: '1 entreno');
    return 'Hace un año: $_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return 'Este mes se quedó fuera: $muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return 'de proteína al día · objetivo $goal g';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'En tu plato $n días',
      one: 'En tu plato 1 día',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => 'Proteína · g/día';

  @override
  String get recapFoodGoalDays => 'Objetivo';

  @override
  String get recapFoodWaterLabel => 'Agua/día';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n días', one: '1 día');
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => 'Tu comida del mes';

  @override
  String get onbSpeedTitle => 'Que vaya fluido';

  @override
  String get onbSpeedWhy =>
      'Parece que tu móvil va justo. Si los apagas, todo irá más suave: pruébalos y mira cómo cambia.';

  @override
  String get onbSpeedMotion => 'Animaciones';

  @override
  String get onbSpeedBlurHint => 'Cristal esmerilado detrás de hojas y barras';

  @override
  String get onbSpeedMotionHint => 'Pantallas y hojas que entran deslizándose';

  @override
  String get onbSpeedLater => 'Lo cambias cuando quieras en Ajustes › General › Rendimiento.';

  @override
  String get notifSoundSetting => 'Sonidos de notificación';

  @override
  String get notifSoundRowHint => 'Cómo suena cada tipo de aviso';

  @override
  String get notifSoundHint =>
      'Elige un sonido para cada tipo de aviso. Del móvil abre los sonidos de tu teléfono, y en la mayoría puedes añadir ahí tu propia canción.';

  @override
  String get notifSoundTrain => 'Entrenos';

  @override
  String get notifSoundFood => 'Comida, suplementos y ayuno';

  @override
  String get notifSoundFoodOnly => 'Food';

  @override
  String get notifSoundOther => 'Fotos y medidas';

  @override
  String get notifSoundNormal => 'Normal';

  @override
  String get notifSoundPhone => 'Del móvil';

  @override
  String get notifSoundSilent => 'Sin sonido';

  @override
  String get notifSoundPhoneHint => 'Toca uno para oírlo. Se guarda al momento.';

  @override
  String get notifSoundMore => 'Otro archivo…';

  @override
  String get notifSoundChange => 'Cambiar';

  @override
  String get workoutNoteAdd => 'Nota fija: asiento, agarre, máquina…';

  @override
  String get autoProgressSetting => 'Progresión automática';

  @override
  String get autoProgressRowHint => 'Qué te propone para la próxima vez';

  @override
  String get autoProgressOff => 'Apagada';

  @override
  String get autoProgressWeight => 'Subir peso';

  @override
  String get autoProgressReps => 'Subir repeticiones';

  @override
  String get autoProgressHint =>
      'Al empezar un entreno, StrideLift rellena el siguiente paso de cada ejercicio. Con Subir repeticiones sumas una por serie hasta 12; luego sube el peso y vuelves a 8. Cada ejercicio se puede ajustar en su ficha.';

  @override
  String get noteFolders => 'Carpetas';

  @override
  String get noteFolderNew => 'Nueva carpeta';

  @override
  String get noteFolderEdit => 'Editar carpeta';

  @override
  String get noteFolderName => 'Nombre de la carpeta';

  @override
  String get noteFolderLabel => 'Carpeta';

  @override
  String get noteFolderNone => 'Sin carpeta';

  @override
  String get noteFolderDelete => '¿Borrar la carpeta?';

  @override
  String get noteFolderDeleteBody => 'Las notas no se borran: se quedan sin carpeta.';

  @override
  String get foodArchivedToast => 'Alimento archivado';

  @override
  String get planArchivedToast => 'Plan archivado';

  @override
  String get suppArchivedToast => 'Suplemento archivado';

  @override
  String get voiceSetting => 'Voz en el entreno';

  @override
  String get voiceSettingHint =>
      'Te dice la siguiente serie y cuenta el final del descanso, con la voz del móvil';

  @override
  String get voiceHello => 'Voz activada';

  @override
  String voiceRest(String time) {
    return 'Descanso de $time.';
  }

  @override
  String voiceNext(String name, String load) {
    return 'Siguiente: $name, $load.';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$reps repeticiones con $weight';
  }

  @override
  String voiceReps(int reps) {
    return '$reps repeticiones';
  }

  @override
  String get voiceGo => '¡Vamos!';

  @override
  String get deloadSetting => 'Semana de descarga';

  @override
  String get deloadOff => 'Nunca';

  @override
  String deloadEvery(int weeks) {
    return 'Cada $weeks semanas';
  }

  @override
  String get deloadHint =>
      'Cada pocas semanas, una más suave para recuperar: la mitad de series y un 10 % menos de peso. Esa semana no cuenta para la progresión.';

  @override
  String get deloadRowHint => 'Una semana suave cada pocas semanas';

  @override
  String get deloadNow => 'Semana de descarga';

  @override
  String get deloadNowHint => 'Hoy, la mitad de series y un 10 % menos de peso';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Dentro de $weeks semanas',
      one: 'La próxima semana',
      zero: 'Esta semana',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => 'Entrenar normal';

  @override
  String get voiceSheetTitle => 'Así funciona la voz';

  @override
  String get voicePointRest => 'Al marcar una serie te dice cuánto descansas y qué toca después.';

  @override
  String get voicePointCount => 'Cuenta 3, 2, 1 al final del descanso y te avisa para volver.';

  @override
  String get voicePointPhone => 'Usa la voz de tu móvil y suena por encima de la música.';

  @override
  String get voiceTry => 'Probar voz';

  @override
  String get voiceNoEngine => 'Tu móvil no tiene ningún motor de voz activo.';

  @override
  String get voiceNoLang => 'Falta la voz de tu idioma. Descárgala en los ajustes de voz del móvil.';

  @override
  String get voiceOpenSettings => 'Ajustes de voz';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segundos',
      one: '1 segundo',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnd => 'y';

  @override
  String get repRecordsTitle => 'Mejor peso por reps';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'cápsulas', one: 'cápsula');
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'pastillas', one: 'pastilla');
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'cazos', one: 'cazo');
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'gotas', one: 'gota');
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'raciones', one: 'ración');
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'UI';

  @override
  String get suppLeft => 'Quedan';

  @override
  String get suppLeftHint => 'Opcional';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Quedan para $n días',
      one: 'Queda para 1 día',
    );
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n días', one: '1 día');
    return '$_temp0';
  }

  @override
  String get suppRanOut => 'Se ha acabado';

  @override
  String get lightSession => 'Sesión ligera';

  @override
  String get lightSessionHint =>
      'Se guarda en tu historial y estadísticas, pero no cambia tus próximos objetivos.';

  @override
  String get lightSessionNote => 'No cuenta para la progresión';

  @override
  String get lightSessionOff => 'Quitar';

  @override
  String get eachSideRepsHint =>
      'Apunta las reps de la izquierda y la derecha por separado. La progresión sigue al lado más flojo.';

  @override
  String get repsLeftCol => 'REPS I';

  @override
  String get repsRightCol => 'REPS D';

  @override
  String get repsLeftTitle => 'REPS IZQUIERDA';

  @override
  String get repsRightTitle => 'REPS DERECHA';

  @override
  String sidesReps(int l, int r) {
    return 'I$l D$r';
  }

  @override
  String get progSchemeTitle => 'Progresión de peso';

  @override
  String get groupMoveUp => 'Subir el grupo';

  @override
  String get groupMoveDown => 'Bajar el grupo';

  @override
  String get mealAiRow => 'Pedir a una IA';

  @override
  String get mealAiRowHint => 'Copia la petición y pega la respuesta';

  @override
  String get mealAiTitle => 'Comidas con IA';

  @override
  String get mealAiSubtitle => 'Works with any chatbot. The app itself never contacts one.';

  @override
  String get mealAiStepAsk => 'Pedir';

  @override
  String get mealAiStepPaste => 'Pegar';

  @override
  String get mealAiWholeDay => 'Todo el día';

  @override
  String get mealAiTarget => 'Objetivo';

  @override
  String mealAiLeft(String kcal, int protein) {
    return 'Hoy te quedan $kcal y $protein g de proteína';
  }

  @override
  String get mealAiStyle => 'Tus gustos';

  @override
  String get mealAiTagProtein => 'Alto en proteína';

  @override
  String get mealAiTagVeggie => 'Vegetariano';

  @override
  String get mealAiTagVegan => 'Vegano';

  @override
  String get mealAiTagNoGluten => 'Sin gluten';

  @override
  String get mealAiTagNoLactose => 'Sin lactosa';

  @override
  String get mealAiTagQuick => 'Rápido';

  @override
  String get mealAiTagNoCook => 'Sin cocinar';

  @override
  String get mealAiTagCheap => 'Barato';

  @override
  String get mealAiNotesHint => 'Tengo en casa… no me gusta… alergias…';

  @override
  String get mealAiOptions => 'Opciones';

  @override
  String get mealAiCopy => 'Copiar petición';

  @override
  String get mealAiCopied => 'Petición copiada';

  @override
  String get mealAiCopiedHint => 'Pégala en tu IA y vuelve aquí con la respuesta';

  @override
  String get mealAiShowText => 'Ver la petición';

  @override
  String get mealAiHideText => 'Ocultar la petición';

  @override
  String get mealAiPasteHint => 'Pega aquí la respuesta de la IA';

  @override
  String get mealAiReview => 'Revisar respuesta';

  @override
  String get mealAiUnreadable => 'No he encontrado alimentos en ese texto';

  @override
  String get mealAiUnreadableHint =>
      'Pídele a la IA que envíe solo el JSON, en un bloque de código y con el formato de la petición.';

  @override
  String get mealAiCopyFix => 'Copiar esa frase';

  @override
  String mealAiOption(int n) {
    return 'Opción $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return 'Añadir a $meal';
  }

  @override
  String get mealAiAddDay => 'Añadir a hoy';

  @override
  String get mealAiAddPick => 'Añadir';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n alimentos añadidos',
      one: '1 alimento añadido',
    );
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => 'Guardar como receta';

  @override
  String get mealAiSavePlan => 'Guardar como plan';

  @override
  String get mealAiRecipeSaved => 'Receta guardada';

  @override
  String get mealAiPlanSaved => 'Plan guardado';

  @override
  String get mealAiFlagEstimated => 'Estimado por la IA';

  @override
  String get mealAiFlagAdjusted => 'Calorías corregidas según los macros';

  @override
  String get mealAiFlagDoubtful => 'No cuadra, revísalo';

  @override
  String get mealAiFlagNoValues => 'Sin valores nutricionales';

  @override
  String get mealAiFlagNoAmount => 'Sin cantidad';

  @override
  String get mealAiTruncated => 'La respuesta parece cortada. He guardado los alimentos completos.';

  @override
  String get mealAiAmount => 'Cantidad';

  @override
  String mealAiTargetLine(String kcal) {
    return 'Objetivo $kcal';
  }

  @override
  String get mealAiNothingChosen => 'Activa al menos un alimento';

  @override
  String get cholesterolLabel => 'Colesterol';

  @override
  String get mealAiFlagMatched => 'Igual que un alimento tuyo';

  @override
  String get mealAiNotSame => 'No es el mismo';

  @override
  String get homeOrderRow => 'Orden de las secciones';

  @override
  String get homeOrderHint => 'Mantén y arrastra para cambiar el orden de Inicio.';

  @override
  String get homeOrderFolders => 'Accesos';

  @override
  String get equipNew => 'Nuevo';

  @override
  String get equipNewTitle => 'Material nuevo';

  @override
  String get equipNewHint => 'p. ej. Cinturón de lastre';

  @override
  String get homeOrderWeekdays => 'Checks semanales';

  @override
  String get repsMaxTitle => 'Repeticiones hasta';

  @override
  String get repsRangeHint => 'Mantén pulsadas las repeticiones para poner un rango como 8-12.';

  @override
  String get repsRangeClear => 'Quitar rango';

  @override
  String get noteLinksLabel => 'ENLACES';

  @override
  String get noteLinkAdd => 'Añadir enlace';

  @override
  String get noteLinkEdit => 'Editar enlace';

  @override
  String get noteLinkNameHint => 'Nombre';

  @override
  String get noteLinkUrlHint => 'Dirección web';

  @override
  String get noteLinkInvalid => 'Esa dirección no parece válida';

  @override
  String get changeRest => 'Descanso entre ejercicios';

  @override
  String get changeRestHint => 'Tras la última serie, antes del siguiente ejercicio';

  @override
  String get notifSuppTake => 'Tomado';

  @override
  String get sideRest => 'Descanso entre lados';

  @override
  String get sideRestHint => 'Ejercicios por lados: el primer ✓ cierra un lado';

  @override
  String get gfxCompat => 'Gráficos compatibles';

  @override
  String get gfxCompatHint =>
      'Para móviles donde las letras se ven rotas. El desenfoque se queda, algún efecto se simplifica';

  @override
  String get gfxRestartTitle => '¿Reiniciar StrideLift?';

  @override
  String get gfxRestartBody =>
      'Se cierra y se vuelve a abrir para cambiar cómo dibuja la pantalla. No se pierde nada de lo guardado.';

  @override
  String get gfxRestart => 'Reiniciar';

  @override
  String get webSynced => 'Actualizado con cambios de otro dispositivo';

  @override
  String get webSyncedPhone => 'Ya tienes los cambios de tu móvil';

  @override
  String get webWelcomeBlurb => 'Todo se queda en tu propio servidor. Sin cuenta, sin nube, sin pagar nada.';

  @override
  String get webOwnServer => 'Tu servidor, tus reglas';

  @override
  String get webOwnServerWhy => 'Sin cuentas ni nubes de terceros. Tus datos viven donde tú lo montas.';

  @override
  String get webServerSaved => 'Guardado en tu servidor';

  @override
  String get webServerOffline => 'Sin conexión con tu servidor';

  @override
  String get webServerLocal => 'Guardado en este navegador';

  @override
  String get webServerTitle => 'Tu servidor';

  @override
  String webPhoneLast(String date) {
    return 'Última copia del móvil: $date';
  }

  @override
  String get webPhoneNone => 'Aún no ha llegado ninguna copia del móvil';

  @override
  String get webPhoneScan => 'Traer del móvil';

  @override
  String get webPhoneExport => 'Mandar al móvil';

  @override
  String get webPhoneExportDone => 'Lista en la carpeta compartida. Tu móvil la trae al sincronizar';

  @override
  String get webPhoneImported => 'Ya tienes los cambios de tu móvil';

  @override
  String get webPhoneNothing => 'No hay nada nuevo del móvil';

  @override
  String get webPhoneHow =>
      'Activa en el móvil la copia automática en una carpeta que sincronices con Syncthing. El servidor y el móvil se traen solos los cambios del otro, y al juntar nunca se borra nada.';

  @override
  String get webPhoneGuide => 'Cómo montarlo';

  @override
  String get webSignOut => 'Cerrar sesión';

  @override
  String get wearSyncTitle => 'Móvil';

  @override
  String get wearSyncNever => 'Aún sin sincronizar';

  @override
  String wearSyncLast(String when) {
    return 'Sincronizado el $when';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n entrenos esperando para ir al móvil',
      one: '1 entreno esperando para ir al móvil',
    );
    return '$_temp0';
  }

  @override
  String get wearSyncNow => 'Sincronizar ahora';

  @override
  String get wearSyncHow => 'En el móvil, activa Ajustes › Reloj Wear OS y abre StrideLift en los dos.';

  @override
  String get routinesOrder => 'Ordenar rutinas';

  @override
  String get routinesOrderHint => 'Arrastra para cambiar el orden en que salen.';

  @override
  String get webPhoneOff => 'La sincronización con el móvil está apagada en este servidor';

  @override
  String get toolGroupBody => 'Cuerpo';

  @override
  String get toolNameProtein => 'Proteína';

  @override
  String get toolTitleProtein => 'Proteína diaria';

  @override
  String get toolDescProtein => 'Cuánta proteína al día';

  @override
  String get toolHintProtein => 'Gramos al día, repartidos en tus comidas';

  @override
  String get proteinGoalLabel => 'Objetivo';

  @override
  String get proteinExplain =>
      'Sale del rango en el que coinciden casi todos los estudios para gente que entrena: más cuando bajas de peso, para no perder músculo. Pasarte no es malo, solo aporta poco.';

  @override
  String protToolWhy(String g) {
    return '$g g for each kg of body weight, the same rule as My plan. More when you lose weight or train for muscle. Extra body fat counts only in part.';
  }

  @override
  String get bmiGrowing =>
      'The usual BMI groups are for adults from 18. Under 18, BMI is read by age and with a parent. A nurse or doctor can help you with it.';

  @override
  String get toolNameWater => 'Agua';

  @override
  String get toolTitleWater => 'Agua diaria';

  @override
  String get toolDescWater => 'Cuánta agua beber al día';

  @override
  String get toolHintWater => 'Litros al día, contando la comida';

  @override
  String get waterTrainingLabel => 'Entreno al día';

  @override
  String get waterExplain =>
      'Unos 35 ml por kilo de peso, más un extra por cada minuto que entrenas. Bebe más los días de calor.';

  @override
  String get autoBackupSync => 'Sincronizar ahora';

  @override
  String get autoBackupMerged => 'Ya tienes los cambios de tus otros dispositivos';

  @override
  String get autoBackupShareHint =>
      'Comparte esta carpeta con Syncthing y cada dispositivo trae lo que dejan los otros.';

  @override
  String get autoBackupKeepSync => 'Mantener sincronizados';

  @override
  String get autoBackupKeepSyncHint => 'Guarda tras cada cambio y mira la carpeta cada pocos minutos';

  @override
  String get webPhoneFolder => 'Carpeta compartida';

  @override
  String get webPhoneFolderHow =>
      'Se elige al instalar el servidor. Para cambiarla, pon GYMMANE_SYNC en el archivo .env del servidor y reinícialo.';

  @override
  String get webPhoneOffHow =>
      'Para encenderla, quita GYMMANE_SYNC=off del archivo .env del servidor y reinícialo.';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n móviles sincronizados',
      one: '1 móvil sincronizado',
      zero: 'Ningún móvil ha sincronizado aún',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return 'No se pudo leer la carpeta: $error';
  }

  @override
  String get duplicateExercise => 'Duplicar';

  @override
  String exerciseCopyName(String name) {
    return '$name (copia)';
  }

  @override
  String get foodAiRow => 'Rellenar con una IA';

  @override
  String get foodAiRowHint => 'Desde una etiqueta, una captura o un enlace';

  @override
  String get foodAiTitle => 'Alimento con IA';

  @override
  String get foodAiHow =>
      'Copia la petición y pégala en cualquier chatbot junto con una foto de la etiqueta, una captura del producto o un enlace. Luego pega aquí su respuesta.';

  @override
  String get foodAiCheck =>
      'El formulario se rellena solo. Revisa los valores con la etiqueta antes de guardar.';

  @override
  String get foodAiFill => 'Rellenar el alimento';

  @override
  String get foodAiFilled => 'Alimento rellenado';

  @override
  String get foodAiFilledHint => 'Revisa los valores antes de guardar';

  @override
  String get fastAdd => 'Añadir un ayuno pasado';

  @override
  String get fastAddTitle => 'Añadir ayuno';

  @override
  String get fastEditTitle => 'Editar ayuno';

  @override
  String get fastStartRow => 'Inicio';

  @override
  String get fastEndRow => 'Fin';

  @override
  String get fastEndedAt => '¿Cuándo lo terminaste?';

  @override
  String fastLasted(String time) {
    return 'Duró $time';
  }

  @override
  String get fastErrFuture => 'El fin no puede ser más tarde que ahora';

  @override
  String get fastErrOrder => 'El fin tiene que ir después del inicio';

  @override
  String get fastErrShort => 'Un ayuno dura al menos 10 minutos';

  @override
  String get fastErrOverlap => 'Se solapa con otro ayuno';

  @override
  String get fastSaved => 'Ayuno guardado';

  @override
  String get fastAdjust => 'Ajustar';

  @override
  String get keepCounting => 'Seguir contando';

  @override
  String get keepCountingHint => 'Suena al llegar a tu tiempo y sigue hasta que lo pares';

  @override
  String get holdOvertime => 'Tiempo extra';

  @override
  String get pairSetting => 'Par de mancuernas';

  @override
  String get pairSettingHint => 'Apunta el peso de una. El volumen cuenta las dos.';

  @override
  String get helpCommon => 'Preguntas frecuentes';

  @override
  String get helpQuestions => 'Preguntas';

  @override
  String get helpNoResults => 'No hay nada con ese nombre. Prueba con otra palabra';

  @override
  String get helpLbQ => '¿Puedo usar lb solo en un ejercicio?';

  @override
  String helpLbA(String option) {
    return 'Sí. En el entreno, abre el menú ⋯ del ejercicio y elige «$option».';
  }

  @override
  String get helpSupersetQ => '¿Cómo hago una superserie?';

  @override
  String get helpSupersetA =>
      'En el editor de la rutina, toca el eslabón entre dos ejercicios para encadenarlos.';

  @override
  String get helpRangeQ => '¿Cómo pongo un rango de repeticiones, como 8-12?';

  @override
  String get helpRangeA => 'En el editor de la rutina, mantén pulsadas las repeticiones.';

  @override
  String get helpRestQ => '¿Puede cada ejercicio tener su propio descanso?';

  @override
  String helpRestA(String settings, String rest, String section) {
    return 'Sí: abre el ejercicio › $settings › $rest. El descanso general está en Ajustes › $section.';
  }

  @override
  String get helpSidesQ => '¿Cómo apunto izquierda y derecha por separado?';

  @override
  String helpSidesA(String settings, String sides) {
    return 'Abre el ejercicio › $settings › $sides.';
  }

  @override
  String get helpPairQ => 'Mancuernas: ¿apunto el peso de una o de las dos?';

  @override
  String helpPairA(String pair) {
    return 'El de una. Activa «$pair» en los ajustes del ejercicio y el volumen cuenta las dos.';
  }

  @override
  String get helpKeepQ => '¿Puede una serie por tiempo seguir después de llegar?';

  @override
  String helpKeepA(String keep) {
    return 'Sí: activa «$keep» en los ajustes del ejercicio. Suena al llegar a tu tiempo y sigue hasta que lo pares.';
  }

  @override
  String get helpDayOffQ => '¿Cómo marco un día de descanso, enfermo o de viaje?';

  @override
  String get helpDayOffA => 'En Inicio, mantén pulsado el día en tu semana. La racha y el aviso lo respetan.';

  @override
  String get helpImportQ => '¿Puedo traer mis entrenos de Hevy, Strong u otra app?';

  @override
  String helpImportA(String section, String row) {
    return 'Sí: Ajustes › $section › $row. También lee FitNotes, Fitbod, JEFIT, StrongLifts, Liftosaur y Lyfta.';
  }

  @override
  String get helpPhoneQ => '¿Cómo paso mis datos a otro móvil?';

  @override
  String helpPhoneA(String section, String import) {
    return 'Exporta una copia en Ajustes › $section y ábrela en el móvil nuevo con «$import».';
  }

  @override
  String get helpSlowQ => 'La app va lenta en mi móvil';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return 'Ajustes › $section › $perf › $lite. Quita el desenfoque, que es lo que más pesa.';
  }

  @override
  String get helpStreakQ => '¿Por qué se ha roto mi racha?';

  @override
  String helpStreakA(String section, String row) {
    return 'Con un plan semanal, un día planeado sin entreno la rompe. Marca el día como libre con una pulsación larga en Inicio, o activa Ajustes › $section › $row para que solo cuente tu objetivo semanal.';
  }

  @override
  String get helpPlatesQ => '¿Cuántos discos pongo en la barra?';

  @override
  String helpPlatesA(String tool, String places) {
    return 'Usa «$tool» en Herramientas. Los discos y la barra de tu gimnasio se configuran en «$places».';
  }

  @override
  String get helpRaceQ => '¿Cómo me comparo con mi último entreno?';

  @override
  String helpRaceA(String race) {
    return 'En el entreno, toca la píldora de arriba: «$race».';
  }

  @override
  String get helpFastQ => 'Se me olvidó terminar el ayuno';

  @override
  String helpFastA(String adjust) {
    return 'Termínalo y toca «$adjust» en el aviso, o toca el ayuno en la hoja de ayuno para cambiar las horas.';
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
  String get helpGo => 'Llévame';

  @override
  String get helpHomeOrderQ => '¿Puedo cambiar el orden de Inicio?';

  @override
  String helpHomeOrderA(String section, String row) {
    return 'Sí: Ajustes › $section › «$row». Mantén y arrastra las secciones, o apaga las que no uses.';
  }

  @override
  String get helpCustomQ => '¿Puedo crear mi propio ejercicio?';

  @override
  String helpCustomA(String button) {
    return 'Sí: en Ejercicios, toca «$button». Le pones nombre, músculos y material, y funciona como cualquier otro.';
  }

  @override
  String get helpWarmupQ => '¿La app me puede poner series de calentamiento?';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return 'Sí: abre el ejercicio › $settings › «$warm». Para calcularlas a mano, usa «$tool» en Herramientas.';
  }

  @override
  String get helpPassQ => '¿Puedo llevar el carnet del gimnasio en la app?';

  @override
  String helpPassA(String row, String section) {
    return 'Sí: «$row» en Ajustes › $section. Enseña el código de barras o el QR para pasarlo en la entrada.';
  }

  @override
  String get helpStepsQ => '¿Por qué no me salen los pasos?';

  @override
  String helpStepsA(String row, String section) {
    return 'Los pasos se leen de Health Connect, que viene con Android 14 o superior. En móviles más antiguos no está. Si lo tienes, activa «$row» en Ajustes › $section.';
  }

  @override
  String get helpNfcQ => '¿Puedo empezar el entreno acercando el móvil?';

  @override
  String helpNfcA(String row, String section) {
    return 'Sí, con una pegatina NFC: «$row» en Ajustes › $section. Pégala en el gimnasio y al acercar el móvil se abre el entreno de hoy.';
  }

  @override
  String get helpCleanQ => '¿Cómo dejo la pantalla de Nutrición más limpia?';

  @override
  String helpCleanA(String button) {
    return 'En Nutrición, toca el botón de los controles de arriba («$button») y apaga lo que no sigas.';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return 'También trabajan $muscles';
  }

  @override
  String get wearSyncAllow => 'Permitir Bluetooth';

  @override
  String get wearSyncSearching => 'Buscando el móvil…';

  @override
  String get wearSyncNotFound => 'No se encontró el móvil';

  @override
  String get wearSyncBluetoothOff => 'El Bluetooth está apagado';

  @override
  String get watchRow => 'Reloj Wear OS';

  @override
  String get watchTitle => 'Reloj Wear OS';

  @override
  String get watchSubtitle => 'Tus rutinas en la muñeca y tus entrenos de vuelta en el móvil';

  @override
  String get watchPoint1 => 'Instala StrideLift en el reloj';

  @override
  String get watchPoint1Body => 'Es la misma app del móvil. Toca para ver la guía de instalación.';

  @override
  String get watchPoint2 => 'Abre StrideLift en los dos';

  @override
  String get watchPoint2Body =>
      'Se sincronizan solos por el Bluetooth que ya une el móvil y el reloj. Sin Internet.';

  @override
  String get watchPoint3 => 'Entrena con el reloj';

  @override
  String get watchPoint3Body =>
      'Lo que hagas en el reloj llega al móvil la próxima vez que estén abiertos los dos.';

  @override
  String get watchUse => 'Sincronizar con el reloj';

  @override
  String get watchUseHint => 'Solo si tienes reloj. Pide permiso para usar el Bluetooth';

  @override
  String get watchTurnOnBluetooth => 'Activar Bluetooth';

  @override
  String get watchSyncNow => 'Sincronizar ahora';

  @override
  String get watchSearching => 'Buscando el reloj…';

  @override
  String get watchSearchingHint => 'Abre StrideLift en el reloj si aún no lo está.';

  @override
  String get watchBluetoothOff => 'El Bluetooth está apagado.';

  @override
  String get watchNotFound => 'No se encontró el reloj. Abre StrideLift en él y vuelve a probar.';

  @override
  String get watchNever => 'Aún no se ha sincronizado.';

  @override
  String watchLast(String when) {
    return 'Sincronizado el $when.';
  }

  @override
  String watchLastWith(String name, String when) {
    return 'Sincronizado con $name el $when.';
  }

  @override
  String get watchTip => 'Beta: aún no se ha probado en todos los relojes. Si falla, cuéntalo en GitHub.';

  @override
  String get mineralsTracker => 'Hierro y potasio';

  @override
  String get ironLabel => 'Hierro';

  @override
  String get potassiumLabel => 'Potasio';

  @override
  String mineralsCoverage(int known, int total) {
    return '$known de $total alimentos de hoy traen hierro y potasio';
  }

  @override
  String get mineralsHint =>
      'Pocos alimentos de la lista traen hierro y potasio, así que el total solo cuenta los que sí. Añádelos en tus alimentos o con la IA.';

  @override
  String get qsRow => 'Accesos en el panel';

  @override
  String get qsRowHint => 'El entreno de hoy o tu pase del gimnasio, desde el panel de arriba';

  @override
  String get qsTitle => 'Accesos en el panel';

  @override
  String get qsSubtitle => 'Baja el panel de ajustes rápidos y entra de un toque, sin buscar la app';

  @override
  String get qsToday => 'Entreno de hoy';

  @override
  String get qsTodayHint => 'Como la pegatina NFC: abre lo que toca hoy';

  @override
  String get qsPass => 'Pase del gimnasio';

  @override
  String qsPassHint(String name) {
    return 'Abre $name para pasarla por el lector';
  }

  @override
  String get qsPassNone => 'Primero añade tu pase del gimnasio';

  @override
  String get qsRest => 'Descanso';

  @override
  String get qsAdd => 'Añadir';

  @override
  String get qsAdded => 'Añadido';

  @override
  String get qsManual =>
      'Baja el panel de ajustes rápidos, toca el lápiz y arrastra el acceso de StrideLift a los tuyos.';

  @override
  String get qsPassUse => 'Abrir desde el panel';

  @override
  String get qsPassUseHint => 'El acceso del panel de ajustes rápidos abre este pase';

  @override
  String get measureAbdomen => 'Abdomen';

  @override
  String get bfNeckBelow => 'Cuello (bajo la nuez)';

  @override
  String get bfAbdomen => 'Abdomen (a la altura del ombligo)';

  @override
  String get bfWaistNarrow => 'Cintura (parte más estrecha)';

  @override
  String get bfHipWide => 'Cadera (parte más ancha)';

  @override
  String get measureBp => 'Tensión arterial';

  @override
  String get measureLeft => 'Izquierda';

  @override
  String get measureRight => 'Derecha';

  @override
  String get measureLeftShort => 'Izq.';

  @override
  String get measureRightShort => 'Der.';

  @override
  String get measureOneValue => 'Un valor';

  @override
  String get measureNoteHint => 'Nota (opcional)';

  @override
  String get bpHigh => 'Alta';

  @override
  String get bpLow => 'Baja';

  @override
  String get bpPulse => 'Pulso';

  @override
  String get bpPulseAdd => '+ Pulso';

  @override
  String get autoHold => 'Encadenar series por tiempo';

  @override
  String get autoHoldHint => 'Tras el descanso, la siguiente serie por tiempo empieza sola';

  @override
  String get recoveryTitle => 'Recuperación';

  @override
  String get recoverySettingHint => 'Sauna, frío y respiración, aparte de tu entreno';

  @override
  String get recoveryKindSauna => 'Sauna';

  @override
  String get recoveryKindCold => 'Frío';

  @override
  String get recoveryKindContrast => 'Contraste';

  @override
  String get recoveryKindBreath => 'Respiración';

  @override
  String get recoveryDescSauna => 'Tiempo, calor y rondas';

  @override
  String get recoveryDescCold => 'Baño de hielo o ducha fría';

  @override
  String get recoveryDescContrast => 'Calor y frío, ronda tras ronda';

  @override
  String get recoveryDescBreath => 'Guiada, para bajar el ritmo';

  @override
  String get recoveryThisWeek => 'Esta semana';

  @override
  String get recoveryHeat => 'Calor';

  @override
  String get recoveryCold => 'Frío';

  @override
  String get recoveryLog => 'Registrar';

  @override
  String get recoveryRecent => 'Últimas';

  @override
  String get recoveryEmpty =>
      'Aún nada. Apunta una sauna, un baño frío o unos minutos de respiración: queda aparte de tus entrenos.';

  @override
  String get recoveryMinutes => 'Minutos';

  @override
  String get recoveryTemp => 'Temperatura';

  @override
  String get recoveryRounds => 'Rondas';

  @override
  String get recoveryAdd => 'Añadir';

  @override
  String get recoveryNoteHint => '¿Qué tal? (opcional)';

  @override
  String get recoveryTimer => 'Cronometrar';

  @override
  String get recoveryTimerStop => 'Parar';

  @override
  String get recoveryDeleteTitle => '¿Borrar este registro?';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n rondas', one: '1 ronda');
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return '$min min esta semana';
  }

  @override
  String get breathIn => 'Inspira';

  @override
  String get breathHold => 'Aguanta';

  @override
  String get breathOut => 'Suelta';

  @override
  String get breathRest => 'Pausa';

  @override
  String get breathBox => 'Caja';

  @override
  String get breathRelax => 'Relajante';

  @override
  String get breathEven => 'Coherente';

  @override
  String get breathStart => 'Empezar';

  @override
  String get breathAgain => 'Otra vez';

  @override
  String get breathDone => 'Hecho';

  @override
  String get mealAiNoData => 'La IA contestó con texto, sin datos';

  @override
  String get mealAiNoDataHint =>
      'Vuelve a pegar la petición entera. Algunas IA se niegan si no ven la foto o la comida no está clara: descríbela en una frase.';

  @override
  String get mealAiCutOff => 'La respuesta llegó cortada';

  @override
  String get mealAiCutOffHint => 'Pídele que envíe el resto o que conteste con menos alimentos.';

  @override
  String get recoveryGoal => 'Meta';

  @override
  String get recoveryRest => 'Descanso';

  @override
  String get recoveryStart => 'Empezar temporizador';

  @override
  String get recoveryJustLog => 'Apuntar sin temporizador';

  @override
  String get recoveryWhen => 'Cuándo';

  @override
  String get recoveryWhenHelp => '¿Cuándo fue la sesión?';

  @override
  String get recoveryErrFuture => 'Esa hora aún no ha llegado';

  @override
  String recoveryRoundOf(int n, int total) {
    return 'Ronda $n de $total';
  }

  @override
  String get recoveryPause => 'Pausa';

  @override
  String get recoveryResume => 'Seguir';

  @override
  String get recoveryNext => 'Siguiente';

  @override
  String get recoveryFinish => 'Terminar';

  @override
  String get recoveryOvertime => 'De más';

  @override
  String get recoveryFeel => '¿Qué tal te sentó?';

  @override
  String get recoveryFeelLow => 'Peor';

  @override
  String get recoveryFeelHigh => 'Mejor';

  @override
  String get recoveryGoalHeat => 'Meta de calor (minutos a la semana)';

  @override
  String get recoveryGoalCold => 'Meta de frío (minutos a la semana)';

  @override
  String recoveryOfGoal(int min) {
    return 'de $min min esta semana';
  }

  @override
  String recoveryBestCold(String time) {
    return 'Frío más largo: $time';
  }

  @override
  String recoveryBestHold(String time) {
    return 'Retención más larga: $time';
  }

  @override
  String get recoveryMobility => 'Movilidad y estiramientos';

  @override
  String get recoveryMobilityHint => 'Abre los estiramientos del catálogo';

  @override
  String get recoveryTipTitle => 'Antes de empezar';

  @override
  String get recoveryTipBody =>
      'Bebe agua, sal si te mareas y nunca hagas frío intenso a solas. Si tienes algún problema de corazón o de tensión, pregunta antes a tu médico.';

  @override
  String get recoveryMinor => 'Under 18? Talk with a parent and your doctor first, and never do this alone.';

  @override
  String get recoveryTipOk => 'Entendido';

  @override
  String get breathRetention => 'Retención';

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
    return '$breaths respiraciones hondas, luego suelta el aire y aguanta lo que te resulte cómodo. $rounds rondas.';
  }

  @override
  String get breathRetentionSafe => 'Sentado o tumbado, nunca en el agua ni conduciendo.';

  @override
  String get breathFast => 'Respira hondo';

  @override
  String get breathHoldOut => 'Suelta el aire y aguanta';

  @override
  String get breathRelease => 'Respirar';

  @override
  String get breathRecover => 'Inspira y aguanta';

  @override
  String get bodyLoadSetting => 'Contar tu peso corporal';

  @override
  String get bodyLoadSettingHint =>
      'El volumen usa tu peso de ese día más el lastre (menos la ayuda en los asistidos). Los récords siguen con el lastre.';

  @override
  String get lengthUnitsLabel => 'Medidas del cuerpo';

  @override
  String get workoutFullView => 'Ver completo';

  @override
  String routineRepeatTag(int n, int total) {
    return 'Bloque $n de $total';
  }

  @override
  String get routineAddAgain => 'Añadir otra vez';

  @override
  String get routineAddAgainHint => 'Para hacerlo otra vez más tarde en este entreno, con sus propias series';

  @override
  String get routineAddedAgain => 'Añadido otra vez al final';

  @override
  String get routineAddedAgainHint => 'Arrástralo a donde lo hagas';

  @override
  String get restGlowSetting => 'Luz al acabar el descanso';

  @override
  String get restGlowHint =>
      'Los bordes de la pantalla se iluminan al acabar el descanso, para verlo aunque no oigas el pitido';

  @override
  String bodyweightRatio(String x) {
    return 'Tu 1RM estimado es $x veces tu peso';
  }

  @override
  String get healthAddReading => 'Añadir una lectura';

  @override
  String get healthFromYours => 'De Health Connect y tus lecturas · últimos 30 días';

  @override
  String get reportKindSummary => 'Resumen';

  @override
  String get reportKindSummaryHint => 'El periodo de un vistazo: totales, récords y medias';

  @override
  String get reportKindTraining => 'Entrenamiento';

  @override
  String get reportKindTrainingHint => 'Para tu entrenador: cada entreno con sus series, RPE y notas';

  @override
  String get reportKindNutrition => 'Nutrición';

  @override
  String get reportKindNutritionHint => 'Para tu nutricionista: objetivos, totales por día y cada comida';

  @override
  String get reportKindFull => 'Todo';

  @override
  String get reportKindFullHint => 'Entreno, nutrición, cuerpo y salud, día a día';

  @override
  String get reportKindFullNoFoodHint => 'Entreno, cuerpo y salud, día a día';

  @override
  String get reportKickerTraining => 'INFORME DE ENTRENAMIENTO DETALLADO';

  @override
  String get reportKickerNutrition => 'INFORME DE NUTRICIÓN';

  @override
  String get reportKickerFull => 'INFORME COMPLETO';

  @override
  String get reportWorkoutLog => 'Registro de entrenos';

  @override
  String get reportFoodLog => 'Registro de comidas';

  @override
  String get reportDayByDay => 'Día a día';

  @override
  String get reportGoalsLabel => 'Objetivo diario';

  @override
  String get reportGoalsRest => 'Objetivo en días de descanso';

  @override
  String get reportKcalOnTarget => 'Días a menos del 10 % del objetivo de calorías';

  @override
  String get reportProteinMet => 'Días que llegan a la proteína';

  @override
  String get reportDailyTotals => 'Totales por día';

  @override
  String get reportDateCol => 'FECHA';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n lecturas', one: '1 lectura');
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => 'Salud · media diaria';

  @override
  String get reportBodyHealth => 'Cuerpo y salud';

  @override
  String get reportCopyMarkdown => 'Copiar en Markdown';

  @override
  String reportDetailCap(int n) {
    return 'Los informes detallados abarcan hasta $n días, hasta el último día que elegiste.';
  }

  @override
  String get nutritionCopyDay => 'Copiar el día';

  @override
  String get nutritionCopyFood => 'Solo la comida';

  @override
  String get nutritionCopyFoodHint => 'Comidas, alimentos, calorías y macros';

  @override
  String get nutritionCopyAll => 'Todo el día';

  @override
  String get nutritionCopyAllHint => 'También el entreno, el peso y tus datos de salud';

  @override
  String get routineGroupHint =>
      'Un grupo es una carpeta para ordenar tus rutinas. Los ejercicios siguen en la rutina.';

  @override
  String get ramadanSuhoor => 'Suhoor';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanMode => 'Modo Ramadán';

  @override
  String get ramadanModeHint =>
      'Ayuno del suhoor al iftar cada día, con tus ayunos y los días por recuperar. El desayuno y la cena pasan a llamarse Suhoor e Iftar.';

  @override
  String get ramadanTimesHint => 'Pon las horas de tu ciudad y ajústalas cada pocos días.';

  @override
  String ramadanDay(int n) {
    return 'Ramadán · día $n';
  }

  @override
  String get ramadanUntilIftar => 'Hasta el iftar';

  @override
  String get ramadanEatWindow => 'Puedes comer';

  @override
  String ramadanIftarAt(String time) {
    return 'Iftar a las $time';
  }

  @override
  String ramadanSuhoorUntil(String time) {
    return 'Suhoor hasta las $time';
  }

  @override
  String get ramadanSkippedToday => 'Hoy no ayunas';

  @override
  String get ramadanSkippedHint => 'Cuenta como día por recuperar';

  @override
  String ramadanFasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n ayunos', one: '1 ayuno');
    return '$_temp0';
  }

  @override
  String ramadanOwed(int n) {
    return '$n por recuperar';
  }

  @override
  String get ramadanSkip => 'Hoy no ayuno';

  @override
  String get ramadanSkipUndo => 'Hoy sí ayuno';

  @override
  String get ramadanRestart => 'Empezar un Ramadán nuevo';

  @override
  String get ramadanRestartBody => 'Tus ayunos y los días por recuperar vuelven a cero.';

  @override
  String get trendFullView => 'Ver en grande';

  @override
  String get trendTop => 'Peso máximo';

  @override
  String get trendTopAssisted => 'Menos asistencia';

  @override
  String get trendReps => 'Más reps';

  @override
  String get trendVolume => 'Volumen';

  @override
  String get trendTotalReps => 'Reps totales';

  @override
  String get trendSlope => 'Tendencia';

  @override
  String get trendFlat => 'Estable';

  @override
  String trendUpMonth(String v) {
    return 'Sube unos $v al mes';
  }

  @override
  String trendDownMonth(String v) {
    return 'Baja unos $v al mes';
  }

  @override
  String trendUpWeek(String v) {
    return 'Sube unos $v a la semana';
  }

  @override
  String trendDownWeek(String v) {
    return 'Baja unos $v a la semana';
  }

  @override
  String get trendFlatLine => 'Estable en este periodo';

  @override
  String trendPerMonth(String v) {
    return '$v/mes';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/sem';
  }

  @override
  String get trendLineHint =>
      'La línea discontinua es tu tendencia. Desliza el dedo por la gráfica para ver cada día.';

  @override
  String get trendNeedMore => 'Apúntalo un par de veces más en este periodo para ver la tendencia.';

  @override
  String get muscleGoalsHint =>
      'Cuántas series efectivas quieres de cada músculo. Elige un nivel para todos y ajusta el músculo que quieras.';

  @override
  String get muscleGoalsAll => 'Todos los músculos';

  @override
  String get muscleLevelKeep => 'Mantener';

  @override
  String get muscleLevelLight => 'Suave';

  @override
  String get muscleLevelStandard => 'Normal';

  @override
  String get muscleLevelHigh => 'Alto';

  @override
  String get muscleLevelMax => 'Muy alto';

  @override
  String get muscleGoalsWeek => 'Por semana';

  @override
  String get muscleGoalsMonth => 'Por mes';

  @override
  String get muscleGoalOff => 'No lo entreno';

  @override
  String get muscleGoalReset => 'Como todos';

  @override
  String get muscleGoalsEdit => 'Metas';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$done de $goal';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$n de $total músculos en su meta';
  }

  @override
  String get addMusclesWidget => 'Añadir widget de series por músculo';

  @override
  String get widgetHintMuscles => 'Tus series de la semana por músculo, en lista';

  @override
  String get bodyShareSetting => 'Parte del peso corporal';

  @override
  String get bodyShareHint =>
      'Cuánto de tu peso mueves. Las flexiones, un 65 %; dominadas y sentadillas, el 100 %.';

  @override
  String bodyShareCustom(int percent) {
    return 'Propio · toca para volver al $percent %';
  }

  @override
  String get recoveryAdjust => 'Ajustar';

  @override
  String get recoverySpeedTitle => 'Tu recuperación';

  @override
  String get recoverySpeedHint => 'Si el mapa da un músculo por listo y aún tienes agujetas, elige Lenta.';

  @override
  String get recoverySpeedLabel => 'Lo rápido que te recuperas';

  @override
  String get recoverySpeedFast => 'Rápida';

  @override
  String get recoverySpeedNormal => 'Normal';

  @override
  String get recoverySpeedSlow => 'Lenta';

  @override
  String get recoveryHowItWorks =>
      'Cuenta cada serie con sus repeticiones, lo pesada que fue para ti (comparada con tu mejor marca en ese ejercicio) y el esfuerzo que anotas: una serie al fallo cansa más que una con 3 en reserva, y una sesión larga tarda más en pasarse.';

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
  String get trendChange => 'Cambio en el periodo';

  @override
  String get trendCount => 'Registros';

  @override
  String get trendLow => 'Mínimo';

  @override
  String get dayTapHint => 'Toca un ejercicio o el tiempo para corregirlo.';

  @override
  String get forgotEndTitle => '¿Se te olvidó terminar?';

  @override
  String forgotEndBody(String time) {
    return 'Tu última serie fue a las $time. Si paraste ahí, acaba el entreno a esa hora para que la duración sea real.';
  }

  @override
  String forgotEndAction(String time) {
    return 'Acabar a las $time';
  }

  @override
  String get suppProgressTitle => 'Racha de suplementos';

  @override
  String get suppProgressAll => 'Todos los suplementos';

  @override
  String get suppStreakNow => 'Racha';

  @override
  String get suppStreakBest => 'Mejor racha';

  @override
  String get suppThisMonth => 'Este mes';

  @override
  String suppDaysN(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n días', one: '1 día');
    return '$_temp0';
  }

  @override
  String get suppLegendAll => 'Todo tomado';

  @override
  String get suppLegendSome => 'A medias';

  @override
  String get suppLegendNone => 'Sin tomar';

  @override
  String get suppEachOne => 'Cada uno, últimos 30 días';

  @override
  String get suppSince => 'Lo tomas desde';

  @override
  String get suppTotalTakes => 'Veces tomado';

  @override
  String get suppLast30 => 'Últimos 30 días';

  @override
  String get suppNotDueYet => 'Aún no tocaba';

  @override
  String get scanRow => 'Escanear un código de barras';

  @override
  String get scanRowHint => 'Con GymMane Scanner';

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
  String get scannerKicker => 'App de la comunidad · no es parte de StrideLift';

  @override
  String get scannerBody => 'Escaneas el código y te manda el alimento listo para revisar.';

  @override
  String get scannerBody2 => 'Busca los productos en Internet, por eso va en su propia app.';

  @override
  String get scannerGet => 'Descargar GymMane Scanner';

  @override
  String get routeDistanceCaps => 'DISTANCIA';

  @override
  String get routeSplits => 'Parciales';

  @override
  String get routePaceCaps => 'RITMO';

  @override
  String get routeLabel => 'Ruta';

  @override
  String get routeMoving => 'Tiempo en movimiento';

  @override
  String get routeClimb => 'Desnivel';

  @override
  String get routeHeart => 'Pulso medio';

  @override
  String get routeSpeed => 'Velocidad media';

  @override
  String get routeEnergy => 'Calorías';

  @override
  String get routeBpm => 'ppm';

  @override
  String get routeLook => 'Estilo de la ruta';

  @override
  String get routeLookNormal => 'Normal';

  @override
  String get routeLook3d => '3D';

  @override
  String get routeLookLed => 'LED';

  @override
  String get routeLineColor => 'Color de la línea';

  @override
  String get importRoute => 'Importar ruta';

  @override
  String get importRouteHint => 'GPX o FIT · Strava, Garmin, Komoot';

  @override
  String get routeNoneFound => 'Ese archivo no trae ninguna ruta';

  @override
  String get routeAlreadyHere => 'Esas rutas ya estaban';

  @override
  String routesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rutas añadidas',
      one: 'Ruta añadida',
    );
    return '$_temp0';
  }

  @override
  String get routeAdd => 'Añadir la ruta';

  @override
  String get routeAddHint => 'GPX o FIT de tu reloj, Strava o Komoot';

  @override
  String get useRuler => 'Usar la regla';

  @override
  String get aiSetting => 'Funciones con IA';

  @override
  String get importPasteHintNoAi => 'Pega aquí una rutina: una compartida desde StrideLift, JSON o CSV.';

  @override
  String get momentAddNote => 'Añadir nota';

  @override
  String get momentNoteTitle => 'Nota de la foto';

  @override
  String get momentNoteHint => 'Bombeo, luz, hora del día…';

  @override
  String get saveChangesPickBody =>
      'Elige qué cambios guardar. La próxima vez que empieces la rutina, los tendrá.';

  @override
  String get stretchStartNow => 'Empezar ahora';

  @override
  String get stretchStartHint => 'Un entreno solo con este estiramiento, para registrarlo';

  @override
  String get stretchAddToSession => 'Añadir al entreno';

  @override
  String get stretchAddHint => 'Se suma al entreno que tienes abierto';

  @override
  String get hevyPasteRow => 'Pegar un entreno de Hevy';

  @override
  String get hevyPasteHint =>
      'En Hevy, comparte el entreno como texto, cópialo y pégalo aquí. Los ejercicios se buscan en la biblioteca por su nombre.';

  @override
  String get hevyPasteNothing => 'Todavía no hay series en este texto.';

  @override
  String get hevyImport => 'Añadir al historial';

  @override
  String get routesBeta => 'Rutas';

  @override
  String get routesBetaHint => 'Carreras, bici y rutas desde archivos GPX o FIT';

  @override
  String get routesEmpty =>
      'Importa una carrera, salida en bici o ruta de Strava, Garmin, Komoot o tu reloj (GPX o FIT) y aparecerá aquí con su mapa, parciales y marcas.';

  @override
  String routesHomeDetail(int n, String distance) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n rutas', one: '1 ruta');
    return '$_temp0 este mes · $distance';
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
  String get routeBestsCaps => 'MARCAS';

  @override
  String get routeRecord => 'Récord';

  @override
  String get routeLongest => 'Más larga';

  @override
  String routeYourBest(String time) {
    return 'Tu mejor: $time';
  }

  @override
  String get widgetGlassSetting => 'Fondo translúcido';

  @override
  String get widgetGlassHint =>
      'Deja ver el fondo de pantalla detrás de los widgets. En Samsung con One UI 7 o posterior se ve desenfocado.';

  @override
  String get widgetOpacity => 'Opacidad';

  @override
  String get saveToMyFoods => 'Guardar en Mis alimentos';

  @override
  String get savedToMyFoods => 'Guardado en Mis alimentos';

  @override
  String get feelTitle => '¿Qué tal fue?';

  @override
  String get feelStars => 'Valoración';

  @override
  String get feelStrain => 'Agotamiento';

  @override
  String get strainLevel1 => 'Suave';

  @override
  String get strainLevel2 => 'Cómodo';

  @override
  String get strainLevel3 => 'Exigente';

  @override
  String get strainLevel4 => 'Duro';

  @override
  String get strainLevel5 => 'Al límite';

  @override
  String get stickerAdd => 'Añadir otra';

  @override
  String get inYourRoutines => 'En tus rutinas';

  @override
  String get progEffortCap => 'Tope de esfuerzo';

  @override
  String nextTough(String cap) {
    return 'mismo peso: la última vez pasaste de $cap';
  }

  @override
  String get colorPickTitle => 'Tu color';

  @override
  String get colorPickUse => 'Usar este color';

  @override
  String get tplCalisPush => 'Progresión de 5 niveles desde flexiones negativas hasta flexiones a un brazo';

  @override
  String get tplCalisPull => 'Calentamiento y 5 niveles desde remos y cuelgues hasta dominadas estrictas';

  @override
  String get tplCalisSquat => 'Calentamiento y 5 niveles desde sentadillas profundas hasta sentadilla pistol';

  @override
  String get holdToFinish => 'Mantén para terminar';

  @override
  String get arrangeAction => 'Ordenar';

  @override
  String get arrangeTitle => 'Ordenar esta rutina';

  @override
  String get arrangeSpread => 'Repartir los músculos';

  @override
  String get arrangeSpreadHint => 'Cambia el orden para no repetir el mismo músculo seguido';

  @override
  String get arrangePair => 'Crear superseries';

  @override
  String get arrangePairHint => 'Une ejercicios seguidos que no comparten músculo';

  @override
  String get arrangeSpreadDone => 'Rutina reordenada';

  @override
  String arrangePairDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n superseries creadas',
      one: '1 superserie creada',
    );
    return '$_temp0';
  }

  @override
  String get arrangeNothing => 'Ya estaba bien ordenada';

  @override
  String get wearHeartLive => 'Pulso durante el entreno';

  @override
  String bpReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n lecturas',
      one: '1 lectura',
      zero: 'Sin lecturas',
    );
    return '$_temp0';
  }

  @override
  String get bpNormal => 'Normal';

  @override
  String get bpElevated => 'Elevada';

  @override
  String get bpStage1 => 'Alta · grado 1';

  @override
  String get bpStage2 => 'Alta · grado 2';

  @override
  String get bpCrisis => 'Muy alta';

  @override
  String get bpInNormal => 'Lecturas normales';

  @override
  String bpShare(int a, int b) {
    return '$a de $b';
  }

  @override
  String get bpAvgPulse => 'Pulso medio';

  @override
  String get bpGuide => 'Las categorías siguen la guía de la AHA: normal es menos de 120/80.';

  @override
  String get bpEmpty => 'Anota tu tensión y la verás aquí: la última lectura, cómo cambia y cada medida.';

  @override
  String get bpDeleteTitle => '¿Borrar esta lectura?';

  @override
  String get historyAsRoutine => 'Guardar como rutina';

  @override
  String get historyAllWarmup => 'Marcar todo como calentamiento';

  @override
  String get historyUnmarkWarmup => 'Quitar calentamiento';

  @override
  String get openExerciseSettings => 'Ajustes del ejercicio';

  @override
  String get suppOrderTitle => 'Ordenar suplementos';

  @override
  String get suppOrderHint => 'Arrástralos en el orden en que los tomas.';

  @override
  String get suppOrderByTime => 'Ordenar por hora';

  @override
  String suppHistoryTitle(String date) {
    return '¿Tomado cada día desde el $date?';
  }

  @override
  String suppHistoryBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Marca los $count días que le tocaban, para que tus estadísticas empiecen con tu historial.',
      one: 'Marca el día que le tocaba, para que tus estadísticas empiecen con tu historial.',
    );
    return '$_temp0 Luego puedes desmarcar cualquier día.';
  }

  @override
  String get suppHistoryYes => 'Marcarlos';

  @override
  String get suppHistoryNo => 'Empezar de cero';

  @override
  String suppHistoryDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días marcados',
      one: '1 día marcado',
    );
    return '$_temp0';
  }

  @override
  String get hcSection => 'Health Connect';

  @override
  String get hcFoodWrite => 'Guardar tus comidas';

  @override
  String get hcFoodWriteHint =>
      'Cada comida que apuntas va a Health Connect con sus calorías y nutrientes, para que otras apps también la cuenten. Manda también los últimos 30 días.';

  @override
  String get monthlyAvgTitle => 'Media por mes';

  @override
  String get yearlyAvgTitle => 'Media por año';

  @override
  String get weightDeleteTitle => '¿Borrar este pesaje?';

  @override
  String get filterPinHint => 'Mantén pulsado un filtro para fijarlo en la barra';

  @override
  String get filterUnpinned => 'Quitado de la barra';

  @override
  String get voicePointStart =>
      'Al empezar te dice la primera serie. Si no descansas, te dice la siguiente al momento.';

  @override
  String get dayStartSetting => 'El día empieza';

  @override
  String get dayStartMidnight => 'Medianoche';

  @override
  String get dayStartHint =>
      'Lo que apuntes antes de esta hora (entrenos, comidas, agua) cuenta para el día anterior. Útil si te acuestas tarde.';

  @override
  String get voiceLangLabel => 'Idioma de la voz';

  @override
  String get voiceLangSame => 'El de la app';

  @override
  String get voiceLangHint => 'Puede ser distinto al de la app';

  @override
  String platesFrom(String gym) {
    return 'Discos de $gym';
  }

  @override
  String get platesStandard => 'Discos estándar';

  @override
  String get platesSetYours => 'Poner los tuyos';

  @override
  String get progScheme => 'Esquema de series';

  @override
  String get progSchemeStraight => 'Iguales';

  @override
  String get progSchemeTop => 'Serie top';

  @override
  String get progSchemePyramid => 'Pirámide';

  @override
  String get progSchemeTopHint => 'Una fuerte y luego más ligeras. La fuerte decide cuándo subir.';

  @override
  String get progSchemePyramidHint =>
      'Cada serie más ligera y con 2 repes más. La primera decide cuándo subir.';

  @override
  String get progSchemeDrop => 'Series ligeras';

  @override
  String get progSchemeNext => 'La próxima vez';

  @override
  String get shareInstagramStory => 'Compartir en tu historia de Instagram';

  @override
  String get progWave => '5/3/1';

  @override
  String get progWaveHint =>
      '4 semanas sobre un máximo: 5, 3, 5/3/1 y una suave. Si cumples la última serie, sube.';

  @override
  String get progWaveTm => 'Máximo de entreno';

  @override
  String get progWaveStep => 'Sube cada ciclo';

  @override
  String get progWaveExtra => 'Series extra ligeras';

  @override
  String get progWaveFail => 'Si no llegas, bajar un';

  @override
  String progWaveWeek(int n) {
    return 'Semana $n de 4';
  }

  @override
  String get progWaveNoTm => 'Pon tu máximo para empezar: sobre el 90 % de tu mejor repe.';

  @override
  String nextWave(int n) {
    return 'semana $n de 4 · última serie, todas las que puedas';
  }

  @override
  String get nextWaveLight => 'semana suave: aquí se cierra el ciclo';

  @override
  String repOfN(int n, int total) {
    return 'Repe $n de $total';
  }

  @override
  String get repHold => 'Pausa por repe';

  @override
  String get repHoldHint => 'Para rehabilitación y control';

  @override
  String get repHoldOn => 'Te cuenta cada pausa';

  @override
  String startRepHold(int reps, int s) {
    return 'Empezar · $reps × $s s';
  }

  @override
  String get rampUsed => 'La usan tus calentamientos automáticos';

  @override
  String get rampAdd => 'Añadir paso';

  @override
  String rampStep(int n) {
    return 'Paso $n del calentamiento';
  }

  @override
  String get rampPct => 'Del peso de trabajo';

  @override
  String get rampReps => 'Repes';

  @override
  String get rampRemove => 'Quitar paso';

  @override
  String get rampReset => 'Volver a la rampa de siempre';

  @override
  String get detailTargetPectoralisMajor => 'Pectoral mayor';

  @override
  String get detailTargetPectoralisMajorClavicular => 'Pectoral mayor (porción clavicular)';

  @override
  String get detailTargetPectoralisMajorSternocostal => 'Pectoral mayor (porción esternocostal)';

  @override
  String get detailTargetPectoralisMajorAbdominal => 'Pectoral mayor (porción abdominal)';

  @override
  String get detailTargetPectoralisMinor => 'Pectoral menor';

  @override
  String get detailTargetDeltoidAnterior => 'Deltoides anterior';

  @override
  String get detailTargetDeltoidLateral => 'Deltoides lateral';

  @override
  String get detailTargetDeltoidPosterior => 'Deltoides posterior';

  @override
  String get detailTargetTrapeziusUpper => 'Trapecio superior';

  @override
  String get detailTargetTrapeziusMiddle => 'Trapecio medio';

  @override
  String get detailTargetTrapeziusLower => 'Trapecio inferior';

  @override
  String get detailTargetSerratusAnterior => 'Serrato anterior';

  @override
  String get detailTargetRhomboids => 'Romboides';

  @override
  String get detailTargetRhomboidMajor => 'Romboides mayor';

  @override
  String get detailTargetRhomboidMinor => 'Romboides menor';

  @override
  String get detailTargetLevatorScapulae => 'Elevador de la escápula';

  @override
  String get detailTargetLatissimusDorsi => 'Dorsal ancho';

  @override
  String get detailTargetTeresMajor => 'Redondo mayor';

  @override
  String get detailTargetSupraspinatus => 'Supraespinoso';

  @override
  String get detailTargetInfraspinatus => 'Infraespinoso';

  @override
  String get detailTargetTeresMinor => 'Redondo menor';

  @override
  String get detailTargetSubscapularis => 'Subescapular';

  @override
  String get detailTargetBicepsBrachii => 'Bíceps braquial';

  @override
  String get detailTargetBicepsBrachiiLong => 'Bíceps braquial (cabeza larga)';

  @override
  String get detailTargetBicepsBrachiiShort => 'Bíceps braquial (cabeza corta)';

  @override
  String get detailTargetBrachialis => 'Braquial';

  @override
  String get detailTargetBrachioradialis => 'Braquiorradial';

  @override
  String get detailTargetTricepsBrachii => 'Tríceps braquial';

  @override
  String get detailTargetTricepsBrachiiLong => 'Tríceps braquial (cabeza larga)';

  @override
  String get detailTargetTricepsBrachiiLateral => 'Tríceps braquial (cabeza lateral)';

  @override
  String get detailTargetTricepsBrachiiMedial => 'Tríceps braquial (cabeza medial)';

  @override
  String get detailTargetAnconeus => 'Ancóneo';

  @override
  String get detailTargetForearmPronators => 'Pronadores del antebrazo';

  @override
  String get detailTargetPronatorTeres => 'Pronador redondo';

  @override
  String get detailTargetPronatorQuadratus => 'Pronador cuadrado';

  @override
  String get detailTargetForearmSupinators => 'Supinadores del antebrazo';

  @override
  String get detailTargetSupinator => 'Supinador';

  @override
  String get detailTargetWristFlexors => 'Flexores de la muñeca';

  @override
  String get detailTargetFlexorCarpiRadialis => 'Flexor radial del carpo';

  @override
  String get detailTargetFlexorCarpiUlnaris => 'Flexor cubital del carpo';

  @override
  String get detailTargetPalmarisLongus => 'Palmar largo';

  @override
  String get detailTargetWristExtensors => 'Extensores de la muñeca';

  @override
  String get detailTargetExtensorCarpiRadialisLongus => 'Extensor radial largo del carpo';

  @override
  String get detailTargetExtensorCarpiRadialisBrevis => 'Extensor radial corto del carpo';

  @override
  String get detailTargetExtensorCarpiUlnaris => 'Extensor cubital del carpo';

  @override
  String get detailTargetExtrinsicFingerFlexors => 'Flexores extrínsecos de los dedos';

  @override
  String get detailTargetFlexorDigitorumSuperficialis => 'Flexor superficial de los dedos';

  @override
  String get detailTargetFlexorDigitorumProfundus => 'Flexor profundo de los dedos';

  @override
  String get detailTargetFlexorPollicisLongus => 'Flexor largo del pulgar';

  @override
  String get detailTargetExtrinsicFingerExtensors => 'Extensores extrínsecos de los dedos';

  @override
  String get detailTargetExtensorDigitorum => 'Extensor de los dedos';

  @override
  String get detailTargetExtensorIndicis => 'Extensor del índice';

  @override
  String get detailTargetExtensorDigitiMinimi => 'Extensor del meñique';

  @override
  String get detailTargetExtensorPollicisLongus => 'Extensor largo del pulgar';

  @override
  String get detailTargetExtensorPollicisBrevis => 'Extensor corto del pulgar';

  @override
  String get detailTargetThenarMuscles => 'Músculos tenares';

  @override
  String get detailTargetHypothenarMuscles => 'Músculos hipotenares';

  @override
  String get detailTargetHandInterossei => 'Interóseos de la mano';

  @override
  String get detailTargetHandLumbricals => 'Lumbricales de la mano';

  @override
  String get detailTargetAdductorPollicis => 'Aductor del pulgar';

  @override
  String get detailTargetRectusAbdominis => 'Recto abdominal';

  @override
  String get detailTargetAbdominalObliques => 'Oblicuos';

  @override
  String get detailTargetExternalOblique => 'Oblicuo externo';

  @override
  String get detailTargetInternalOblique => 'Oblicuo interno';

  @override
  String get detailTargetTransversusAbdominis => 'Transverso abdominal';

  @override
  String get detailTargetErectorSpinae => 'Erectores de la columna';

  @override
  String get detailTargetIliocostalis => 'Iliocostal (erectores de la columna)';

  @override
  String get detailTargetLongissimus => 'Longísimo (erectores de la columna)';

  @override
  String get detailTargetSpinalis => 'Espinoso (erectores de la columna)';

  @override
  String get detailTargetLumbarMultifidus => 'Multífido lumbar';

  @override
  String get detailTargetSemispinalisThoracis => 'Semiespinoso torácico';

  @override
  String get detailTargetQuadratusLumborum => 'Cuadrado lumbar';

  @override
  String get detailTargetQuadriceps => 'Cuádriceps';

  @override
  String get detailTargetVasti => 'Vastos';

  @override
  String get detailTargetRectusFemoris => 'Recto femoral';

  @override
  String get detailTargetVastusLateralis => 'Vasto lateral';

  @override
  String get detailTargetVastusMedialis => 'Vasto medial';

  @override
  String get detailTargetVastusIntermedius => 'Vasto intermedio';

  @override
  String get detailTargetHipExtendingHamstrings => 'Isquiotibiales (extienden la cadera)';

  @override
  String get detailTargetKneeFlexingHamstrings => 'Isquiotibiales (flexionan la rodilla)';

  @override
  String get detailTargetBicepsFemorisLong => 'Bíceps femoral (cabeza larga)';

  @override
  String get detailTargetBicepsFemorisShort => 'Bíceps femoral (cabeza corta)';

  @override
  String get detailTargetSemitendinosus => 'Semitendinoso';

  @override
  String get detailTargetSemimembranosus => 'Semimembranoso';

  @override
  String get detailTargetGluteusMaximus => 'Glúteo mayor';

  @override
  String get detailTargetGluteusMedius => 'Glúteo medio';

  @override
  String get detailTargetGluteusMinimus => 'Glúteo menor';

  @override
  String get detailTargetGlutealAbductors => 'Abductores glúteos';

  @override
  String get detailTargetTricepsSurae => 'Tríceps sural';

  @override
  String get detailTargetGastrocnemiusMedial => 'Gemelo interno';

  @override
  String get detailTargetGastrocnemiusLateral => 'Gemelo externo';

  @override
  String get detailTargetSoleus => 'Sóleo';

  @override
  String get detailRegionChest => 'Pecho';

  @override
  String get detailRegionShoulders => 'Hombros y espalda alta';

  @override
  String get detailRegionArms => 'Brazos y manos';

  @override
  String get detailRegionTrunk => 'Tronco y columna';

  @override
  String get detailRegionLegs => 'Glúteos y piernas';

  @override
  String get detailTargets => 'Músculos en detalle';

  @override
  String get detailSets => 'Músculos en detalle';

  @override
  String get detailEmptySelection => 'Sin elegir';

  @override
  String get detailSearchTargets => 'Buscar músculo';

  @override
  String get detailClear => 'Quitar todos';

  @override
  String get detailReset => 'Volver al de por defecto';

  @override
  String get detailCreate => 'Etiqueta propia';

  @override
  String get detailLabelName => 'Nueva etiqueta';

  @override
  String get detailDuplicateLabel => 'Ese nombre ya está en uso';

  @override
  String get detailUnavailable => 'Etiqueta borrada';

  @override
  String get detailExplain => 'Una serie cuenta en cada músculo que trabaja.';

  @override
  String get detailAnatomy => 'Músculos';

  @override
  String get detailGroups => 'Grupos';

  @override
  String get detailCustom => 'Tus etiquetas';

  @override
  String get detailNoSets => 'Aún no hay series en este periodo';

  @override
  String get detailNoAssigned => 'Edita tus ejercicios para clasificar estas series';

  @override
  String get detailShowZero => 'Ver los que no has trabajado';

  @override
  String get detailZero => 'Sin series';

  @override
  String get detailTargetNeckFlexors => 'Flexores del cuello';

  @override
  String get detailTargetNeckExtensors => 'Extensores del cuello';

  @override
  String get detailTargetNeckLateralFlexors => 'Flexores laterales del cuello';

  @override
  String get detailTargetSternocleidomastoid => 'Esternocleidomastoideo';

  @override
  String get detailTargetScaleneAnterior => 'Escaleno anterior';

  @override
  String get detailTargetScaleneMiddle => 'Escaleno medio';

  @override
  String get detailTargetScalenePosterior => 'Escaleno posterior';

  @override
  String get detailTargetLongusColli => 'Largo del cuello';

  @override
  String get detailTargetLongusCapitis => 'Largo de la cabeza';

  @override
  String get detailTargetSpleniusCapitis => 'Esplenio de la cabeza';

  @override
  String get detailTargetSpleniusCervicis => 'Esplenio del cuello';

  @override
  String get detailTargetSemispinalisCapitis => 'Semiespinoso de la cabeza';

  @override
  String get detailTargetSemispinalisCervicis => 'Semiespinoso del cuello';

  @override
  String get detailTargetCervicalMultifidus => 'Multífido cervical';

  @override
  String get detailTargetHipAdductors => 'Aductores de la cadera';

  @override
  String get detailTargetAdductorMagnus => 'Aductor mayor';

  @override
  String get detailTargetAdductorMagnusAdductor => 'Aductor mayor (porción aductora)';

  @override
  String get detailTargetAdductorMagnusIschiocondylar => 'Aductor mayor (porción isquiotibial)';

  @override
  String get detailTargetAdductorLongus => 'Aductor largo';

  @override
  String get detailTargetAdductorBrevis => 'Aductor corto';

  @override
  String get detailTargetGracilis => 'Grácil';

  @override
  String get detailTargetPectineus => 'Pectíneo';

  @override
  String get detailTargetHipFlexors => 'Flexores de la cadera';

  @override
  String get detailTargetIliopsoas => 'Psoasilíaco';

  @override
  String get detailTargetIliacus => 'Ilíaco';

  @override
  String get detailTargetPsoasMajor => 'Psoas mayor';

  @override
  String get detailTargetSartorius => 'Sartorio';

  @override
  String get detailTargetTensorFasciaeLatae => 'Tensor de la fascia lata';

  @override
  String get detailTargetDeepHipRotators => 'Rotadores profundos de la cadera';

  @override
  String get detailTargetPiriformis => 'Piriforme';

  @override
  String get detailTargetObturatorInternus => 'Obturador interno';

  @override
  String get detailTargetObturatorExternus => 'Obturador externo';

  @override
  String get detailTargetGemellusSuperior => 'Gémino superior';

  @override
  String get detailTargetGemellusInferior => 'Gémino inferior';

  @override
  String get detailTargetQuadratusFemoris => 'Cuadrado femoral';

  @override
  String get detailTargetAnkleDorsiflexors => 'Flexores dorsales del tobillo';

  @override
  String get detailTargetLateralFibularis => 'Peroneos laterales';

  @override
  String get detailTargetTibialisAnterior => 'Tibial anterior';

  @override
  String get detailTargetTibialisPosterior => 'Tibial posterior';

  @override
  String get detailTargetFibularisLongus => 'Peroneo largo';

  @override
  String get detailTargetFibularisBrevis => 'Peroneo corto';

  @override
  String get detailTargetFibularisTertius => 'Peroneo tercero';

  @override
  String get detailTargetExtrinsicToeFlexors => 'Flexores extrínsecos de los dedos del pie';

  @override
  String get detailTargetExtrinsicToeExtensors => 'Extensores extrínsecos de los dedos del pie';

  @override
  String get detailTargetFlexorHallucisLongus => 'Flexor largo del dedo gordo';

  @override
  String get detailTargetFlexorDigitorumLongus => 'Flexor largo de los dedos del pie';

  @override
  String get detailTargetExtensorHallucisLongus => 'Extensor largo del dedo gordo';

  @override
  String get detailTargetExtensorDigitorumLongus => 'Extensor largo de los dedos del pie';

  @override
  String get detailTargetIntrinsicFootMuscles => 'Músculos intrínsecos del pie';

  @override
  String get detailTargetAbductorHallucis => 'Abductor del dedo gordo';

  @override
  String get detailTargetFlexorHallucisBrevis => 'Flexor corto del dedo gordo';

  @override
  String get detailTargetAdductorHallucis => 'Aductor del dedo gordo';

  @override
  String get detailTargetAbductorDigitiMinimiFoot => 'Abductor del quinto dedo (pie)';

  @override
  String get detailTargetFlexorDigitiMinimiBrevisFoot => 'Flexor corto del quinto dedo (pie)';

  @override
  String get detailTargetFlexorDigitorumBrevis => 'Flexor corto de los dedos del pie';

  @override
  String get detailTargetQuadratusPlantae => 'Cuadrado plantar';

  @override
  String get detailTargetFootLumbricals => 'Lumbricales del pie';

  @override
  String get detailTargetPlantarInterossei => 'Interóseos plantares';

  @override
  String get detailTargetDorsalFootInterossei => 'Interóseos dorsales del pie';

  @override
  String get detailTargetExtensorDigitorumBrevis => 'Extensor corto de los dedos del pie';

  @override
  String get detailTargetExtensorHallucisBrevis => 'Extensor corto del dedo gordo';

  @override
  String get detailRegionNeck => 'Cuello';

  @override
  String get detailRegionHip => 'Cadera';

  @override
  String get detailRegionFoot => 'Pantorrilla y pie';

  @override
  String get detailNoMatches => 'No hay resultados';

  @override
  String get detailSelected => 'Elegidos';

  @override
  String get detailTargetGastrocnemius => 'Gemelos';

  @override
  String get detailManageLabel => 'Renombrar o borrar';

  @override
  String get detailDeleteLabel => '¿Borrar la etiqueta?';

  @override
  String detailDeleteLabelBody(String name) {
    return '$name se quita de todos los ejercicios que la usan. Tus entrenos no cambian.';
  }

  @override
  String detailCustomName(String name) {
    return '$name (tuya)';
  }

  @override
  String detailDuplicateName(String name, String index) {
    return '$name ($index)';
  }

  @override
  String get detailLabelHint => 'Agarre, movilidad…';

  @override
  String detailCreateNamed(String name) {
    return 'Añadir «$name»';
  }

  @override
  String detailUnclassifiedSets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series aún sin detalle.',
      one: '1 serie aún sin detalle.',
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
      other: '$km kilómetros',
      one: '1 kilómetro',
    );
    return '$_temp0. El último en $time.';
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
  String get intWork => 'Fuerte';

  @override
  String get intEasy => 'Suave';

  @override
  String get intWarm => 'Calentamiento';

  @override
  String get intCool => 'Vuelta a la calma';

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
  String get intDoneSpoken => 'Intervalos terminados. Muy bien.';

  @override
  String intWorkSpoken(int rep, int reps, String size) {
    return 'Fuerte, $rep de $reps. $size.';
  }

  @override
  String intSecSpoken(int n) {
    return '$n segundos';
  }

  @override
  String intMinSpoken(int n) {
    return '$n minutos';
  }

  @override
  String intMetersSpoken(int n) {
    return '$n metros';
  }

  @override
  String intKmSpoken(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n kilómetros', one: '1 kilómetro');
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
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n millas', one: '1 milla');
    return '$_temp0. La última en $time.';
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
