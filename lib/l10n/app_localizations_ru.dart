// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get languageName => 'Русский';

  @override
  String vsLastMonthLabel(String pct) {
    return '$pct% к прошлому месяцу';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return 'Уровень $level · $streak';
  }

  @override
  String get save => 'СОХРАНИТЬ';

  @override
  String get cancel => 'Отмена';

  @override
  String get cancelCaps => 'ОТМЕНА';

  @override
  String get deleteCaps => 'УДАЛИТЬ';

  @override
  String get done => 'ГОТОВО';

  @override
  String get set => 'Задать';

  @override
  String get home => 'ГЛАВНАЯ';

  @override
  String get progress => 'ПРОГРЕСС';

  @override
  String get exercises => 'УПРАЖНЕНИЯ';

  @override
  String get settings => 'НАСТРОЙКИ';

  @override
  String get today => 'СЕГОДНЯ';

  @override
  String get thisWeek => 'ЭТА НЕДЕЛЯ';

  @override
  String get recommended => 'РЕКОМЕНДУЕМ';

  @override
  String get goal => 'ЦЕЛЬ';

  @override
  String get volume => 'ОБЪЁМ';

  @override
  String get setsToday => 'ПОДХОДОВ СЕГОДНЯ';

  @override
  String get prs => 'РЕКОРДЫ';

  @override
  String get todaysFocus => 'ФОКУС ДНЯ';

  @override
  String get todaysRoutine => 'ПРОГРАММА НА СЕГОДНЯ';

  @override
  String get startWorkout => 'НАЧАТЬ ТРЕНИРОВКУ';

  @override
  String get routines => 'ПРОГРАММЫ';

  @override
  String get tools => 'ИНСТРУМЕНТЫ';

  @override
  String get firstSessionHint => 'Выбери мышцы и запиши первую тренировку';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n упражнения',
      many: '$n упражнений',
      few: '$n упражнения',
      one: '$n упражнение',
    );
    return '$_temp0';
  }

  @override
  String get pushDay => 'ЖИМОВОЙ ДЕНЬ';

  @override
  String get pullDay => 'ТЯГОВЫЙ ДЕНЬ';

  @override
  String get legDay => 'ДЕНЬ НОГ';

  @override
  String get pushFocus => 'Грудь · Плечи · Трицепс';

  @override
  String get pullFocus => 'Спина · Бицепс · Трапеции';

  @override
  String get legFocus => 'Квадрицепс · Задняя поверхность бедра · Ягодицы';

  @override
  String get train => 'ТРЕНИРОВКА';

  @override
  String get step1 => 'ШАГ 1 ИЗ 2';

  @override
  String get step2 => 'ШАГ 2 ИЗ 2';

  @override
  String get chooseFocus => 'ВЫБЕРИ ФОКУС';

  @override
  String get buildSession => 'СОБЕРИ ТРЕНИРОВКУ';

  @override
  String get tapMuscles => 'Нажми на мышцы, которые хочешь нагрузить — спереди и сзади.';

  @override
  String get continueBtn => 'ДАЛЬШЕ';

  @override
  String get nothingForFocus => 'Для этого фокуса пока ничего нет';

  @override
  String get goBackPick => 'Вернись и выбери мышцу, для которой в библиотеке есть упражнения.';

  @override
  String pickedHint(int n) {
    return 'Мы собрали тренировку за тебя — нажми, чтобы добавить или убрать любое из $n упражнений.';
  }

  @override
  String get pickAnExercise => 'ВЫБЕРИ УПРАЖНЕНИЕ';

  @override
  String get searchAllExercises => 'Найти любое упражнение…';

  @override
  String get noExercisesMatch => 'Ничего не найдено';

  @override
  String get createItInstead => 'Создать своё упражнение';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n УПРАЖНЕНИЯ',
      many: '$n УПРАЖНЕНИЙ',
      few: '$n УПРАЖНЕНИЯ',
      one: '$n УПРАЖНЕНИЕ',
    );
    return 'СТАРТ · $_temp0';
  }

  @override
  String get inProgress => 'ИДЁТ';

  @override
  String get paused => 'ПАУЗА';

  @override
  String get last => 'ПРОШЛЫЙ';

  @override
  String get rest => 'ОТДЫХ';

  @override
  String get skip => 'ПРОПУСТИТЬ';

  @override
  String get addSet => '+ ПОДХОД';

  @override
  String get finishSession => 'ЗАВЕРШИТЬ';

  @override
  String get setDone => 'ПОДХОД СДЕЛАН';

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
  String get nextExercise => 'СЛЕДУЮЩЕЕ УПРАЖНЕНИЕ';

  @override
  String get dropExerciseAction => 'Убрать упражнение';

  @override
  String get restOff => 'Выключен';

  @override
  String get miniRest => 'Отдых в рест-паузе и кластере';

  @override
  String get miniRestHint => 'Перед подходами rest-pause или cluster';

  @override
  String get gymPass => 'Абонемент в зал';

  @override
  String get gymPassEmpty => 'Храните здесь код своего зала и проходите без карты';

  @override
  String get gymPassAdd => 'Добавить абонемент';

  @override
  String get gymPassScan => 'Сфотографировать код';

  @override
  String get gymPassScanHint => 'Камерой телефона';

  @override
  String get gymPassPhoto => 'Из фото или скриншота';

  @override
  String get gymPassPhotoHint => 'Например, скриншот из приложения вашего зала';

  @override
  String get gymPassType => 'Ввести номер';

  @override
  String get gymPassTypeHint => 'Для штрихкодов: номер, напечатанный под ним';

  @override
  String get gymPassNotFound => 'На этом изображении нет QR-кода. Попробуйте более чёткое или введите номер.';

  @override
  String get gymPassName => 'Название зала';

  @override
  String get gymPassDefaultName => 'Мой зал';

  @override
  String get gymPassCode => 'Код';

  @override
  String get gymPassFormat => 'Тип кода';

  @override
  String get gymPassInvalid => 'Этот номер не подходит для этого типа кода';

  @override
  String get gymPassShowHint => 'Поднесите к считывателю. Яркость поднимется сама.';

  @override
  String get gymPassDeleted => 'Абонемент удалён';

  @override
  String get gymPassEdit => 'Изменить абонемент';

  @override
  String get gymPassShow => 'Показать на входе';

  @override
  String get gymPassPrivate => 'Stays on your phone and in your own backups.';

  @override
  String get gymPassColor => 'Цвет';

  @override
  String get gymPassRescan => 'Считать код заново';

  @override
  String get gymPassReading => 'Считываем код…';

  @override
  String get gymPassSettingHint => 'Карта зала в профиле';

  @override
  String get gymPassMember => 'Участник';

  @override
  String get widgetHintActivity => 'Ваша карта тренировочных дней';

  @override
  String get widgetHintStats => 'Серия, объём и тренировки за неделю';

  @override
  String get widgetHintBody => 'Мышцы, которые вы проработали';

  @override
  String get widgetHintToday => 'Коротко: тренировались ли вы сегодня?';

  @override
  String get widgetHintWeek => 'План недели по дням';

  @override
  String get supportHintBug => 'Расскажите на GitHub, что сломалось';

  @override
  String get supportHintFeature => 'Предложите идею для приложения';

  @override
  String get supportHintStar => 'Помогает другим его найти';

  @override
  String get supportHintCoffee => 'Поддержка разработки. Бесплатно и без рекламы';

  @override
  String get bodyweightNoteHint => 'Добавьте заметку: самочувствие, что пробуете… (необязательно)';

  @override
  String exerciseUnitSwitch(String unit) {
    return 'Использовать $unit в этом упражнении';
  }

  @override
  String get setCol => '№';

  @override
  String get repsCol => 'ПОВТОРЫ';

  @override
  String weightCol(String unit) {
    return 'ВЕС ($unit)';
  }

  @override
  String get repsTitle => 'ПОВТОРЫ';

  @override
  String weightTitle(String unit) {
    return 'ВЕС ($unit)';
  }

  @override
  String get sessionComplete => 'ТРЕНИРОВКА ЗАПИСАНА';

  @override
  String get finishHeadlinePr => 'Новый личный рекорд';

  @override
  String get finishHeadlineGoal => 'Недельная цель взята';

  @override
  String get finishHeadlineStreak => 'Серия продолжается';

  @override
  String get finishHeadlineDefault => 'Ещё одна в копилку';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs упражнениях',
      many: '$prs упражнениях',
      few: '$prs упражнениях',
      one: '$prs упражнении',
    );
    return 'Ты поднял больше, чем когда-либо, в $_temp0. Теперь это в твоих рекордах.';
  }

  @override
  String get finishBodyGoal => 'Ты сделал столько тренировок, сколько наметил на эту неделю.';

  @override
  String finishBodyStreak(int streak) {
    return '$streak дн. подряд. Самое трудное — не останавливаться.';
  }

  @override
  String get finishBodyDefault => 'Записано и учтено. Цифры двигает регулярность.';

  @override
  String get vsLastTime => 'ПО СРАВНЕНИЮ С ПРОШЛЫМ РАЗОМ';

  @override
  String get firstTime => 'Записано впервые';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n нового рекорда',
      many: '$n новых рекордов',
      few: '$n новых рекорда',
      one: '$n новый рекорд',
    );
    return '$_temp0';
  }

  @override
  String get duration => 'ДЛИТЕЛЬНОСТЬ';

  @override
  String get setsCaps => 'ПОДХОДЫ';

  @override
  String exerciseXofY(int i, int n) {
    return 'УПРАЖНЕНИЕ $i ИЗ $n';
  }

  @override
  String get decrease => 'Уменьшить';

  @override
  String get increase => 'Увеличить';

  @override
  String markSet(int n) {
    return 'Отметить подход $n как выполненный';
  }

  @override
  String get pauseWorkout => 'Поставить тренировку на паузу';

  @override
  String get resumeWorkout => 'Продолжить тренировку';

  @override
  String get discardTitle => 'Отменить тренировку?';

  @override
  String get discardBody => 'Подходы этой тренировки будут потеряны.';

  @override
  String get keepTraining => 'Продолжить';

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
  String get discard => 'Отменить';

  @override
  String get notifRestChannel => 'Таймер отдыха';

  @override
  String get notifRestChannelWhy => 'Сообщает, когда отдых между подходами закончился';

  @override
  String get notifAlertChannel => 'Таймер отдыха (сигнал)';

  @override
  String get notifAlertChannelWhy => 'Показывает баннер, как только отдых закончился';

  @override
  String get restOverTitle => 'Отдых окончен';

  @override
  String get restOverBody => 'Возвращайся — следующий подход ждёт.';

  @override
  String get allTimeSessions => 'ТРЕНИРОВОК';

  @override
  String get allTimeTime => 'ВРЕМЯ';

  @override
  String get allTimeSets => 'ПОДХОДОВ';

  @override
  String get consistency => 'РЕГУЛЯРНОСТЬ';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'записано $n тренировки',
      many: 'записано $n тренировок',
      few: 'записаны $n тренировки',
      one: 'записана $n тренировка',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    return 'серия: $n дн.';
  }

  @override
  String get bodyweight => 'ВЕС ТЕЛА';

  @override
  String get logBodyweight => 'ЗАПИСАТЬ ВЕС';

  @override
  String get trackWeight => 'Следи за своим весом со временем';

  @override
  String get muscleMap => 'КАРТА МЫШЦ';

  @override
  String get bodyMap => 'Карта тела';

  @override
  String get days7 => '7Д';

  @override
  String get days30 => '30Д';

  @override
  String get days90 => '90Д';

  @override
  String get days365 => '1Г';

  @override
  String get daysAll => 'Всё';

  @override
  String get weeklyAvgTitle => 'Среднее за неделю';

  @override
  String weekOfDate(String date) {
    return 'Неделя с $date';
  }

  @override
  String weightChangeRange(String change) {
    return '$change за этот период';
  }

  @override
  String get heatLow => 'Без нагрузки';

  @override
  String get heatHigh => 'Полный объём';

  @override
  String get muscleMapEmpty => 'Запиши тренировку — и тело начнёт подсвечиваться здесь.';

  @override
  String get muscleSeeExercises => 'Exercises';

  @override
  String get muscleMapHint => 'Нажми на мышцу, чтобы увидеть, сколько ей досталось.';

  @override
  String muscleMapBehind(String names) {
    return 'Отстают: $names';
  }

  @override
  String ofTarget(int pct) {
    return '$pct% от цели';
  }

  @override
  String get muscleSplit => 'РАСПРЕДЕЛЕНИЕ ОБЪЁМА';

  @override
  String get personalRecords => 'ЛИЧНЫЕ РЕКОРДЫ';

  @override
  String get strength1rm => 'СИЛА · ОЦЕНКА 1ПМ';

  @override
  String get strengthEmpty => 'Запиши упражнение дважды — и здесь появится кривая силы.';

  @override
  String oneRmEst(String w) {
    return '1ПМ ≈ $w';
  }

  @override
  String get restDayShort => 'День отдыха';

  @override
  String get restDay => 'День отдыха — ничего не записано.';

  @override
  String get delete => 'Удалить';

  @override
  String get deleteEntry => 'Удалить эту запись?';

  @override
  String deleteEntryBody(String name) {
    return '«$name» исчезнет из этого дня, а также из рекордов и графиков.';
  }

  @override
  String get bodyweightHistory => 'ИСТОРИЯ';

  @override
  String get exercisesCaps => 'УПРАЖНЕНИЯ';

  @override
  String get timeCaps => 'ВРЕМЯ';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n упражнения в твоей библиотеке',
      many: '$n упражнений в твоей библиотеке',
      few: '$n упражнения в твоей библиотеке',
      one: '$n упражнение в твоей библиотеке',
    );
    return '$_temp0';
  }

  @override
  String get searchExercises => 'Поиск упражнений';

  @override
  String get muscleFilter => 'МЫШЦА';

  @override
  String get levelFilter => 'УРОВЕНЬ';

  @override
  String get kindLabel => 'ТИП';

  @override
  String get kindStrength => 'Силовые';

  @override
  String get kindCalisthenics => 'Калистеника';

  @override
  String get kindCardio => 'Кардио';

  @override
  String get kindStretch => 'Растяжка';

  @override
  String get newExercise => 'НОВОЕ УПРАЖНЕНИЕ';

  @override
  String get exerciseName => 'Название упражнения';

  @override
  String get equipmentLabel => 'ИНВЕНТАРЬ';

  @override
  String get addExercise => 'ДОБАВИТЬ УПРАЖНЕНИЕ';

  @override
  String get advanced => 'ДОПОЛНИТЕЛЬНО';

  @override
  String get demoMedia => 'ДЕМО';

  @override
  String get addMedia => 'Добавить медиа';

  @override
  String get mediaHint => 'Изображение, GIF или видео';

  @override
  String get changeMedia => 'Заменить';

  @override
  String get videoSelected => 'Видео выбрано';

  @override
  String get favouritesOnly => 'Избранное';

  @override
  String get noFavouritesYet => 'Пока нет избранного';

  @override
  String get noFavouritesHint => 'Нажми на звёздочку у упражнения, чтобы оно осталось здесь.';

  @override
  String get clearFilters => 'Сбросить фильтры';

  @override
  String get quickAddAmount => 'Сколько ты съел';

  @override
  String get homeCardsTitle => 'Карточки на главной';

  @override
  String get homeCardsHint => 'Что включишь, появится на главной';

  @override
  String get homeCardFocus => 'Сегодня';

  @override
  String get homeCardSteps => 'Шаги';

  @override
  String get homeCardWeek => 'Эта неделя';

  @override
  String get homeCardRoutines => 'Программы';

  @override
  String get homeCardRecommended => 'Рекомендации';

  @override
  String get textSizeSetting => 'Размер текста';

  @override
  String get textSizeSmall => 'Мелкий';

  @override
  String get textSizeNormal => 'Обычный';

  @override
  String get textSizeLarge => 'Крупный';

  @override
  String get textSizeHint => 'Поверх размера текста телефона';

  @override
  String get calmMotionSetting => 'Меньше анимаций';

  @override
  String get calmMotionHint => 'Экраны появляются без скольжения';

  @override
  String get dishArchive => 'В архив';

  @override
  String get dishUnarchive => 'Восстановить';

  @override
  String get dishArchivedToast => 'Блюдо в архиве';

  @override
  String get filterShowLabel => 'Показать';

  @override
  String get noExercisesFound => 'Упражнения не найдены';

  @override
  String get noExercisesHint => 'Попробуй другой запрос или сбрось фильтры.';

  @override
  String get personalRecord => 'ЛИЧНЫЙ РЕКОРД';

  @override
  String get history => 'ИСТОРИЯ';

  @override
  String get noHistory => 'Тренировок пока нет. Записывай это упражнение, чтобы здесь появилась история.';

  @override
  String get notes => 'ЗАМЕТКИ';

  @override
  String get notePlaceholder => 'Подсказки, настройка, ощущения…';

  @override
  String notHere(String gear, String place) {
    return 'Нет «$gear» в «$place»';
  }

  @override
  String get notHereWhy => 'Замени на упражнение с инвентарём, который доступен сегодня.';

  @override
  String get altHere => 'ЧТО МОЖНО ДЕЛАТЬ ЗДЕСЬ';

  @override
  String get places => 'МОИ МЕСТА';

  @override
  String get placesHint =>
      'Укажи, что есть в каждом месте, и библиотека покажет только то, что там реально можно сделать.';

  @override
  String get placeAll => 'Везде';

  @override
  String get placeNew => 'Новое место';

  @override
  String get placeNamePlaceholder => 'Дом, зал, парк…';

  @override
  String get placeGearLabel => 'ЧТО ТАМ ЕСТЬ';

  @override
  String placeExercises(int n) {
    return 'Упражнений здесь: $n';
  }

  @override
  String get placeEmptyTitle => 'Тренируйся где угодно';

  @override
  String get placeEmptyBody =>
      'Место — это список инвентаря, который там есть. Выбери одно для начала, потом отредактируешь.';

  @override
  String get placeDeleteTitle => 'Удалить место';

  @override
  String get placeDeleteBody => 'Удалится только место — упражнения и тренировки останутся.';

  @override
  String get placeGym => 'Зал';

  @override
  String get placeHome => 'Дом';

  @override
  String get placeOutdoors => 'Улица';

  @override
  String get placeFilterLabel => 'МЕСТО';

  @override
  String get noGearOnly => 'Без инвентаря';

  @override
  String placeActive(String name) {
    return 'Тренируешься здесь: $name';
  }

  @override
  String get journal => 'ДНЕВНИК';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n заметки',
      many: '$n заметок',
      few: '$n заметки',
      one: '$n заметка',
      zero: 'Нет заметок',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => 'Заметка';

  @override
  String get noteKindPlan => 'План';

  @override
  String get noteKindDone => 'Победа';

  @override
  String get noteKindPain => 'Болячка';

  @override
  String get noteFilterAll => 'Все';

  @override
  String get newNote => 'Новая заметка';

  @override
  String get editNote => 'Изменить заметку';

  @override
  String get addNote => 'ДОБАВИТЬ ЗАМЕТКУ';

  @override
  String get noteEmptyTitle => 'Пока ничего не записано';

  @override
  String get noteEmptyBody =>
      'Подсказки, планы на следующий раз, ощущения от тренировки — с фото или видео, если хочешь.';

  @override
  String get noteNoneForExercise => 'Заметок по этому упражнению пока нет.';

  @override
  String get noteKindLabel => 'ТИП';

  @override
  String get noteTextLabel => 'ЗАМЕТКА';

  @override
  String get noteDateLabel => 'ДАТА';

  @override
  String get noteExerciseLabel => 'УПРАЖНЕНИЕ';

  @override
  String get noteMediaLabel => 'ФОТО И ВИДЕО';

  @override
  String get noteGeneral => 'Без упражнения';

  @override
  String get noteAttach => 'Прикрепить';

  @override
  String get noteRemoveMedia => 'Убрать вложение';

  @override
  String get deleteNoteTitle => 'Удалить заметку';

  @override
  String get deleteNoteBody => 'Заметка и всё вложенное исчезнут навсегда.';

  @override
  String get noteToday => 'Сегодня';

  @override
  String get noteYesterday => 'Вчера';

  @override
  String get noteAllNotes => 'Все заметки';

  @override
  String get noteCalendar => 'Календарь';

  @override
  String get noteNoneOnDay => 'В этот день ничего не записано';

  @override
  String get noteAddOnDay => 'Заметка на этот день';

  @override
  String get notePrevMonth => 'Предыдущий месяц';

  @override
  String get noteNextMonth => 'Следующий месяц';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n заметки в этом месяце',
      many: '$n заметок в этом месяце',
      few: '$n заметки в этом месяце',
      one: '$n заметка в этом месяце',
      zero: 'В этом месяце нет заметок',
    );
    return '$_temp0';
  }

  @override
  String get measures => 'ЗАМЕРЫ';

  @override
  String get measuresHint => 'От шеи до икр — следи за изменениями тела, а не только за весом штанги.';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n замера',
      many: '$n замеров',
      few: '$n замера',
      one: '$n замер',
      zero: 'Ничего не записано',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => 'Ещё не записано';

  @override
  String get measureHistory => 'ИСТОРИЯ';

  @override
  String get measureNeck => 'Шея';

  @override
  String get measureShoulders => 'Плечи';

  @override
  String get measureChest => 'Грудь';

  @override
  String get measureArm => 'Рука';

  @override
  String get measureForearm => 'Предплечье';

  @override
  String get measureWaist => 'Талия';

  @override
  String get measureHips => 'Бёдра';

  @override
  String get measureThigh => 'Бедро';

  @override
  String get measureCalf => 'Икра';

  @override
  String get measureBodyfat => 'Процент жира';

  @override
  String get timeline => 'ЛЕНТА';

  @override
  String get hidePhotos => 'Скрыть фото';

  @override
  String get showPhotos => 'Показать фото';

  @override
  String get timelineHint => 'Та же поза, то же место, тот же свет. Через год сам не поверишь.';

  @override
  String get timelineEmptyTitle => 'Первое фото запускает отсчёт';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n фото',
      many: '$n фото',
      few: '$n фото',
      one: '$n фото',
      zero: 'Нет фото',
    );
    return '$_temp0';
  }

  @override
  String get poseFront => 'Спереди';

  @override
  String get poseSide => 'Сбоку';

  @override
  String get poseBack => 'Сзади';

  @override
  String get photoEvery => 'НАПОМИНАТЬ';

  @override
  String photoEveryDays(int n) {
    return 'Раз в $n дн.';
  }

  @override
  String get photoEveryOff => 'Никогда';

  @override
  String get timelineEvery => 'ГРУППИРОВАТЬ КАЖДЫЕ';

  @override
  String get custom => 'Другое';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Следующее фото через $n дня',
      many: 'Следующее фото через $n дней',
      few: 'Следующее фото через $n дня',
      one: 'Следующее фото через $n день',
    );
    return '$_temp0';
  }

  @override
  String get photoDueNow => 'Пора сделать фото — прямо сегодня';

  @override
  String get addTodayPhotos => 'ДОБАВИТЬ ФОТО ЗА СЕГОДНЯ';

  @override
  String posePhoto(String pose) {
    return 'Фото: $pose';
  }

  @override
  String get compare => 'СРАВНИТЬ';

  @override
  String get compareNeedTwo => 'Сними одну и ту же позу в два разных дня — и сможешь сравнить их здесь.';

  @override
  String dayNumber(int n) {
    return 'День $n';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'разница $n дня',
      many: 'разница $n дней',
      few: 'разница $n дня',
      one: 'разница $n день',
      zero: 'Тот же день',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => 'Удалить этот день';

  @override
  String get deleteDayBody => 'Его фото уйдут вместе с ним, навсегда.';

  @override
  String get timelinePhotos => 'Фото';

  @override
  String get timelineBody => 'Карта мышц';

  @override
  String get timelineBodyEmpty =>
      'Запиши тренировку — и карта мышц начнёт заполняться здесь, без всяких фото.';

  @override
  String get timelineBodyHint => 'Построена по твоим подходам — ничего загружать не нужно.';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренировки',
      many: '$n тренировок',
      few: '$n тренировки',
      one: '$n тренировка',
      zero: 'Нет тренировок',
    );
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => 'Фото прогресса';

  @override
  String get notifPhotoChannelWhy => 'Напоминание, когда пора сделать следующее фото прогресса.';

  @override
  String get notifPhotoTitle => 'Пора сделать фото прогресса';

  @override
  String notifPhotoBody(int n) {
    return '$n дн. с прошлого раза. Та же поза, тот же свет.';
  }

  @override
  String get share => 'ПОДЕЛИТЬСЯ';

  @override
  String get sharePick => 'Что показать?';

  @override
  String get shareStreak => 'Серию и регулярность';

  @override
  String get shareBody => 'Проработанные мышцы';

  @override
  String get shareCompare => 'До и после';

  @override
  String get shareHint =>
      'Карточка собирается на твоём телефоне. Никуда ничего не уйдёт, пока сам не выберешь куда.';

  @override
  String get shareFailed => 'Не удалось собрать карточку';

  @override
  String get shareWeekOf => 'ПОСЛЕДНИЕ 7 ДНЕЙ';

  @override
  String get shareStreakLabel => 'ДНЕЙ ПОДРЯД';

  @override
  String get shareSessionsLabel => 'ТРЕНИРОВОК';

  @override
  String get shareVolumeLabel => 'ОБЪЁМ';

  @override
  String get restForExercise => 'ОТДЫХ ДЛЯ ЭТОГО УПРАЖНЕНИЯ';

  @override
  String get restUsingDefault => 'Как по умолчанию';

  @override
  String get restCustom => 'Только для этого';

  @override
  String get setType => 'ТИП ПОДХОДА';

  @override
  String get setTypeNormal => 'Рабочий';

  @override
  String get setTypeWarmup => 'Разминочный';

  @override
  String get setTypeDrop => 'Дроп-сет';

  @override
  String get setTypeFailure => 'До отказа';

  @override
  String get addWarmup => 'РАЗМИНКА';

  @override
  String platesPerSide(String plates) {
    return 'На сторону: $plates';
  }

  @override
  String get howTo => 'КАК ДЕЛАТЬ';

  @override
  String get similar => 'ПОХОЖИЕ';

  @override
  String get primaryLabel => 'ОСНОВНЫЕ';

  @override
  String get secondaryLabel => 'ВСПОМОГАТЕЛЬНЫЕ';

  @override
  String get none => 'Нет';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n подхода',
      many: '$n подходов',
      few: '$n подхода',
      one: '$n подход',
    );
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return 'объём $v';
  }

  @override
  String get weeklyPlan => 'ПЛАН НА НЕДЕЛЮ';

  @override
  String get yourRoutines => 'ТВОИ ПРОГРАММЫ';

  @override
  String get noRoutines => 'Программ пока нет. Создай одну и добавь упражнения.';

  @override
  String get newRoutine => 'НОВАЯ ПРОГРАММА';

  @override
  String get routineName => 'Название программы';

  @override
  String get schedule => 'РАСПИСАНИЕ';

  @override
  String get addFromList => 'Добавь упражнения из списка ниже.';

  @override
  String get addExercises => 'Добавить упражнения';

  @override
  String get deleteRoutine => 'Удалить эту программу?';

  @override
  String exercisesWithCount(int n) {
    return 'УПРАЖНЕНИЯ · $n';
  }

  @override
  String setDay(String day) {
    return 'НАЗНАЧИТЬ НА $day';
  }

  @override
  String get newRoutineName => 'Новая программа';

  @override
  String get dragToReorder =>
      'Потяни за ручку с точками, чтобы изменить порядок — в этом порядке ты и тренируешься.';

  @override
  String reorderHandle(String name) {
    return 'Переместить $name';
  }

  @override
  String get removeFromRoutine => 'Убрать из программы';

  @override
  String get dropExercise => 'Убрать это упражнение?';

  @override
  String dropExerciseBody(String name) {
    return '«$name» уйдёт из этой тренировки. Ничего записанного не потеряется.';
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
  String get drop => 'Убрать';

  @override
  String get resetData => 'Удалить все мои данные';

  @override
  String get resetTitle => 'Удалить всё?';

  @override
  String get resetBody =>
      'Тренировки, рекорды, программы, заметки и профиль. Это необратимо — сначала выгрузи резервную копию, если она может понадобиться.';

  @override
  String get resetConfirm => 'Удалить всё';

  @override
  String get resetDone => 'Все данные удалены';

  @override
  String get support => 'ПОДДЕРЖКА';

  @override
  String get reportBug => 'Сообщить об ошибке';

  @override
  String get requestFeature => 'Предложить функцию';

  @override
  String get starOnGithub => 'Звезда на GitHub';

  @override
  String get buyCoffee => 'Купить мне кофе';

  @override
  String get cantOpenLink => 'Не удалось открыть ссылку';

  @override
  String get theme => 'Тема';

  @override
  String get darkTheme => 'Тёмная';

  @override
  String get lightTheme => 'Светлая';

  @override
  String get amoledTheme => 'Чёрная AMOLED';

  @override
  String get editDuration => 'Длительность тренировки';

  @override
  String get sessionName => 'Название тренировки';

  @override
  String get nameWorkout => 'Назвать';

  @override
  String get sessionNameHint => 'напр. Ноги, Жимы, Всё тело';

  @override
  String get secondaryPickHint => 'Отметь другие мышцы, которые работают в этом упражнении.';

  @override
  String get languageLabel => 'Язык';

  @override
  String get unitsLabel => 'Единицы';

  @override
  String get restTimer => 'Таймер отдыха';

  @override
  String get alarmBlockedTitle => 'Уведомления выключены';

  @override
  String get alarmBlockedBody => 'Сигнал отдыха не сработает при заблокированном экране';

  @override
  String get alarmBlockedAction => 'ВКЛЮЧИТЬ';

  @override
  String get alarmSound => 'Звук сигнала';

  @override
  String get alarmDefaultName => 'Стандартный';

  @override
  String get alarmSoundHint => 'Поставь свой — до 15 секунд';

  @override
  String get alarmChoose => 'Выбрать звук…';

  @override
  String get alarmPreview => 'Проиграть текущий звук';

  @override
  String get alarmReset => 'Вернуть стандартный';

  @override
  String get alarmTooLong => 'Этот звук длиннее 15 секунд';

  @override
  String get alarmInvalid => 'Не удалось прочитать этот аудиофайл';

  @override
  String alarmChanged(String name) {
    return 'Звук сигнала: «$name»';
  }

  @override
  String get alarmChangedDefault => 'Вернулись к стандартному звуку';

  @override
  String get addActivityWidget => 'Добавить виджет активности';

  @override
  String get addStatsWidget => 'Добавить виджет статистики';

  @override
  String get pinUnsupported => 'Добавь его из меню виджетов твоего лаунчера';

  @override
  String get background => 'Фон';

  @override
  String get bgNone => 'Нет';

  @override
  String get bgDots => 'Точки';

  @override
  String get bgGrid => 'Сетка';

  @override
  String get exportCsv => 'Выгрузить тренировки (CSV)';

  @override
  String get exportBackup => 'Выгрузить резервную копию (ZIP)';

  @override
  String get importBackup => 'Загрузить резервную копию';

  @override
  String get importHint =>
      'Выбери .zip (или старый .json), выгруженный из StrideLift. Это заменит текущие данные вместе с медиа.';

  @override
  String get import => 'Загрузить';

  @override
  String get chooseFile => 'Выбрать файл';

  @override
  String get importFromApp => 'Импорт из другого приложения';

  @override
  String get importUnknownFormat => 'В файле нужны столбцы с датой, упражнением, числом повторений и весом';

  @override
  String get importZipNoWeights => 'В этом zip нет файла с весом';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Загружено $n взвешивания',
      many: 'Загружено $n взвешиваний',
      few: 'Загружено $n взвешивания',
      one: 'Загружено $n взвешивание',
    );
    return '$_temp0';
  }

  @override
  String get importReadFailed => 'Не удалось прочитать этот файл';

  @override
  String get importUnitTitle => 'В каких единицах этот файл?';

  @override
  String get importUnitBody => 'В этой выгрузке не сказано, в каких единицах указан вес.';

  @override
  String get importNothing => 'Нового для загрузки нет';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Загружено $n тренировки',
      many: 'Загружено $n тренировок',
      few: 'Загружены $n тренировки',
      one: 'Загружена $n тренировка',
    );
    return '$_temp0';
  }

  @override
  String get aboutGymmane => 'О StrideLift';

  @override
  String get yourProfile => 'ТВОЙ ПРОФИЛЬ';

  @override
  String get autofills => 'Подставляется в калькуляторы';

  @override
  String get onbUnitsWhy =>
      'Для весов, замеров и расстояний. Это можно изменить в любой момент в Настройках.';

  @override
  String get nameLabel => 'ИМЯ';

  @override
  String get sexLabel => 'ПОЛ';

  @override
  String get macroProtein => 'БЕЛКИ';

  @override
  String get macroCarbs => 'УГЛЕВОДЫ';

  @override
  String get macroFat => 'ЖИРЫ';

  @override
  String get male => 'Мужской';

  @override
  String get female => 'Женский';

  @override
  String get ageLabel => 'ВОЗРАСТ';

  @override
  String get birthDate => 'Date of birth';

  @override
  String get heightLabel => 'РОСТ';

  @override
  String get weightLabel => 'ВЕС';

  @override
  String get weeklyGoal => 'ЦЕЛЬ НА НЕДЕЛЮ';

  @override
  String get activityLabel => 'АКТИВНОСТЬ';

  @override
  String get addPhoto => 'Добавить фото';

  @override
  String get removePhoto => 'Убрать фото';

  @override
  String get takePhoto => 'Сделать фото';

  @override
  String get chooseGallery => 'Выбрать из галереи';

  @override
  String get backupImported => 'Резервная копия загружена';

  @override
  String get backupFailed => 'Не удалось прочитать эту копию';

  @override
  String get nothingToExport => 'Выгружать пока нечего — сначала запиши тренировку';

  @override
  String calculatorsCount(int n) {
    return 'Калькуляторов для твоих тренировок: $n';
  }

  @override
  String get result => 'РЕЗУЛЬТАТ';

  @override
  String get weightLifted => 'ПОДНЯТЫЙ ВЕС';

  @override
  String get repsPerformed => 'СДЕЛАНО ПОВТОРОВ';

  @override
  String get neck => 'ШЕЯ';

  @override
  String get waist => 'ТАЛИЯ';

  @override
  String get hip => 'БЁДРА (для женщин)';

  @override
  String get targetWeight => 'ЦЕЛЕВОЙ ВЕС';

  @override
  String get workingWeight => 'РАБОЧИЙ ВЕС';

  @override
  String get activityLevel => 'УРОВЕНЬ АКТИВНОСТИ';

  @override
  String get barWeight => 'ВЕС ГРИФА';

  @override
  String get perSide => 'НА СТОРОНУ';

  @override
  String get justTheBar => 'Только гриф.';

  @override
  String perSideCount(int n) {
    return '× $n на сторону';
  }

  @override
  String get toolNameRm => '1ПМ';

  @override
  String get toolNameBmi => 'ИМТ';

  @override
  String get toolNameCal => 'Калории';

  @override
  String get toolNameBf => 'Жир';

  @override
  String get toolNamePlate => 'Блины';

  @override
  String get toolNameWarmup => 'Разминка';

  @override
  String get toolTitleRm => 'Калькулятор 1ПМ';

  @override
  String get toolTitleBmi => 'Калькулятор ИМТ';

  @override
  String get toolTitleCal => 'Калории и БЖУ';

  @override
  String get toolTitleBf => 'Процент жира';

  @override
  String get toolTitlePlate => 'Калькулятор блинов';

  @override
  String get toolTitleWarmup => 'Разминочные подходы';

  @override
  String get toolHintRm => 'Оценка максимума на 1 повтор (формула Эпли)';

  @override
  String get toolHintCal => 'Оценка суточной нормы поддержания';

  @override
  String get toolHintBf => 'Оценка по методу ВМС США';

  @override
  String get toolHintPlate => 'Общий вес штанги';

  @override
  String get toolHintWarmup => 'Целевой рабочий вес';

  @override
  String get toolDescRm => 'Расчётный максимум на 1 повтор';

  @override
  String get toolDescBmi => 'Индекс массы тела';

  @override
  String get toolDescCal => 'Калории и БЖУ';

  @override
  String get toolDescBf => 'Процент жира в теле';

  @override
  String get toolDescPlate => 'Расчёт блинов на штангу';

  @override
  String get toolDescWarmup => 'Подводящие подходы';

  @override
  String get bmiUnderweight => 'Недовес';

  @override
  String get bmiNormal => 'Норма';

  @override
  String get bmiOverweight => 'Избыток';

  @override
  String get bmiObese => 'Ожирение';

  @override
  String get actSedentary => 'Сидячая';

  @override
  String get actLight => 'Лёгкая';

  @override
  String get actActive => 'Высокая';

  @override
  String get actModerate => 'Умеренная';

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
  String get muscleChest => 'Грудь';

  @override
  String get muscleBack => 'Спина';

  @override
  String get muscleLowerBack => 'Поясница';

  @override
  String get muscleShoulders => 'Плечи';

  @override
  String get muscleBiceps => 'Бицепс';

  @override
  String get muscleTriceps => 'Трицепс';

  @override
  String get muscleForearm => 'Предплечье';

  @override
  String get muscleTrapezius => 'Трапеция';

  @override
  String get muscleAbdomen => 'Пресс';

  @override
  String get muscleObliques => 'Косые';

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
  String get muscleQuads => 'Квадрицепс';

  @override
  String get muscleHamstrings => 'Задняя поверхность бедра';

  @override
  String get muscleGlutes => 'Ягодицы';

  @override
  String get muscleCalves => 'Икры';

  @override
  String get mgChest => 'Грудь';

  @override
  String get mgBack => 'Спина';

  @override
  String get mgLegs => 'Ноги';

  @override
  String get mgShoulders => 'Плечи';

  @override
  String get mgArms => 'Руки';

  @override
  String get mgCore => 'Кор';

  @override
  String get equipBarbell => 'Штанга';

  @override
  String get equipDumbbell => 'Гантели';

  @override
  String get equipCable => 'Блок';

  @override
  String get equipMachine => 'Тренажёр';

  @override
  String get equipBodyweight => 'Свой вес';

  @override
  String get equipWeighted => 'С отягощением';

  @override
  String get equipBand => 'Резина';

  @override
  String get equipKettlebell => 'Гиря';

  @override
  String get equipRings => 'Кольца';

  @override
  String get equipOther => 'Другое';

  @override
  String get diffBeginner => 'Новичок';

  @override
  String get diffAdvanced => 'Продвинутый';

  @override
  String get diffIntermediate => 'Средний';

  @override
  String get about => 'О ПРИЛОЖЕНИИ';

  @override
  String version(String v) {
    return 'Версия $v';
  }

  @override
  String get freeForever => 'Бесплатно навсегда';

  @override
  String get freeForeverWhy => 'Без подписок, рекламы и платных ограничений.';

  @override
  String get fullyOffline => 'Private by default';

  @override
  String get fullyOfflineWhy =>
      'No account needed. Your data stays on this phone and in your own backups. Only if you join Friends, the numbers you choose, your messages and your posts go online.';

  @override
  String get yoursToTake => 'Данные — твои';

  @override
  String get yoursToTakeWhy => 'Выгружай их в CSV когда захочешь и удали всё одним нажатием.';

  @override
  String get whatsInside => 'ЧТО ВНУТРИ';

  @override
  String exercisesInside(int n) {
    return '$n упражнений';
  }

  @override
  String get exercisesInsideWhy => 'Каждое с анимацией и пошаговой инструкцией.';

  @override
  String get calculatorsInside => '10 калькуляторов';

  @override
  String get calculatorsInsideWhy =>
      '1ПМ, блины, ИМТ, калории, жир, FFMI, разминка, вес по RPE и очки силы DOTS и Wilks — все по опубликованным формулам.';

  @override
  String get mathInside => 'Честная математика';

  @override
  String get mathInsideWhy =>
      'Объём, рекорды и серии считаются по твоим подходам. Здесь ничего не нарисовано для красоты.';

  @override
  String get aboutToolsTitle => 'Calculators';

  @override
  String get aboutToolsWhy => '1RM, plates, calories and more, each with its formula.';

  @override
  String get aboutContact => 'Contact and support';

  @override
  String get writeToMe => 'Write to me';

  @override
  String get streakCaps => 'СЕРИЯ';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'дня',
      many: 'дней',
      few: 'дня',
      one: 'день',
    );
    return '$_temp0';
  }

  @override
  String get reset => 'СБРОС';

  @override
  String get welcomeKicker => 'ДОБРО ПОЖАЛОВАТЬ В';

  @override
  String get welcomeBlurb =>
      'Lifting, running, food, sleep and mood in one place. Your data stays on your phone, and nothing costs money.';

  @override
  String get welcomeStart => 'НАЧАТЬ';

  @override
  String onbStep(int i, int n) {
    return 'ШАГ $i ИЗ $n';
  }

  @override
  String get onbNameTitle => 'Как к тебе обращаться?';

  @override
  String get onbNameHint => 'Твоё имя';

  @override
  String get onbPhotoAdd => 'Добавить фото';

  @override
  String get onbPhotoChange => 'Сменить фото';

  @override
  String get onbPhotoTitle => 'Добавь фото в профиль';

  @override
  String get onbPhotoWhy =>
      'Optional. It stays on your phone and in your own backups. You can change it any time from your profile.';

  @override
  String get onbPhotoLater => 'ПОЗЖЕ';

  @override
  String get onbNameWhy => 'Only used to greet you. It stays on your phone and in your own backups.';

  @override
  String get onbBodyTitle => 'Пара цифр';

  @override
  String get onbBodyWhy => 'Эти данные нужны калькуляторам. Их можно изменить в настройках в любой момент.';

  @override
  String get onbGoalTitle => 'Как часто ты тренируешься?';

  @override
  String get onbGoalWhy => 'От этого зависит кольцо недельной цели. Выбери реалистичное число тренировок.';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренировки в неделю',
      many: '$n тренировок в неделю',
      few: '$n тренировки в неделю',
      one: '$n тренировка в неделю',
    );
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => 'Килограммы или фунты?';

  @override
  String get next => 'ДАЛЕЕ';

  @override
  String get back => 'НАЗАД';

  @override
  String get skip2 => 'Пропустить';

  @override
  String get madeWithLoveBy => 'СДЕЛАНО С ЛЮБОВЬЮ';

  @override
  String get sourceCode => 'ИСХОДНЫЙ КОД';

  @override
  String get suggested => 'ПОДБОРКА';

  @override
  String get results => 'РЕЗУЛЬТАТЫ';

  @override
  String get noMatches => 'По этому запросу упражнений нет.';

  @override
  String get tapToEdit => 'Нажми на карандаш, чтобы исправить запись, или на корзину, чтобы удалить.';

  @override
  String get editEntry => 'Изменить';

  @override
  String get editEntryHint => 'Исправь повторы или вес в любом подходе.';

  @override
  String get removeSet => 'Убрать подход';

  @override
  String get continueWorkout => 'ПРОДОЛЖИТЬ';

  @override
  String get continueWorkoutBody =>
      'Тренировка снова станет активной, с уже отмеченными подходами. Повторное завершение сохранит её в исходный день.';

  @override
  String get addBodyWidget => 'Добавить виджет карты мышц';

  @override
  String get repsOnly => 'Только повторы';

  @override
  String get repsOnlyHint => 'Записывать это упражнение без веса.';

  @override
  String get eachSide => 'Каждая сторона';

  @override
  String get eachSideHint => 'Таймер идёт на каждую сторону, отдых начинается после обеих.';

  @override
  String get useDefaultArt => 'Вернуть стандартную картинку';

  @override
  String daysShort(int n) {
    return '$n дн.';
  }

  @override
  String get focusCard => 'Фокус на сегодня';

  @override
  String get autoAdvance => 'Переходить дальше автоматически';

  @override
  String get keepScreenOn => 'Не гасить экран во время тренировки';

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
  String get lockWorkout => 'Заблокировать экран';

  @override
  String get unlockWorkout => 'Разблокировать';

  @override
  String get holdToUnlock => 'Удерживай, чтобы разблокировать';

  @override
  String get liveChannel => 'Текущая тренировка';

  @override
  String get liveChannelWhy => 'Показывает упражнение, подход и отдых во время тренировки';

  @override
  String liveSet(int n, int total) {
    return 'Подход $n из $total';
  }

  @override
  String get liveResting => 'Отдых';

  @override
  String get liveAllDone => 'Все подходы выполнены';

  @override
  String get autoAdvanceHint => 'Переходит дальше после последнего подхода';

  @override
  String get placePlates => 'Блины и гриф';

  @override
  String get platesAll => 'Всё доступно';

  @override
  String platesOwned(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n размера',
      many: '$n размеров',
      few: '$n размера',
      one: '$n размер',
    );
    return '$_temp0';
  }

  @override
  String get platePairs => 'ПАРЫ';

  @override
  String plateAchievable(String w) {
    return 'Ближайший вес, который соберётся: $w';
  }

  @override
  String get autoWarmup => 'Начинать с разминки';

  @override
  String get autoWarmupHint => 'Добавляет разминочные подходы при открытии тренировки.';

  @override
  String get trainReminder => 'Напоминание о тренировке';

  @override
  String get trainReminderHint => 'Напомнит в это время, только в те дни, на которые стоит программа.';

  @override
  String get reminderExactTime => 'Точное время';

  @override
  String get toastSoundSetting => 'Звук уведомлений';

  @override
  String get toastSoundHint => 'Мягкий звук при каждом уведомлении';

  @override
  String get notifTrainChannel => 'Напоминание о тренировке';

  @override
  String get notifTrainChannelWhy => 'Напоминание о тренировках в запланированные дни.';

  @override
  String get notifTrainTitle => 'Пора тренироваться';

  @override
  String get notifTrainBody => 'Твоя программа ждёт.';

  @override
  String get planIntro => 'Составь мне программу тренировок, используя только упражнения из этого списка.';

  @override
  String get planFormat => 'Ответь только в JSON, вот в таком виде:';

  @override
  String get planNothing => 'Ни одного упражнения из этого файла нет в твоей библиотеке';

  @override
  String get planFailed => 'Этот файл — не программа, его не прочитать';

  @override
  String get routineGroup => 'Группа';

  @override
  String get newGroup => 'Новая группа';

  @override
  String get noGroup => 'Без группы';

  @override
  String get groupNameHint => 'Жимы / Тяги / Ноги, 5×5…';

  @override
  String get filters => 'Фильтры';

  @override
  String get setsPlannedHint => 'Выбери, сколько подходов хочешь в каждом. Тренировка откроется уже с ними.';

  @override
  String get nextTime => 'В СЛЕДУЮЩИЙ РАЗ';

  @override
  String get nextHold => 'тот же вес, пока не сделаешь все повторения';

  @override
  String get bgPhoto => 'Твоё фото';

  @override
  String get bgPhotoPick => 'Выбрать фото';

  @override
  String get bgPhotoChange => 'Поменять фото';

  @override
  String get bgPhotoRemove => 'Убрать фото';

  @override
  String get bgDim => 'НАСКОЛЬКО ТЕМНО';

  @override
  String get dimSoft => 'Слабо';

  @override
  String get dimMedium => 'Средне';

  @override
  String get dimStrong => 'Сильно';

  @override
  String get bgPhotoHint => 'Фото будет фоном. Затемнение сохранит текст читаемым.';

  @override
  String get reminderSmart => 'Умное';

  @override
  String get reminderFixed => 'В точное время';

  @override
  String get reminderSmartHint =>
      'Берёт дни и время, когда ты реально тренируешься, и молчит, если в этот день ты уже потренировался.';

  @override
  String get reminderSmartEmpty =>
      'Запиши ещё несколько тренировок, и напоминание подстроится под твой график.';

  @override
  String habitFocus(String day) {
    return 'что ты обычно тренируешь в $day';
  }

  @override
  String get duplicateRoutine => 'Дублировать программу';

  @override
  String copySuffix(String name) {
    return '$name (копия)';
  }

  @override
  String get saveAsRoutine => 'СОХРАНИТЬ КАК ПРОГРАММУ';

  @override
  String get savedAsRoutine => 'Сохранено как программа';

  @override
  String get templates => 'Готовые программы';

  @override
  String get templatesHint =>
      'Классические программы, собранные из твоей библиотеки. Потом можно поменять что угодно.';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'добавлено $n программы',
      many: 'добавлено $n программ',
      few: 'добавлено $n программы',
      one: 'добавлена $n программа',
    );
    return '$_temp0';
  }

  @override
  String get tplFullbody => 'Три дня в неделю на всё тело. С этого и начинают.';

  @override
  String get tplPpl => 'Жим, тяга и ноги. Три или шесть дней в неделю.';

  @override
  String get tplArnold => 'Грудь и спина, плечи и руки, ноги. Классический шестидневный сплит.';

  @override
  String get tplUpperlower => 'Верх и низ, четыре дня в неделю.';

  @override
  String get tplStronglifts => 'Две тренировки, пять подходов по пять, по очереди.';

  @override
  String get tplStartingstrength => 'Присед каждый раз, две чередующиеся тренировки.';

  @override
  String get tplHome => 'Только перекладина и пол.';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня',
      many: '$n дней',
      few: '$n дня',
      one: '$n день',
    );
    return '$_temp0';
  }

  @override
  String get logRpe => 'Записывать усилие (RPE)';

  @override
  String get rpeHint => '10 — больше ни одного повторения; 8 — оставалось ещё два.';

  @override
  String get superset => 'Суперсет';

  @override
  String get supersetLink => 'Связать со следующим';

  @override
  String get supersetUnlink => 'Отвязать от следующего';

  @override
  String get supersetHint => 'Между связанными упражнениями отдыха нет: сразу идёшь к следующему.';

  @override
  String get jumpSet => 'Прыжковый сет';

  @override
  String get jumpSetHint => 'Отдыхай и после каждого связанного упражнения, потом переходи к следующему.';

  @override
  String get jumpSetLink => 'Сделать прыжковым сетом';

  @override
  String get aiRoutine => 'Программа с ИИ';

  @override
  String get aiIntro =>
      'StrideLift never talks to an AI. You take your exercise list out, you paste it into whatever assistant you already use, and you bring its answer back in.';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n названий не нашлось в твоей библиотеке',
      many: '$n названий не нашлось в твоей библиотеке',
      few: '$n названия не нашлись в твоей библиотеке',
      one: '$n название не нашлось в твоей библиотеке',
    );
    return '$_temp0';
  }

  @override
  String get importApps => 'Какие приложения читает';

  @override
  String get importOtherCsv => 'Любой другой CSV с датой, упражнением, повторениями и весом';

  @override
  String get importAppsHint =>
      'Your workouts are added to what you already have. Nothing is replaced, and workouts you already imported are skipped.';

  @override
  String get importAskApp => 'Нужно другое приложение? Попроси';

  @override
  String get awardFirstStepName => 'Первый шаг';

  @override
  String get awardFirstStepLine => 'Добро пожаловать в StrideLift. Эта медаль — за счёт заведения.';

  @override
  String get awardFirstWorkoutName => 'Первая тренировка';

  @override
  String get awardFirstWorkoutLine => 'Первая записана. Она и есть самая трудная.';

  @override
  String get awardFirstRoutineName => 'Первая программа';

  @override
  String get awardFirstRoutineLine => 'Теперь есть план, к которому возвращаться.';

  @override
  String get awardFirstRecordName => 'Первый рекорд';

  @override
  String get awardFirstRecordLine => 'Ты побил свой лучший результат в упражнении.';

  @override
  String get awardStreak3Name => 'Три подряд';

  @override
  String get awardStreak3Line => 'Три дня подряд. Так всё и начинается.';

  @override
  String get awardTonne1Name => 'Одна тонна';

  @override
  String get awardTonne1Line => 'Тысяча килограммов, поднятая за все подходы.';

  @override
  String get awardSets100Name => 'Сто подходов';

  @override
  String get awardSets100Line => 'Сто подходов сделано, по одному за раз.';

  @override
  String get awardHours10Name => 'Десять часов';

  @override
  String get awardHours10Line => 'Десять часов тренировок по секундомеру.';

  @override
  String get awardWorkouts50Name => 'Пятьдесят тренировок';

  @override
  String get awardWorkouts50Line => 'Пятьдесят занятий позади.';

  @override
  String get awardHours50Name => 'Пятьдесят часов';

  @override
  String get awardHours50Line => 'Пятьдесят часов в зале.';

  @override
  String get awardsTitle => 'Медали';

  @override
  String get yearTitle => 'Твой год';

  @override
  String get yearBestMonth => 'Лучший месяц';

  @override
  String get yearMonths => 'месяцы';

  @override
  String get awardSpinHint => 'Потяни медаль, чтобы покрутить';

  @override
  String get awardUnlocked => 'Новое достижение открыто';

  @override
  String get medalNotYet => 'Not yet';

  @override
  String medalNotYetOf(String name) {
    return '$name, not yet';
  }

  @override
  String get awardNice => 'Отлично!';

  @override
  String get awardSaveImage => 'Сохранить картинку';

  @override
  String get awardSaved => 'Сохранено в галерею';

  @override
  String get awardStreak7Name => 'Семь дней';

  @override
  String get awardStreak7Line => 'Целая неделя без единого пропуска.';

  @override
  String get awardStreak30Name => 'Тридцать дней';

  @override
  String get awardStreak30Line => 'Месяц подряд. Это уже привычка.';

  @override
  String get awardWorkouts100Name => 'Сто тренировок';

  @override
  String get awardWorkouts100Line => 'Сто занятий записано от начала до конца.';

  @override
  String get awardTonnes100Name => 'Сто тонн';

  @override
  String get awardTonnes100Line => 'Всё, что ты поднял, складывается в 100 000 кг.';

  @override
  String get awardSets1000Name => 'Тысяча подходов';

  @override
  String get awardSets1000Line => 'По одному подходу за раз — и вот их тысяча.';

  @override
  String get profile => 'Профиль';

  @override
  String get editProfile => 'Изменить профиль';

  @override
  String get pickBadge => 'Значок';

  @override
  String get statWorkouts => 'Тренировки';

  @override
  String get statTrained => 'Тренировался';

  @override
  String get statSets => 'Подходы';

  @override
  String get statLifted => 'Поднято';

  @override
  String get statStreak => 'Серия';

  @override
  String get statDays => 'дней';

  @override
  String get unitHours => 'ч';

  @override
  String get unitTonnes => 'tonnes';

  @override
  String get unitDays => 'дней';

  @override
  String get snapshots => 'Фото';

  @override
  String get snapNow => 'Сделать фото';

  @override
  String get addCover => 'Поставь обложку';

  @override
  String get addTodayWidget => 'Сегодня: сделано или нет';

  @override
  String get photosCard => 'Твои фото';

  @override
  String get handleLabel => 'Имя пользователя';

  @override
  String get setupTitle => 'Заполни это, и остальная страница заполнится сама';

  @override
  String get setupHint =>
      'Каждая цифра здесь берётся из того, что ты записываешь. Никуда ничего не отправляется.';

  @override
  String get setupWorkout => 'Запиши первую тренировку';

  @override
  String get setupWeight => 'Запиши свой вес';

  @override
  String get setupMeasures => 'Сними мерки';

  @override
  String get setupPhoto => 'Сделай первое фото прогресса';

  @override
  String get progressTitle => 'Прогресс';

  @override
  String get tileVolume30 => 'Объём · 30 дн';

  @override
  String get tileAddWeight => 'Записать';

  @override
  String get heatToneTitle => 'Цвет карты';

  @override
  String get heatToneHint => 'Меняет только то, каким цветом рисуются сетка и тело.';

  @override
  String get thisWeekTitle => 'Эта неделя';

  @override
  String get momentsEmptyTitle => 'Здесь пока пусто';

  @override
  String get deletePhotoTitle => 'Удалить это фото?';

  @override
  String get deletePhotoBody => 'Уйдёт навсегда.';

  @override
  String get awardsEarned => 'Получены';

  @override
  String get awardsLocked => 'Закрыты';

  @override
  String get awardStreak100Name => 'Сто дней';

  @override
  String get awardWorkouts10Name => 'Десять тренировок';

  @override
  String get awardWorkouts10Line => 'Первые десять — те, что всё решают.';

  @override
  String get awardWorkouts365Name => 'Триста шестьдесят пять';

  @override
  String get awardWorkouts365Line => 'Тренировка на каждый день года — одна за другой.';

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
  String get awardTonnes10Name => 'Десять тонн';

  @override
  String get awardTonnes10Line => 'Десять тысяч килограммов прошли через твои руки.';

  @override
  String get awardHours100Name => 'Сто часов';

  @override
  String get awardHours100Line => 'Сто часов под штангой, с секундомером в руке.';

  @override
  String awardWonOn(String date) {
    return 'Получена $date';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'gold': 'Золотой',
      'blue': 'Синий',
      'green': 'Зелёный',
      'other': 'Значок',
    });
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return 'С $date';
  }

  @override
  String levelShort(int n) {
    return 'Уровень $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренировки до уровня $next',
      many: '$n тренировок до уровня $next',
      few: '$n тренировки до уровня $next',
      one: '$n тренировка до уровня $next',
    );
    return '$_temp0';
  }

  @override
  String heightCm(int n) {
    return '$n см';
  }

  @override
  String heatToneName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'ember': 'Тлеющий уголь',
      'green': 'Зелёный',
      'blue': 'Синий',
      'mono': 'Серый',
      'other': 'Цвет',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return 'подходов: $n';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return '$n из $goal на этой неделе';
  }

  @override
  String momentCount(int n) {
    return '$n фото';
  }

  @override
  String photosSelected(int n) {
    return 'Выбрано: $n';
  }

  @override
  String deletePhotosTitle(int n) {
    return 'Удалить фото ($n)?';
  }

  @override
  String get momentsEmptyHint =>
      'Сфотографируй зал, доску с планом или собранную штангу — всё, что хочешь запомнить. Фото останутся в телефоне, и видишь их только ты.';

  @override
  String get awardStreak100Line => 'Сто дней подряд. Это уже не мотивация, это ты.';

  @override
  String get coverLabel => 'ОБЛОЖКА';

  @override
  String get removeCover => 'Убрать обложку';

  @override
  String get startTitle => 'Начать тренировку';

  @override
  String get logTitle => 'Записать тренировку';

  @override
  String get logHint => 'Без секундомера: просто заполни, что ты сделал.';

  @override
  String get orStartFrom => 'Или начни с';

  @override
  String get pickExercisesOption => 'Выбрать упражнения';

  @override
  String get chooseFocusOption => 'Выбрать по мышцам';

  @override
  String get plannedRoutine => 'ЗАПЛАНИРОВАНО';

  @override
  String get logWorkoutAction => 'ЗАПИСАТЬ ТРЕНИРОВКУ';

  @override
  String get logging => 'ЗАПИСЬ';

  @override
  String get placesLabel => 'Мои места';

  @override
  String get undo => 'Отменить';

  @override
  String get deleteSet => 'Удалить подход';

  @override
  String get setDeleted => 'Подход удалён';

  @override
  String get removeWarmup => 'Убрать разминку';

  @override
  String get addWeightAction => 'Добавить вес';

  @override
  String get workoutOverview => 'Эта тренировка';

  @override
  String get allExercisesShort => 'Все';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total подх.';
  }

  @override
  String get nowLabel => 'Сейчас';

  @override
  String get deleteWorkout => 'Удалить тренировку';

  @override
  String get deleteWorkoutBody => 'Тренировка и все её подходы будут удалены из истории.';

  @override
  String get themeAuto => 'Авто';

  @override
  String get themeAutoHint => 'Как в системе';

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
  String get demoSizeTitle => 'Демонстрация во время тренировки';

  @override
  String get demoLarge => 'Крупно';

  @override
  String get demoSmall => 'Мелко';

  @override
  String get demoOff => 'Скрыта';

  @override
  String get demoLoopTitle => 'Анимация демо';

  @override
  String get demoLoopAlways => 'По кругу';

  @override
  String get demoLoopShort => '10 секунд';

  @override
  String get demoLoopHint =>
      'Анимация идёт около 10 секунд и останавливается в исходной позе. Нажми на неё, чтобы посмотреть снова.';

  @override
  String get alarmStyleTitle => 'Когда отдых закончится';

  @override
  String get alarmStyleLoud => 'Всегда звонить';

  @override
  String get alarmStyleQuiet => 'Учитывать беззвучный режим';

  @override
  String get alarmStyleVibrate => 'Только вибрация';

  @override
  String get alarmStyleHint =>
      '«Всегда звонить» использует громкость будильника даже в беззвучном режиме. «Учитывать беззвучный режим» использует громкость уведомлений и только вибрирует, если звук выключен.';

  @override
  String get suggestedPicks => 'Рекомендуем';

  @override
  String get moreOptions => 'Ещё варианты';

  @override
  String get suggestInWorkouts => 'Предлагать в быстрых тренировках';

  @override
  String get suggestInWorkoutsHint =>
      'Если выключить, упражнение не попадёт в подборку. Добавить его вручную всё равно можно.';

  @override
  String get onbPlaceTitle => 'Где ты тренируешься?';

  @override
  String get onbPlaceWhy =>
      'Отметь все места, где тренируешься. Предложим только то, что можно сделать в каждом.';

  @override
  String get onbPlaceGear => 'Что у тебя там есть?';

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
    return 'ДИСТАНЦИЯ ($unit)';
  }

  @override
  String get timeCol => 'ВРЕМЯ';

  @override
  String get timePerSideCol => 'ВРЕМЯ / СТОРОНА';

  @override
  String get timeMinutesTitle => 'Время (минуты)';

  @override
  String get timeSecondsTitle => 'Время (секунды)';

  @override
  String distanceTitle(String unit) {
    return 'Дистанция ($unit)';
  }

  @override
  String get holdLabel => 'Держи';

  @override
  String get stopLabel => 'Стоп';

  @override
  String startHold(String time) {
    return 'Начать · $time';
  }

  @override
  String get exerciseTypeLabel => 'Что записывать';

  @override
  String get typeReps => 'Повторы и вес';

  @override
  String get typeTime => 'Время';

  @override
  String get typeCardio => 'Дистанция и время';

  @override
  String get exerciseTypeHint =>
      'Кардио, например бег или плавание, записывается дистанцией и временем. Статика, как планка, — временем.';

  @override
  String get howToLabel => 'Техника (необязательно)';

  @override
  String get howToHint => 'Один шаг на строку';

  @override
  String get editExercise => 'Изменить упражнение';

  @override
  String get saveChanges => 'Сохранить';

  @override
  String get noStepsYet => 'Шагов пока нет. Запиши свои, чтобы не забыть, как ты это делаешь.';

  @override
  String get addSteps => 'Записать шаги';

  @override
  String get setTypeRestPause => 'Отдых-пауза';

  @override
  String get setTypeNormalInfo => 'Обычный подход. Учитывается в объёме и рекордах.';

  @override
  String get setTypeWarmupInfo => 'Лёгкие подходы для разминки. Не учитываются в объёме и рекордах.';

  @override
  String get setTypeDropInfo => 'Сразу после подхода снизь вес и продолжай без отдыха.';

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
      'Продолжай, пока не сможешь сделать ещё одно повторение с правильной техникой. Запиши, сколько повторений удалось выполнить.';

  @override
  String get setTypeRestPauseInfo => 'Отдохни 10–20 секунд после подхода и сделай ещё несколько повторений.';

  @override
  String get planFormatNotes =>
      'Используй названия упражнений точно как в списке. \"sets\", \"reps\", \"weight\" (в указанных единицах), \"rest\" в секундах и \"days\" необязательны. \"superset\": true связывает упражнение со следующим. Для нескольких недель сгруппируй тренировки внутри \"weeks\", как во втором примере.';

  @override
  String get planSets => 'Спланировать подходы';

  @override
  String get planSetsHint =>
      'Выбери тип, повторы и вес каждого подхода. Оставь вес на «Авто», чтобы начать с прошлой тренировки.';

  @override
  String get planHintReps =>
      'Выбери тип и число повторений каждого подхода. «Авто» берёт данные прошлой тренировки.';

  @override
  String get planHintTime => 'Выбери тип и время каждого подхода. «Авто» берёт данные прошлой тренировки.';

  @override
  String get planHintTimeWeight =>
      'Выбери тип, время и вес каждого подхода. «Авто» берёт данные прошлой тренировки.';

  @override
  String get planHintCardio =>
      'Выбери дистанцию и время каждого подхода. «Авто» берёт данные прошлой тренировки.';

  @override
  String get timeOnly => 'Только время';

  @override
  String get autoValue => 'Авто';

  @override
  String get clearPlan => 'Сбросить план';

  @override
  String get shareRoutine => 'Поделиться программой';

  @override
  String get shareWeek => 'Поделиться неделей';

  @override
  String get shareWeekHint => 'Все твои программы и дни, на которые они назначены.';

  @override
  String shareMessage(String name) {
    return '$name — открой файл в StrideLift, чтобы добавить.';
  }

  @override
  String get importRoutines => 'Импорт программ';

  @override
  String get importPasteHint => 'Вставь сюда программу: из StrideLift, из ответа ИИ, в формате JSON или CSV.';

  @override
  String get pasteAction => 'Вставить';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n программы',
      many: '$n программ',
      few: '$n программы',
      one: '$n программа',
    );
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => 'Применить и расписание по дням';

  @override
  String get useTheirScheduleHint => 'Дни из файла заменят то, что у тебя на них запланировано.';

  @override
  String get addToMyRoutines => 'Добавить в мои программы';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Добавлено $n программы',
      many: 'Добавлено $n программ',
      few: 'Добавлены $n программы',
      one: 'Добавлена $n программа',
    );
    return '$_temp0';
  }

  @override
  String get nothingToImport => 'Здесь нет ничего, что StrideLift может импортировать';

  @override
  String get aiStepCopy =>
      'Скопируй запрос. В нём твой список упражнений и формат, который понимает StrideLift.';

  @override
  String get aiStepAsk => 'Вставь его в любой ИИ и скажи, что нужно: дни в неделю, цель, сколько недель.';

  @override
  String get aiStepPaste => 'Вставь ответ ниже и импортируй. Никаких файлов.';

  @override
  String get copyForAi => 'Скопировать для ИИ';

  @override
  String get copiedDone => 'Скопировано';

  @override
  String get aiPasteHint => 'Вставь сюда ответ ИИ';

  @override
  String get importAction => 'Импортировать';

  @override
  String get showFormat => 'Показать формат';

  @override
  String get shareAsFile => 'Отправить файлом';

  @override
  String get recoveryTab => 'Полное восстановление';

  @override
  String recoveryOverall(int pct) {
    return 'Тело восстановлено на $pct%';
  }

  @override
  String get recoveryAllFresh => 'Всё восстановлено. Хороший день, чтобы тренировать что угодно.';

  @override
  String recoveryStill(String muscles) {
    return 'Ещё восстанавливаются: $muscles';
  }

  @override
  String get recoveryTired => 'Усталость';

  @override
  String get recoveryFresh => 'Полное восстановление';

  @override
  String get recoveryHint =>
      'Нажми на мышцу, чтобы увидеть, насколько она восстановилась. Недавние подходы влияют сильнее, а тяжёлые (по RPE) — ещё сильнее.';

  @override
  String recoveryPct(int pct) {
    return 'восстановлено на $pct%';
  }

  @override
  String readyInHours(int h) {
    return 'восстановление через ~$h ч';
  }

  @override
  String get tplAbcd => 'Четыре дня: грудь и трицепс, спина и бицепс, ноги, плечи и пресс.';

  @override
  String get tplAbcde => 'Пять дней, по группе мышц на каждый: грудь, спина, ноги, плечи, руки.';

  @override
  String get elapsedCaps => 'ПРОШЛО';

  @override
  String get tapToChange => 'Нажми, чтобы изменить';

  @override
  String get swipeToSkipHint => 'Смахни таймер в сторону, чтобы пропустить отдых.';

  @override
  String get screenLocked => 'Экран заблокирован';

  @override
  String get lockedHint => 'Нажми и удерживай отпечаток сверху, чтобы разблокировать';

  @override
  String get liveDoneSet => 'Подход готов';

  @override
  String get liveSkipRest => 'Пропустить отдых';

  @override
  String get livePause => 'Пауза';

  @override
  String get liveResume => 'Продолжить';

  @override
  String get liveNext => 'Дальше';

  @override
  String liveUpNext(String name) {
    return 'Дальше: $name';
  }

  @override
  String get stickerOpen => 'Поделиться на фото';

  @override
  String get stickerNoPhoto => 'Без фото';

  @override
  String get stickerWorkout => 'Тренировка';

  @override
  String get stickerStreak => 'Серия';

  @override
  String get stickerDate => 'Дата';

  @override
  String get stickerHint => 'Перетащи, чтобы сдвинуть, и сведи пальцы, чтобы изменить размер или повернуть';

  @override
  String get stickerSaved => 'Сохранено в галерею';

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
  String get stickerWeek => 'Эта неделя';

  @override
  String get getReady => 'Приготовься';

  @override
  String sideOfTwo(String n) {
    return 'Сторона $n из 2';
  }

  @override
  String get switchSides => 'Смени сторону';

  @override
  String get stickerGallery => 'Галерея';

  @override
  String get stickerCamera => 'Камера';

  @override
  String get shareIntroTitle => 'Поделись этой программой';

  @override
  String get shareIntroBody =>
      'Отправь её партнёру, другу или семье. Они получат небольшой файл, который открывается в StrideLift и добавляет программу одним касанием, с подходами и весами.';

  @override
  String get removedFromRoutine => 'Убрано из программы';

  @override
  String get radarTitle => 'Последние 30 дней';

  @override
  String get radarHint => 'Посмотри, каким зонам нужно больше работы';

  @override
  String get radarEmpty => 'Потренируйся несколько дней, чтобы увидеть баланс';

  @override
  String get radarBalanced => 'Пока всё сбалансировано';

  @override
  String radarFocus(String list) {
    return 'Нужно больше: $list';
  }

  @override
  String get countdownReady => 'Приготовься';

  @override
  String get countdownSkip => 'Нажми, чтобы начать сразу';

  @override
  String get countdownSetting => 'Обратный отсчёт перед стартом';

  @override
  String get effortSetting => 'Отмечать усилие';

  @override
  String get effortHint =>
      'RPE: 10 — больше ни одного повтора, 8 — оставалось два. RIR — сколько повторов оставалось в запасе. Если у подхода есть оценка, 1ПМ считается по таблице RPE.';

  @override
  String get rirHint => '0 — больше ни одного повтора, 2 — оставалось два.';

  @override
  String get addWeekWidget => 'Добавить виджет недели';

  @override
  String get gamificationSetting => 'Медали и уровни';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n повтора',
      many: '$n повторов',
      few: '$n повтора',
      one: '$n повтор',
    );
    return '$_temp0';
  }

  @override
  String get prBestSet => 'Лучший подход';

  @override
  String get weekStartSetting => 'Неделя начинается с';

  @override
  String get streakByGoalSetting => 'Streak by weekly goal';

  @override
  String get stepOutOfWorkout => 'Пауза и выход';

  @override
  String get saveToRoutine => 'СОХРАНИТЬ ИЗМЕНЕНИЯ В ПРОГРАММЕ';

  @override
  String get routineUpdated => 'Программа обновлена';

  @override
  String saveChangesTitle(String name) {
    return 'Сохранить изменения в $name?';
  }

  @override
  String get saveChangesBody => 'В следующий раз, когда ты её начнёшь, в программе будут эти изменения.';

  @override
  String get routineOrderChanged => 'Новый порядок упражнений';

  @override
  String get mineOnly => 'Созданные тобой';

  @override
  String createNamed(String name) {
    return 'Нет в списке? Создать «$name»';
  }

  @override
  String get orStartWith => 'Или начни с';

  @override
  String get warmupFocus => 'Разминка';

  @override
  String get warmupFocusHint => 'Подвижность и активация, с инвентарём или без';

  @override
  String get cardioFocus => 'Кардио';

  @override
  String get cardioPickHint => 'Tap what you want to do today, one or more.';

  @override
  String get cardioFocusHint => 'Бег, велосипед, гребля или скакалка — по дистанции и времени';

  @override
  String get homeRecommended => 'Рекомендации на главной';

  @override
  String get homeRoutines => 'Программы на главной';

  @override
  String get homeRoutinesHint => 'Твои тренировки, сначала новые';

  @override
  String get homeWeekStats => 'Эта неделя на главной';

  @override
  String get homeWeekStatsHint => 'Объём, подходы и рекорды за неделю';

  @override
  String get stepsSetting => 'Шаги из Health Connect';

  @override
  String get stepsSettingHint => 'Шаги за сегодня на Главной';

  @override
  String get stepsToday => 'Шаги сегодня';

  @override
  String stepsOfGoal(String goal) {
    return 'из $goal';
  }

  @override
  String stepsTodayCount(String count) {
    return 'Сегодня шагов: $count';
  }

  @override
  String get stepsGoal => 'Дневная цель по шагам';

  @override
  String get stepsNoAccess => 'Нет доступа к шагам';

  @override
  String get stepsGrant => 'Нажми, чтобы разрешить в Health Connect';

  @override
  String get stepsInfoRead =>
      'Читает только число шагов. Больше ничего не читает и ничего не пишет в Health Connect.';

  @override
  String get stepsInfoLocal => 'Your steps stay on your phone and in your own backups.';

  @override
  String get stepsInfoOff => 'Можно отключить в любой момент в Настройках или в Health Connect.';

  @override
  String get stepsManage => 'Управлять разрешением';

  @override
  String get routineDoneToday => 'На сегодня всё · отличная работа';

  @override
  String get trainAgain => 'Тренироваться ещё';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня назад',
      many: '$n дней назад',
      few: '$n дня назад',
      one: '$n день назад',
      zero: 'Сделано сегодня',
    );
    return '$_temp0';
  }

  @override
  String get archivedFilter => 'Архив';

  @override
  String get archiveExercise => 'Архивировать упражнение';

  @override
  String get restoreExercise => 'Восстановить';

  @override
  String get archivedToast => 'Упражнение в архиве';

  @override
  String get archivedToastHint => 'Оно в разделе Упражнения › Архив';

  @override
  String get archivedBanner => 'В архиве. Не показывается в списках и подсказках; история сохраняется.';

  @override
  String get videoMarksHint =>
      'Поставь видео на паузу на нужном шаге и нажми на булавку, чтобы в следующий раз перейти к этому моменту.';

  @override
  String get videoMarkHere => 'Отметить этот шаг здесь';

  @override
  String get sectionGeneral => 'Общие';

  @override
  String get sectionTraining => 'Тренировка';

  @override
  String get sectionAlerts => 'Напоминания и сигнал';

  @override
  String get sectionHome => 'Главная';

  @override
  String get sectionWidgets => 'Виджеты';

  @override
  String get sectionData => 'Данные и резервная копия';

  @override
  String get multiPlanSetting => 'Несколько программ в день';

  @override
  String get multiPlanHint => 'Отметь все программы на этот день. Они идут в порядке добавления.';

  @override
  String routineOfDay(int n, int total) {
    return '$n из $total сегодня';
  }

  @override
  String get nextToday => 'Далее сегодня';

  @override
  String get planAboutMe => 'Обо мне:';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex, $age лет, рост $height, вес $weight.';
  }

  @override
  String planDays(int n) {
    return 'Хочу тренироваться $n дней в неделю.';
  }

  @override
  String get planNoHistory =>
      'Тренировок пока нет: считай меня новичком и будь осторожен с объёмом и весами.';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренировки за последние 30 дней.',
      many: '$n тренировок за последние 30 дней.',
      few: '$n тренировки за последние 30 дней.',
      one: '$n тренировка за последние 30 дней.',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => 'Лучшие недавние подходы';

  @override
  String get planAskFirst =>
      'Если ты не знаешь мою цель (сила, мышцы, сжигание жира или общая форма) или сколько может длиться тренировка, сначала спроси меня одним коротким сообщением. Потом отвечай только JSON.';

  @override
  String get backToTop => 'Наверх';

  @override
  String get deleteExerciseTitle => 'Удалить это упражнение?';

  @override
  String deleteExerciseBody(String name) {
    return '«$name» будет удалено из библиотеки и программ. Прошлые подходы сохранятся.';
  }

  @override
  String get exportForStravaHint =>
      'Загрузи файл в браузере на strava.com/upload/select (приложение Strava не импортирует файлы). Он появится как силовая тренировка с твоими подходами.';

  @override
  String get manualStartTime => 'Время начала';

  @override
  String get manualDuration => 'Длительность';

  @override
  String get manualDurationUnset => 'Указать длительность';

  @override
  String get stravaRow => 'Экспорт в Strava (бета)';

  @override
  String get stravaBeta => 'БЕТА';

  @override
  String get stravaIntro =>
      'Выбери тренировку для Strava. Ты получишь файл .fit: загрузи его в браузере на strava.com/upload/select, и он появится как силовая тренировка с подходами.';

  @override
  String shareTo(String app) {
    return 'Share to $app';
  }

  @override
  String get shareMore => 'More';

  @override
  String get shareFeed => 'My feed';

  @override
  String get stravaEmpty => 'Пока нет тренировок для экспорта.';

  @override
  String get tapToPause => 'Нажми для паузы';

  @override
  String get holdPausedHint => 'Пауза · нажми, чтобы продолжить';

  @override
  String get finishHoldNow => 'Завершить подход сейчас';

  @override
  String get barWeightExercise => 'Вес грифа или платформы';

  @override
  String get barWeightHint => 'Используется калькулятором блинов';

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
  String get barWeightCustom => 'Свой · нажми, чтобы сбросить';

  @override
  String get groupRename => 'Переименовать группу';

  @override
  String get groupUngroup => 'Убрать группу, оставить программы';

  @override
  String get groupDeleteAll => 'Удалить группу и программы';

  @override
  String groupDeleteTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String groupDeleteBody(String count) {
    return 'Будут удалены: $count. История тренировок сохранится.';
  }

  @override
  String get tplRr =>
      'Классика r/bodyweightfitness: всё тело три дня в неделю. Переходи на следующую ступень, когда станет легко.';

  @override
  String get levelUpKicker => 'СЛЕДУЮЩИЙ ШАГ';

  @override
  String levelUpBody(int reps, String name) {
    return '3×$reps в «$name» две тренировки подряд. Готов к следующему шагу?';
  }

  @override
  String levelUpSwap(String routine) {
    return 'Заменить в «$routine»';
  }

  @override
  String get levelUpSee => 'Как выполнять';

  @override
  String get levelUpLater => 'Не сейчас';

  @override
  String get levelUpStay => 'Оставить это';

  @override
  String levelUpSwapped(String name, String routine) {
    return '«$name» теперь в «$routine»';
  }

  @override
  String get levelUpStayed => 'Больше не предлагать усложнение для этого';

  @override
  String get levelHintsSetting => 'Предлагать следующий шаг';

  @override
  String get heatmapLabelsSetting => 'Дни и месяцы на карте активности';

  @override
  String get rmPercent => 'ПРОЦЕНТ';

  @override
  String rmAtPercent(String pct) {
    return '$pct от твоего максимума';
  }

  @override
  String get copyWorkout => 'Скопировать текстом';

  @override
  String get goalSet => 'Поставить цель';

  @override
  String get goalTargetReps => 'ЦЕЛЕВЫЕ ПОВТОРЫ';

  @override
  String goalToGo(String value) {
    return 'Осталось $value';
  }

  @override
  String get goalReached => 'Цель достигнута';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Осталось $n дня',
      many: 'Осталось $n дней',
      few: 'Осталось $n дня',
      one: 'Остался $n день',
    );
    return '$_temp0';
  }

  @override
  String get goalOverdue => 'Срок прошёл';

  @override
  String get goalDeadline => 'СРОК';

  @override
  String get goalNoDeadline => 'Без срока';

  @override
  String get goalRemove => 'Убрать цель';

  @override
  String get exerciseNameMissing => 'Дай название';

  @override
  String get aliasesLabel => 'Другие названия (необязательно)';

  @override
  String get aliasesHint => 'Другие названия через запятую';

  @override
  String alsoCalled(String names) {
    return 'Ещё: $names';
  }

  @override
  String get addToRoutine => 'Добавить в программу';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'В $n программы',
      many: 'В $n программах',
      few: 'В $n программах',
      one: 'В $n программе',
      zero: 'Пока ни в одной программе',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => 'Уже есть';

  @override
  String get restInRoutine => 'Отдых в этой программе';

  @override
  String get restInRoutineHint => 'Как у упражнения';

  @override
  String get restInRoutineReset => 'Только здесь · нажми, чтобы сбросить';

  @override
  String get swapExercise => 'Заменить упражнение';

  @override
  String get swapShort => 'Заменить';

  @override
  String swapHint(String name) {
    return 'Вместо «$name», только сегодня. В конце можно оставить его в программе.';
  }

  @override
  String get swapKeepsDone => 'Сделанные подходы останутся; новое продолжит оставшиеся.';

  @override
  String swapSameMuscle(String muscle) {
    return 'Та же мышца · $muscle';
  }

  @override
  String get swapDoneBefore => 'Уже делали';

  @override
  String get multiPlanSettingHint => 'Больше одной программы в один день недели';

  @override
  String get levelHintsHint => 'Предлагает более сложный вариант';

  @override
  String get focusCardHint => 'Программа на сегодня — вверху главного экрана';

  @override
  String get gamificationHint => 'Медали, уровень и празднование';

  @override
  String get exerciseSettings => 'Настройки упражнения';

  @override
  String get exerciseSettingsHint => 'Отдых, прогрессия, разминка и другое';

  @override
  String get appIcon => 'Значок приложения';

  @override
  String get appIconHint => 'Как StrideLift выглядит на главном экране';

  @override
  String get appIconColors => 'Цвета';

  @override
  String get appIconDesigns => 'Дизайны';

  @override
  String get appIconNote => 'Главному экрану может понадобиться несколько секунд, чтобы показать изменение.';

  @override
  String get appIconDefault => 'Оригинал';

  @override
  String get appIconLight => 'Светлый';

  @override
  String get appIconSand => 'Песок';

  @override
  String get appIconGraphite => 'Графит';

  @override
  String get appIconSage => 'Шалфей';

  @override
  String get appIconNight => 'Ночь';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => 'Медаль';

  @override
  String get appIconGlass => 'Стекло';

  @override
  String get appIconStopwatch => 'Секундомер';

  @override
  String get appIconMarble => 'Мрамор';

  @override
  String get nfcRow => 'NFC-метка';

  @override
  String get nfcRowHint => 'Поднесите телефон и увидите тренировку на сегодня';

  @override
  String get nfcTitle => 'NFC-метка';

  @override
  String get nfcSubtitle => 'Одна метка на всю неделю';

  @override
  String get nfcPoint1 => 'Сегодняшняя тренировка готова';

  @override
  String get nfcPoint1Body =>
      'Поднесите телефон, и откроется программа на сегодня с упражнениями. Начинаете, когда будете готовы.';

  @override
  String get nfcPoint2 => 'В день отдыха она подскажет';

  @override
  String get nfcPoint2Body =>
      'Если сегодня день отдыха, вы это увидите, и всё равно сможете потренироваться.';

  @override
  String get nfcPoint3 => 'Записывается один раз';

  @override
  String get nfcPoint3Body =>
      'Меняйте план когда угодно: метка всегда открывает то, что запланировано на этот день.';

  @override
  String get nfcUse => 'Использовать метку';

  @override
  String get nfcUseHint => 'Если выключено, метка ничего не делает';

  @override
  String get nfcWrite => 'Записать метку';

  @override
  String get nfcOn => 'Вкл.';

  @override
  String get nfcOff => 'Выкл.';

  @override
  String get todayRestBody => 'Отдых тоже часть плана. Мышцы растут, пока вы восстанавливаетесь.';

  @override
  String get todayNotNow => 'Не сейчас';

  @override
  String get nfcWaitTitle => 'Поднесите метку к телефону';

  @override
  String get nfcWaitBody =>
      'Приложите её к задней стороне телефона, рядом с камерой, пока он не завибрирует.';

  @override
  String get nfcTip =>
      'Подойдёт любая метка NTAG213, 215 или 216. Они самые распространённые и стоят очень мало.';

  @override
  String get nfcDoneTitle => 'Метка готова';

  @override
  String get nfcDoneBody => 'Приклейте её там, где увидите, когда придёте: на сумку, бутылку или шкафчик.';

  @override
  String get nfcOffTitle => 'NFC выключен';

  @override
  String get nfcOffBody => 'Включите NFC в настройках телефона, чтобы записать метку.';

  @override
  String get nfcOpenSettings => 'Открыть настройки';

  @override
  String get nfcFailTitle => 'Не удалось записать';

  @override
  String get nfcErrLocked => 'Эта метка заблокирована, на неё нельзя записать.';

  @override
  String get nfcErrSmall => 'Не помещается на эту метку. Используйте NTAG213 или больше.';

  @override
  String get nfcErrLost => 'Метка сдвинулась раньше времени. Держите её неподвижно и попробуйте ещё раз.';

  @override
  String get nfcErrUnsupported => 'Эта метка не поддерживается. Используйте NTAG213, 215 или 216.';

  @override
  String get nfcRetry => 'Попробовать ещё раз';

  @override
  String get raceTitle => 'Против прошлой тренировки';

  @override
  String raceSince(String date) {
    return 'По сравнению с $date';
  }

  @override
  String get raceAhead => 'Вы впереди';

  @override
  String get raceBehind => 'Ещё догоняете';

  @override
  String get raceEven => 'Ноздря в ноздрю';

  @override
  String get raceToday => 'Сегодня';

  @override
  String get raceThen => 'Тогда';

  @override
  String get raceHint =>
      'Сравниваются только одинаковые подходы: если вы сделали 2, то с вашими первыми 2 в тот день.';

  @override
  String get placeActiveNow => 'Ты здесь';

  @override
  String get placeTapToUse => 'нажми, чтобы тренироваться здесь';

  @override
  String get intervalDays => 'дней';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target дн.';
  }

  @override
  String get toolNameRpe => 'Вес по RPE';

  @override
  String get toolTitleRpe => 'Вес по RPE';

  @override
  String get toolDescRpe => 'Какой вес взять под нужное усилие';

  @override
  String get toolNameDots => 'Уровень силы';

  @override
  String get toolTitleDots => 'Уровень силы (DOTS)';

  @override
  String get toolDescDots => 'Твоя сила относительно веса тела';

  @override
  String rpeResultHint(int reps, String rpe) {
    return 'На $reps повт. при RPE $rpe';
  }

  @override
  String get rpeYourSet => 'Подход, который ты только что сделал';

  @override
  String get rpeGoal => 'Что хочешь сделать';

  @override
  String rpeOneRmLine(String value) {
    return 'Расчётный 1ПМ: $value';
  }

  @override
  String get rpeExplain => 'RPE 10 — больше ни одного повтора; 8 — оставалось два.';

  @override
  String get dotsBestLifts => 'Твои лучшие результаты';

  @override
  String get dotsSquat => 'ПРИСЕД';

  @override
  String get dotsBench => 'ЖИМ ЛЁЖА';

  @override
  String get dotsDeadlift => 'СТАНОВАЯ ТЯГА';

  @override
  String dotsTotalLine(String value) {
    return 'Сумма: $value';
  }

  @override
  String get dotsExplain =>
      'Сравнивает твою силу с силой других людей независимо от их веса. Используй лучший результат на одно повторение или расчётный 1ПМ.';

  @override
  String get dotsLevel0 => 'Новичок';

  @override
  String get dotsLevel1 => 'Средний';

  @override
  String get dotsLevel2 => 'Продвинутый';

  @override
  String get dotsLevel3 => 'Очень продвинутый';

  @override
  String get dotsLevel4 => 'Элита';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Очки Wilks';

  @override
  String get toolDescWilks => 'Классическая оценка в пауэрлифтинге';

  @override
  String get wilksExplain =>
      'Классическая формула пауэрлифтинга. В 2020 её заменила DOTS, но многие соревнования и рейтинги всё ещё её используют.';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => 'Индекс безжировой массы';

  @override
  String get toolDescFfmi => 'Сколько мышц для твоего роста';

  @override
  String get ffmiBodyFat => 'ПРОЦЕНТ ЖИРА';

  @override
  String ffmiLeanLine(String value) {
    return 'Безжировая масса: $value';
  }

  @override
  String get ffmiExplain =>
      'Как ИМТ, но без жира: учитывается только безжировая масса. С поправкой на рост, чтобы честно сравнивать высоких и невысоких.';

  @override
  String get ffmiLevel0 => 'Ниже среднего';

  @override
  String get ffmiLevel1 => 'Средний';

  @override
  String get ffmiLevel2 => 'Выше среднего';

  @override
  String get ffmiLevel3 => 'Отличный';

  @override
  String get ffmiLevel4 => 'Исключительный';

  @override
  String get rpeEffortLabel => 'Усилие (RPE)';

  @override
  String get restRowHint => 'Между подходами, если у упражнения нет своего';

  @override
  String get effortRowHint => 'Отмечайте RPE или RIR в каждом подходе';

  @override
  String get countdownHint => '3, 2, 1 перед первым подходом';

  @override
  String get keepScreenOnHint => 'Экран не гаснет во время тренировки';

  @override
  String get librePodsHrmSetting => 'Control AirPods heart rate with LibrePods';

  @override
  String get librePodsHrmHint =>
      'Starts heart rate on your AirPods Pro 3 with the workout, shows it live and stops it at the end';

  @override
  String get librePodsHrmMissing => 'LibrePods isn\'t installed, so this does nothing yet';

  @override
  String get demoSizeRowHint => 'Рисунок упражнения во время тренировки';

  @override
  String get demoLoopRowHint => 'Повторяется анимация или останавливается';

  @override
  String get trainReminderRowHint => 'Напоминание в дни тренировок';

  @override
  String get alarmSoundRowHint => 'Что звучит в конце отдыха';

  @override
  String get alarmStyleRowHint => 'Звонит ли в беззвучном режиме';

  @override
  String get recommendedRowHint => 'Упражнения, которые мы предлагаем на главной';

  @override
  String get weightStepSetting => 'Шаг веса';

  @override
  String get weightStepHint => 'Сколько добавляют кнопки − и +';

  @override
  String get prBestWorkout => 'Лучшая тренировка';

  @override
  String get mergeExercise => 'Объединить';

  @override
  String mergeExerciseInto(String name) {
    return 'Объединить $name с…';
  }

  @override
  String get mergeExerciseTitle => 'Объединить упражнения?';

  @override
  String mergeExerciseBody(String from, String to) {
    return 'Вся история «$from» перейдёт в «$to». «$from» останется в библиотеке. Это нельзя отменить.';
  }

  @override
  String get mergedToast => 'История объединена';

  @override
  String get nutrition => 'Питание';

  @override
  String get nutritionHomeEmpty => 'Вода, белок и калории';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · $protein г белка';
  }

  @override
  String get nutritionToday => 'Сегодня';

  @override
  String get nutritionYesterday => 'Вчера';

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
  String get nutritionGoals => 'Цели на день';

  @override
  String get kcalLabel => 'КАЛОРИИ';

  @override
  String get kcalOver => 'сверх';

  @override
  String get waterLabel => 'ВОДА';

  @override
  String get waterDone => 'Цель достигнута';

  @override
  String get waterCustom => 'Другое количество';

  @override
  String get glassSize => 'Размер стакана';

  @override
  String get supplementsLabel => 'ДОБАВКИ';

  @override
  String get suppDoctor => 'From my doctor, such as iron';

  @override
  String get supplementsEmpty => 'Нажми, чтобы добавить, или + для своей.';

  @override
  String get supplementsOwn => 'If you take something regularly, you can add it here.';

  @override
  String get addSupplement => 'Новая добавка';

  @override
  String get supplementNameHint => 'Креатин, витамин D…';

  @override
  String removeSupplementTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get removeSupplementBody => 'Дни, когда ты её отмечал, удалятся вместе с ней.';

  @override
  String get suppCreatine => 'Креатин';

  @override
  String get suppVitaminD => 'Витамин D';

  @override
  String get suppOmega3 => 'Омега-3';

  @override
  String get suppMagnesium => 'Магний';

  @override
  String get suppMultivitamin => 'Мультивитамины';

  @override
  String get suppCaffeine => 'Кофеин';

  @override
  String get myFoods => 'Мои продукты';

  @override
  String get newFood => 'Новый продукт';

  @override
  String get editFood => 'Изменить продукт';

  @override
  String get foodNameHint => 'Протеин, овсянка, хлеб…';

  @override
  String get servingLabel => 'ПОРЦИЯ';

  @override
  String get servingHint => '1 мерная ложка · 30 г';

  @override
  String get perServing => 'НА ПОРЦИЮ';

  @override
  String get servingsLabel => 'Порции';

  @override
  String get foodPhotoHint => 'На однотонном фоне превращается в стикер.';

  @override
  String get cutoutWorking => 'Вырезаем…';

  @override
  String get cutoutTry => 'Вырезать';

  @override
  String get cutoutKeep => 'Всё фото';

  @override
  String deleteFoodTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get deleteFoodBody => 'Исчезнет из твоих продуктов. Уже записанное останется.';

  @override
  String get mealBreakfast => 'Завтрак';

  @override
  String get mealLunch => 'Обед';

  @override
  String get mealDinner => 'Ужин';

  @override
  String get mealSnacks => 'Перекусы';

  @override
  String get nothingLogged => 'Пока ничего не записано.';

  @override
  String addToMeal(String meal) {
    return 'Добавить: $meal';
  }

  @override
  String get quickAdd => 'Быстро добавить';

  @override
  String get quickAddHint => 'Только цифры, без сохранения продукта.';

  @override
  String get quickAddName => 'Что это было? (необязательно)';

  @override
  String get logFood => 'Добавить';

  @override
  String loggedToast(String meal) {
    return 'Добавлено: $meal';
  }

  @override
  String get entryRemoved => 'Удалено';

  @override
  String get goalsFromProfile => 'Рассчитать по профилю';

  @override
  String get goalsFromPlan => 'Use the numbers of My plan';

  @override
  String get goalsFromProfileHint => 'Калории из профиля, 1,8 г белка и 35 мл воды на кг веса.';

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
  String get kcalEaten => 'Съедено';

  @override
  String get kcalRemaining => 'Осталось';

  @override
  String waterTapHint(String amount) {
    return 'Нажми на стакан: + $amount';
  }

  @override
  String get shakeEmpty => 'Нажми, чтобы выбрать коктейль';

  @override
  String shakeTapHint(String name) {
    return 'Нажми: + $name';
  }

  @override
  String get shakePick => 'Твой коктейль';

  @override
  String get shakePickHint => 'Нажми на шейкер — и коктейль сразу запишется.';

  @override
  String get proteinLetter => 'Б';

  @override
  String get carbsLetter => 'У';

  @override
  String get fatLetter => 'Ж';

  @override
  String get addBurnedLabel => 'Учитывать сожжённые калории';

  @override
  String get addBurnedHint =>
      'Твоя цель уже учитывает обычную активность. Включай только при сидячем уровне активности: к цели добавятся калории, сожжённые на тренировках сверх расхода в покое.';

  @override
  String get amountLabel => 'Количество';

  @override
  String amountIn(String unit) {
    return 'Количество ($unit)';
  }

  @override
  String get bodyweightLabel => 'Вес';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скопировано $count продукта',
      many: 'Скопировано $count продуктов',
      few: 'Скопированы $count продукта',
      one: 'Скопирован $count продукт',
    );
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => 'Уже записанное останется как есть.';

  @override
  String get fiberLabel => 'Клетчатка';

  @override
  String get sugarLabel => 'Сахар';

  @override
  String get sodiumLabel => 'Натрий';

  @override
  String get foodDatabase => 'База продуктов';

  @override
  String get kcalBurned => 'Сожжено';

  @override
  String get mealOptions => 'Параметры приёма пищи';

  @override
  String get moreNutrients => 'Клетчатка, сахар и натрий';

  @override
  String ofGoal(String goal, String unit) {
    return 'из $goal $unit';
  }

  @override
  String per100(String unit) {
    return 'на 100 $unit';
  }

  @override
  String get perServingShort => 'на порцию';

  @override
  String get foodCategory => 'КАТЕГОРИЯ';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count штуки',
      many: '$count штук',
      few: '$count штуки',
      one: '$count штука',
    );
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ломтика',
      many: '$count ломтиков',
      few: '$count ломтика',
      one: '$count ломтик',
    );
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мерной ложки',
      many: '$count мерных ложек',
      few: '$count мерные ложки',
      one: '$count мерная ложка',
    );
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    return '$count ст. л.';
  }

  @override
  String portionTsp(int count) {
    return '$count ч. л.';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count чашки',
      many: '$count чашек',
      few: '$count чашки',
      one: '$count чашка',
    );
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count стакана',
      many: '$count стаканов',
      few: '$count стакана',
      one: '$count стакан',
    );
    return '$_temp0';
  }

  @override
  String get recentFoods => 'Недавние';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count продукта',
      many: '$count продуктов',
      few: '$count продукта',
      one: '$count продукт',
    );
    return '$_temp0';
  }

  @override
  String get renameLabel => 'Переименовать';

  @override
  String get repeatFrom => 'Повторить из';

  @override
  String get repeatNone => 'В другие дни для этого приёма пищи ещё ничего нет.';

  @override
  String get restDayGoals => 'Другие цели в дни отдыха';

  @override
  String get trainingDays => 'Дни тренировок';

  @override
  String get restDays => 'Дни отдыха';

  @override
  String get trainingDay => 'День тренировки';

  @override
  String get saveAsMeal => 'Сохранить как приём пищи';

  @override
  String get savedMealNameHint => 'напр. Обычный завтрак';

  @override
  String get savedMealToast => 'Сохранено';

  @override
  String get savedMeals => 'Сохранённые приёмы пищи';

  @override
  String get searchFoodsHint => 'Поиск продуктов';

  @override
  String get searchFoodsEmpty => 'Ищи среди более чем 500 продуктов с фото или добавь свои.';

  @override
  String searchFoodsNone(String query) {
    return 'По запросу «$query» ничего. Создай его как свой продукт.';
  }

  @override
  String get servingWeight => 'ГРАММЫ';

  @override
  String get weekAverage => 'Эта неделя';

  @override
  String get weekAvgEnergy => 'В среднем в день';

  @override
  String get weekAvgProtein => 'Белок в день';

  @override
  String get weekEnergyOnTarget => 'Цель по калориям';

  @override
  String get weekProteinOnTarget => 'Цель по белку';

  @override
  String weekProteinAvg(int grams) {
    return '$grams г белка в день';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return 'Цель достигнута в $met из $days дн.';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Записано $count дня',
      many: 'Записано $count дней',
      few: 'Записаны $count дня',
      one: 'Записан $count день',
    );
    return '$_temp0';
  }

  @override
  String get weekNoData => 'Пока ничего не записано';

  @override
  String get weekOnTargetHint =>
      'Цель достигнута, если калории в пределах ±10% от цели, а белок — не меньше 90% от цели.';

  @override
  String get weightGoalLabel => 'Целевой вес';

  @override
  String weightGoalTitle(String unit) {
    return 'Целевой вес ($unit)';
  }

  @override
  String weightGoalLine(String weight) {
    return 'Цель $weight';
  }

  @override
  String get weightGoalNone => 'Удерживай, чтобы задать цель';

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
  String get weightGoalReached => 'Цель достигнута';

  @override
  String weightToLose(String weight) {
    return 'Сбросить ещё $weight';
  }

  @override
  String weightToGain(String weight) {
    return 'Набрать ещё $weight';
  }

  @override
  String get aminoHis => 'гистидин';

  @override
  String get aminoIle => 'изолейцин';

  @override
  String get aminoLeu => 'лейцин';

  @override
  String get aminoLys => 'лизин';

  @override
  String get aminoSaa => 'метионин';

  @override
  String get aminoAaa => 'фенилаланин';

  @override
  String get aminoThr => 'треонин';

  @override
  String get aminoTrp => 'триптофан';

  @override
  String get aminoVal => 'валин';

  @override
  String get animalProtein => 'Животный белок';

  @override
  String get proteinQuality => 'Качество белка';

  @override
  String get qualityComplete => 'Полноценный';

  @override
  String get qualityAlmost => 'Почти полноценный';

  @override
  String get qualityIncomplete => 'Неполноценный';

  @override
  String get qualityNoData => 'Данных пока нет';

  @override
  String get qualityNoDataHint => 'Записывай продукты из базы, чтобы видеть свои аминокислоты.';

  @override
  String get qualityAllCovered => 'Все девять незаменимых аминокислот — в достаточном количестве.';

  @override
  String qualityLimiting(String amino) {
    return 'Недостаточно: $amino. Добавь продукты, богатые этой аминокислотой.';
  }

  @override
  String qualityCoverage(int pct) {
    return 'Посчитано по $pct % белка: в своих продуктах нет данных об аминокислотах.';
  }

  @override
  String get fatTypes => 'Виды жиров';

  @override
  String get fatSaturated => 'Насыщенные';

  @override
  String get fatMono => 'Мононенас.';

  @override
  String get fatPoly => 'Полиненас.';

  @override
  String satLimitLine(String grams, int limit) {
    return 'Насыщенные $grams г из макс. $limit г (10 % калорий)';
  }

  @override
  String get sugarSodium => 'Сахар и натрий';

  @override
  String get shakeCard => 'Протеиновый коктейль';

  @override
  String get mealOther => 'Приём пищи';

  @override
  String get mealAdd => 'Добавить приём пищи';

  @override
  String get mealAddHint => 'напр. Перед тренировкой';

  @override
  String get mealsOfDay => 'Приёмы пищи за день';

  @override
  String get mealsHint => 'Создавай сколько хочешь. При удалении его записи переходят в тот, что выше.';

  @override
  String get trackersTitle => 'Настроить';

  @override
  String get trackersHint => 'Оставь только то, что хочешь отслеживать.';

  @override
  String get trackersDaily => 'Итоги дня';

  @override
  String get trackersDetail => 'Подробно';

  @override
  String get trackersCards => 'Карточки';

  @override
  String get prepTitle => 'Заготовки';

  @override
  String get prepNewShort => 'Новая заготовка';

  @override
  String get prepNew => 'Новая заготовка';

  @override
  String get prepEdit => 'Изменить заготовку';

  @override
  String get prepHint => 'Запиши всю кастрюлю один раз и ешь понемногу.';

  @override
  String get prepEmpty =>
      'Приготовил на несколько дней? Запиши один раз, а потом просто укажи, сколько съел от остатка.';

  @override
  String get prepNameHint => 'напр. Курица с рисом';

  @override
  String get prepDefaultName => 'Заготовка';

  @override
  String get prepIngredients => 'Ингредиенты';

  @override
  String get prepAddIngredient => 'Добавить ингредиент';

  @override
  String get prepCookedWeight => 'ВЕС ГОТОВОГО';

  @override
  String prepCookedHint(String grams) {
    return 'Взвесь кастрюлю после готовки для точных цифр. Пусто = общий сырой вес ($grams г).';
  }

  @override
  String get prepNeedWeight => 'Укажи вес готового: у некоторых ингредиентов нет граммов.';

  @override
  String prepLeftOf(String left, String total) {
    return 'Осталось $left из $total';
  }

  @override
  String get prepOfWhatsLeft => '% от остатка';

  @override
  String get prepAll => 'Всё';

  @override
  String prepLogAmount(String grams) {
    return 'Записать $grams';
  }

  @override
  String get prepWeighLeft => 'Взвесить остаток';

  @override
  String get prepFinished => 'Эта заготовка закончилась.';

  @override
  String get approxValues => 'Приблизительно';

  @override
  String get editValues => 'Изменить значения';

  @override
  String get editValuesHint =>
      'Меняет только эту запись. Чтобы исправить продукт на будущее, измени его в «Мои продукты».';

  @override
  String get editLibraryHint => 'Сохранится как твой продукт, с тем же фото';

  @override
  String per100Line(String energy, String unit) {
    return '$energy на 100 $unit';
  }

  @override
  String get rawLabel => 'Сырой';

  @override
  String get cookedLabel => 'Готовый';

  @override
  String get rawHint => 'Вес до готовки';

  @override
  String cookedHint(String factor) {
    return 'Вес после готовки (×$factor от сырого)';
  }

  @override
  String get servingsUnit => 'порций';

  @override
  String logAmount(String energy) {
    return 'Записать · $energy';
  }

  @override
  String get catFruit => 'Фрукты';

  @override
  String get catVeg => 'Овощи';

  @override
  String get catMeat => 'Мясо';

  @override
  String get catFish => 'Рыба';

  @override
  String get catEgg => 'Яйца';

  @override
  String get catDairy => 'Молочное';

  @override
  String get catGrain => 'Крупы';

  @override
  String get catBakery => 'Выпечка';

  @override
  String get catLegume => 'Бобовые';

  @override
  String get catNut => 'Орехи';

  @override
  String get catOil => 'Масла';

  @override
  String get catPantry => 'Бакалея';

  @override
  String get catDrink => 'Напитки';

  @override
  String get catSauce => 'Соусы';

  @override
  String get catSpice => 'Специи';

  @override
  String get searchFoodsPrompt => 'Что ты съел?';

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
      'Найди продукт или сфотографируй свой: здесь появятся те, что ты записываешь чаще всего.';

  @override
  String get repeatEntry => 'Повторить';

  @override
  String get notifSuppChannel => 'Добавки';

  @override
  String get notifSuppChannelWhy => 'Ежедневное напоминание о добавках';

  @override
  String get energySplit => 'Откуда калории';

  @override
  String get typicalServing => 'Обычная порция';

  @override
  String cookedYieldLine(String factor) {
    return 'Вес после готовки: $factor× от сырого';
  }

  @override
  String get readyDishes => 'Блюда';

  @override
  String weightLastLine(String weight) {
    return 'Последнее взвешивание: $weight';
  }

  @override
  String get proteinAnimalShort => 'Животный';

  @override
  String get proteinPlantShort => 'Растительный';

  @override
  String kcalFromMacros(String value) {
    return 'Эти БЖУ дают примерно $value';
  }

  @override
  String get useValue => 'Использовать';

  @override
  String get suppRowHint => 'Нажми, чтобы отметить · удерживай для подробностей';

  @override
  String get suppPhoto => 'Фото';

  @override
  String get suppDose => 'Доза';

  @override
  String get suppDoseHint => '5 г, 2 капсулы…';

  @override
  String get suppRemind => 'Напоминать';

  @override
  String mealPlanDefault(int n) {
    return 'План $n';
  }

  @override
  String get mealPlansTitle => 'Планы питания';

  @override
  String get mealPlanNew => 'Новый план';

  @override
  String fromPlan(String name) {
    return 'Из плана «$name»';
  }

  @override
  String get logPlan => 'Записать';

  @override
  String get planFromDay => 'Скопировать этот день';

  @override
  String get planNewHint =>
      'Планируй питание по дням, как тренировки, и записывай целый приём пищи одним нажатием.';

  @override
  String get planLogDay => 'Записать незаполненные приёмы пищи';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Записано $n продукта',
      many: 'Записано $n продуктов',
      few: 'Записаны $n продукта',
      one: 'Записан $n продукт',
    );
    return '$_temp0';
  }

  @override
  String get planNoPlan => 'Без плана';

  @override
  String get planWeekHint => 'Нажми на день, чтобы назначить план.';

  @override
  String get planDuplicate => 'Дублировать';

  @override
  String planDeleteTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get planDeleteBody => 'Записи за прошлые дни останутся без изменений.';

  @override
  String get sectionBeta => 'Бета';

  @override
  String get nutritionBeta => 'Питание';

  @override
  String get nutritionBetaHint => 'Еда, вода и добавки';

  @override
  String get nutritionAboutTitle => 'О питании';

  @override
  String get nutritionAboutSub => 'Что это и чем оно никогда не станет.';

  @override
  String get nutritionAboutWhatTitle => 'Часть твоих тренировок';

  @override
  String get nutritionAboutWhat =>
      'Простой способ записывать еду, воду, белок и добавки рядом с тренировками. StrideLift — прежде всего приложение для зала: питание здесь, чтобы всё было в одном месте, а не чтобы заменить приложение для диеты.';

  @override
  String get nutritionAboutScanTitle => 'Сканера нет и не будет';

  @override
  String get nutritionAboutScan =>
      'Отсканировать штрихкод и получить всё заполненным было бы удобно. Но для этого нужны интернет и огромная онлайн-база продуктов, а то, что ты ешь, оказывается на чужих серверах. Эти данные показывают, когда ты ешь, что ты ешь и как следишь за своим телом, и их могут использовать для рекламы или передать крупным компаниям. Поэтому сканера нет и не будет.';

  @override
  String get nutritionAboutLocalTitle => 'Всё на твоём телефоне';

  @override
  String get nutritionAboutLocal =>
      'Hundreds of foods come inside the app, many with photos. You can add your own and change their values. What you log stays on your phone and in your own backups.';

  @override
  String get nutritionAboutBetaTitle => 'Пока в бете';

  @override
  String get nutritionAboutIdeasTitle => 'Ideas and suggestions';

  @override
  String get nutritionAboutBeta =>
      'Если чего-то не хватает, предложи это на GitHub. Только не сканер и не расширение базы продуктов: это не только вопрос приватности, но и размера приложения. Питание не нужно? Отключи его в настройках — данные сохранятся.';

  @override
  String get nutritionAboutSuggest => 'Предложить идею';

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
  String get nutritionAboutOk => 'Понятно';

  @override
  String get planShare => 'Поделиться';

  @override
  String get planImport => 'Импортировать план';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Импортировано $n плана',
      many: 'Импортировано $n планов',
      few: 'Импортированы $n плана',
      one: 'Импортирован $n план',
    );
    return '$_temp0';
  }

  @override
  String get planImportNone => 'В этом файле нет планов питания.';

  @override
  String get planMoveUp => 'Выше';

  @override
  String get planMoveDown => 'Ниже';

  @override
  String get cutoutEdit => 'Уточнить вырезанный контур';

  @override
  String get cutoutEditHint =>
      'Веди пальцем, чтобы стереть или восстановить. Нажми на область, чтобы убрать или вернуть её целиком. Разводи и своди пальцы для изменения масштаба.';

  @override
  String get cutoutErase => 'Стереть';

  @override
  String get cutoutRestore => 'Восстановить';

  @override
  String get cutoutReset => 'Вернуть автоматический результат';

  @override
  String get cutoutByHand => 'Вырезать вручную';

  @override
  String notifSuppTitleFor(String names) {
    return 'Пора принять: $names';
  }

  @override
  String get notifSuppTap => 'Отметь приём в StrideLift, когда примешь добавки.';

  @override
  String get suppNoneToday => 'Сегодня ничего принимать не нужно.';

  @override
  String get suppOtherDays => 'Другие дни';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Раз в $n дня',
      many: 'Раз в $n дней',
      few: 'Раз в $n дня',
      one: 'Раз в $n день',
    );
    return '$_temp0';
  }

  @override
  String get suppDaily => 'Каждый день';

  @override
  String suppFromDate(String date) {
    return 'с $date';
  }

  @override
  String suppUntilDate(String date) {
    return 'до $date';
  }

  @override
  String get suppSomeDays => 'По дням недели';

  @override
  String get suppEveryShort => 'Раз в X дней';

  @override
  String get suppWhen => 'Когда';

  @override
  String get suppEveryLead => 'Раз в';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'дня',
      many: 'дней',
      few: 'дня',
      one: 'день',
    );
    return '$_temp0';
  }

  @override
  String get suppStarts => 'Начало';

  @override
  String get suppEnds => 'Окончание';

  @override
  String get suppTomorrow => 'Завтра';

  @override
  String get suppPickDate => 'Выбрать дату';

  @override
  String get suppNever => 'Никогда';

  @override
  String get suppOneWeek => 'Через 1 неделю';

  @override
  String get suppOneMonth => 'Через 1 месяц';

  @override
  String get planPickHint => 'Выбери план на этот день или создай новый.';

  @override
  String planSetForDay(String day) {
    return 'План назначен: $day';
  }

  @override
  String get planSaved => 'План сохранён';

  @override
  String get planDiscardTitle => 'Отменить изменения?';

  @override
  String get planDiscardBody => 'Твои изменения не сохранятся.';

  @override
  String get planDiscard => 'Отменить изменения';

  @override
  String get planEdit => 'Изменить план';

  @override
  String get planNameHint => 'Название плана';

  @override
  String get planDaysQuestion => 'В какие дни?';

  @override
  String get planDaysHint =>
      'В эти дни план появится в разделе «Питание», чтобы записать его одним нажатием.';

  @override
  String get planDaysNone => 'Выбери хотя бы один день, иначе план нигде не появится.';

  @override
  String get planNothingToLog => 'Эти приёмы пищи уже записаны';

  @override
  String get planSave => 'Сохранить план';

  @override
  String get planToday => 'План на сегодня';

  @override
  String get planLogRest => 'Записать остальное';

  @override
  String get dishNew => 'Создать своё блюдо';

  @override
  String get dishNewHint =>
      'Выбери ингредиенты и их количество, сохрани блюдо и записывай его одним нажатием.';

  @override
  String get dishEdit => 'Изменить блюдо';

  @override
  String get dishNameHint => 'Например, мамина чечевица';

  @override
  String get dishIngredients => 'Ингредиенты';

  @override
  String get dishEmptyHint => 'Добавь ингредиенты в том количестве, которое обычно съедаешь.';

  @override
  String get dishSave => 'Сохранить блюдо';

  @override
  String get dishNeedsName => 'Дай название';

  @override
  String get dishNeedsItems => 'Добавь хотя бы один ингредиент';

  @override
  String get suppHistory => 'Последние 14 дней';

  @override
  String suppTakenOf(int n, int total) {
    return 'Принято: $n из $total';
  }

  @override
  String get suppNoReminder => 'Без напоминания';

  @override
  String get suppMarkTaken => 'Отметить приём';

  @override
  String get suppUnmark => 'Снять отметку';

  @override
  String get suppEdit => 'Изменить';

  @override
  String get mealMoveTo => 'Переместить в';

  @override
  String get mealClear => 'Очистить приём пищи';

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
  String get mealCleared => 'Приём пищи очищен';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Перемещено $count продукта',
      many: 'Перемещено $count продуктов',
      few: 'Перемещены $count продукта',
      one: 'Перемещён $count продукт',
    );
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => 'Повторить весь день';

  @override
  String createFoodNamed(String name) {
    return 'Создать «$name»';
  }

  @override
  String get entryDay => 'День';

  @override
  String get movedToDay => 'Перенесено';

  @override
  String get favFoodsHint => 'Нажми ☆ на продукте';

  @override
  String get favFoodsEmpty => 'Нажми на звёздочку у продукта — он появится здесь для быстрого доступа.';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приёма пищи',
      many: '$count приёмов пищи',
      few: '$count приёма пищи',
      one: '$count приём пищи',
    );
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty => 'Сохрани приём пищи через его меню ••• или создай своё блюдо.';

  @override
  String get sugarLimitLabel => 'Лимит сахара';

  @override
  String get sodiumLimitLabel => 'Лимит натрия';

  @override
  String get waterOptions => 'Настройки воды';

  @override
  String get waterNone => 'Вода пока не записана.';

  @override
  String get waterDailyGoal => 'Вода за день';

  @override
  String get trackersScreen => 'Экран';

  @override
  String get vesselMotion => 'Анимация воды и коктейля';

  @override
  String get vesselMotionHint =>
      'Отключи, если экран тормозит: стаканы по-прежнему будут наполняться, но без анимации.';

  @override
  String get planFixedWeek => 'Фикс. неделя';

  @override
  String get planRotation => 'Ротация';

  @override
  String get rotationTitle => 'РОТАЦИЯ';

  @override
  String get rotationHint => 'Следующая — та, что идёт после последней тренировки, в любой день.';

  @override
  String get rotationEmpty => 'Добавь программы в том порядке, в каком будешь их делать: A, B, C…';

  @override
  String rotationProgress(int done, int total) {
    return '$done из $total сделано в этом круге';
  }

  @override
  String get rotationNext => 'Следующая';

  @override
  String get rotationAdd => 'Добавить программы';

  @override
  String get rotationPickHint => 'Добавляются в том порядке, в каком нажимаешь.';

  @override
  String get rotationSkip => 'Перейти к следующей';

  @override
  String get rotationRestart => 'Начать новый круг';

  @override
  String get rotationMakeNext => 'Сделать следующей';

  @override
  String get rotationRemove => 'Убрать из ротации';

  @override
  String rotationPlace(int n, int total) {
    return '$n из $total в ротации';
  }

  @override
  String get moveToDay => 'Перенести на другой день';

  @override
  String get moveToDayHint => 'Только в этот раз; план на неделю не меняется.';

  @override
  String get movedToast => 'Тренировка перенесена';

  @override
  String get backToPlan => 'Вернуть недельный план';

  @override
  String get tomorrow => 'Завтра';

  @override
  String get untrainedTab => 'Без нагрузки';

  @override
  String get untrainedRecent => 'Недавно';

  @override
  String get untrainedLong => 'Давно';

  @override
  String untrainedWaiting(String list) {
    return 'Дольше всех ждут: $list';
  }

  @override
  String get untrainedAllRecent => 'Все мышцы поработали на этой неделе. Отлично.';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня назад',
      many: '$n дней назад',
      few: '$n дня назад',
      one: '$n день назад',
      zero: 'Сегодня',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => 'Ещё не тренировалась';

  @override
  String get layoutSetting => 'Вид тренировки';

  @override
  String get layoutCards => 'Карточки';

  @override
  String get layoutList => 'Список';

  @override
  String get layoutHint =>
      'Карточки показывают по одному упражнению. Список — всю тренировку на одном экране, подход за подходом.';

  @override
  String get layoutRowHint => 'По одному упражнению или всё списком';

  @override
  String get previousCol => 'ПРОШЛЫЙ РАЗ';

  @override
  String get usePrevious => 'Взять прошлые значения';

  @override
  String get skipShort => 'Пропустить';

  @override
  String get moveUp => 'Выше';

  @override
  String get moveDown => 'Ниже';

  @override
  String get widgetNutritionOff =>
      'Включи питание в разделе «Настройки › Бета», чтобы пользоваться этим виджетом.';

  @override
  String get widgetNutritionOffHome => 'Turn on Nutrition in Settings › Home to use this widget.';

  @override
  String get widgetPickShake => 'Выбери коктейль';

  @override
  String get heatRangeSetting => 'Календарь активности';

  @override
  String get heatRangeWeeks => '12 недель';

  @override
  String get heatRangeYear => '12 месяцев';

  @override
  String get heatRangeHint =>
      '12 месяцев показывают весь год. Листай вбок, чтобы вернуться назад, до первой тренировки.';

  @override
  String get pdfPlan => 'План в PDF';

  @override
  String get pdfPlanHint =>
      'Аккуратный лист с неделей и всеми программами — можно распечатать или отправить.';

  @override
  String get pdfExport => 'Экспорт в PDF';

  @override
  String get pdfFooter => 'Free and open source';

  @override
  String get shakeTag => 'Это коктейль';

  @override
  String get shakeTagHint => 'Появится в разделе «Твой коктейль»';

  @override
  String get shakeNone => 'Отметь свои коктейли — здесь появятся только они.';

  @override
  String get shakeMarkLabel => 'ОТМЕТИТЬ КАК КОКТЕЙЛЬ';

  @override
  String get shakeNew => 'Новый коктейль';

  @override
  String get shakeUntag => 'Не коктейль';

  @override
  String get pdfKicker => 'ПЛАН ТРЕНИРОВОК';

  @override
  String get pdfStatDays => 'ДНЕЙ / НЕД.';

  @override
  String get pdfStatMinutes => 'МИН / ТРЕНИРОВКА';

  @override
  String pdfMinutes(int n) {
    return '≈ $n мин';
  }

  @override
  String get workoutNotesTitle => 'Заметки к упражнению';

  @override
  String get workoutNoteEvery => 'Каждый раз';

  @override
  String get workoutNoteNext => 'В следующий раз';

  @override
  String get workoutNoteEveryHint => 'Показывается каждый раз. Удобно для настроек сиденья или блока.';

  @override
  String get workoutNoteNextHint => 'Покажется только в следующий раз, потом исчезнет.';

  @override
  String workoutNoteFromLast(String date) {
    return 'С прошлого раза · $date';
  }

  @override
  String get workoutNoteHint => 'Сиденье на 2, блок на 19…';

  @override
  String get notePinWorkout => 'Показывать на тренировке';

  @override
  String get assistedSetting => 'Гравитрон';

  @override
  String get assistedSettingHint =>
      'Вес помогает, поэтому меньше — лучше: для рекордов и рекомендаций лучше меньший вес помощи.';

  @override
  String get assistedRecordHint => 'Меньше всего помощи';

  @override
  String get trainAgainLabel => 'Ещё не тренировался? Напомнить снова';

  @override
  String get trainAgainOff => 'Нет';

  @override
  String trainAgainAfter(int n) {
    return '+$n ч';
  }

  @override
  String get trainAgainHint => 'Один раз и только если в этот день ты ещё не записал тренировку.';

  @override
  String get notifTrainAgainBody => 'Ещё есть время потренироваться сегодня.';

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
    return 'легче: $n тренировок подряд без выполнения всех повторов';
  }

  @override
  String get historyTitle => 'История';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ТРЕНИРОВКИ',
      many: '$n ТРЕНИРОВОК',
      few: '$n ТРЕНИРОВКИ',
      one: '$n ТРЕНИРОВКА',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'В этом месяце тренировок нет';

  @override
  String get historyEmptyHint => 'Листай вбок или нажимай стрелки, чтобы увидеть другие месяцы.';

  @override
  String historyMore(int n) {
    return 'ещё $n';
  }

  @override
  String get stopwatch => 'Секундомер';

  @override
  String get proteinSource => 'Источник белка';

  @override
  String get proteinMixedShort => 'Смешанный';

  @override
  String get kcalActive => 'активные';

  @override
  String get kcalEstimated => 'оценка';

  @override
  String get kcalYours => 'твоё значение';

  @override
  String kcalTotalRest(String value) {
    return '$value всего, с учётом расхода в покое';
  }

  @override
  String get inclineLabel => 'Наклон';

  @override
  String get kcalUseOwn => 'Указать своё';

  @override
  String get kcalBackToEstimate => 'Вернуть оценку';

  @override
  String get kcalNeedsData => 'Добавь дистанцию и время, чтобы оценить расход калорий';

  @override
  String get kcalHowEstimated => 'Оценка по дистанции, времени, наклону и твоему весу (формула ACSM).';

  @override
  String get kcalOwnTitle => 'Активные калории';

  @override
  String get planMine => 'Мой план';

  @override
  String get planNew => 'Новый план';

  @override
  String get planSaveWeek => 'Сохранить эту неделю';

  @override
  String get planSaveWeekHint => 'Сохрани текущую неделю как план, к которому можно вернуться';

  @override
  String get planEmptyWeek => 'Начать пустую неделю';

  @override
  String get planEmptyWeekHint => 'Текущая неделя останется сохранённой как план';

  @override
  String get planName => 'Название плана';

  @override
  String get planRename => 'Переименовать';

  @override
  String get planDelete => 'Удалить план';

  @override
  String get plansHint => 'Изменения недели сохраняются в выбранном плане';

  @override
  String get progression => 'Прогрессия';

  @override
  String get progManual => 'Вручную';

  @override
  String get progManualHint => 'Без подсказок: ты сам выбираешь каждый вес.';

  @override
  String get progLinear => 'Линейная';

  @override
  String get progLinearHint => 'Выполни все повторения — вес увеличится.';

  @override
  String get progDouble => 'Двойная прогрессия';

  @override
  String get progDoubleHint => 'Больше повторений до верхней границы, затем больший вес.';

  @override
  String get progVolume => 'Повторы, подходы и вес';

  @override
  String get progVolumeHint => 'Повторы до верхней границы, затем ещё один подход, затем больший вес.';

  @override
  String get progAmrap => 'Последний подход до отказа';

  @override
  String get progAmrapHint =>
      'Последний подход: столько повторений, сколько сможешь. Выполни вдвое больше цели — прибавка к весу удвоится.';

  @override
  String get progStep => 'Шаг веса';

  @override
  String get progRange => 'Диапазон повторений';

  @override
  String get progSets => 'Подходы';

  @override
  String get progDeload => 'Легче после';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n неудачи',
      many: '$n неудач',
      few: '$n неудач',
      one: '$n неудачи',
    );
    return '$_temp0';
  }

  @override
  String get progDeloadPct => 'Снизить на';

  @override
  String get progApply => 'Заполнять следующую тренировку';

  @override
  String get progApplyHint => 'Выключено: только подсказка.';

  @override
  String get nextMoreReps => 'тот же вес, на повтор больше';

  @override
  String get nextAddSet => 'на подход больше';

  @override
  String get nextAmrap => 'последний подход: сколько сможешь';

  @override
  String leftAfterKcal(String kcal) {
    return 'Останется $kcal';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return 'Останется $kcal и $grams г белка';
  }

  @override
  String leftAfterOver(String kcal) {
    return 'На $kcal больше цели';
  }

  @override
  String perDayUnit(String unit) {
    return '$unit в день';
  }

  @override
  String get byZone => 'По зонам';

  @override
  String get importAlreadyHave => 'Эти программы у тебя уже есть. Можно добавить их ещё раз как копию.';

  @override
  String get importAsCopy => 'Добавить копию';

  @override
  String get routineExerciseNote => 'Заметка программы';

  @override
  String get importRoutineNotes => 'Добавить недостающие заметки программы';

  @override
  String get routineNotesAdded => 'Заметки программы добавлены';

  @override
  String get importOwned => 'Уже есть';

  @override
  String get setDuplicated => 'Подход скопирован';

  @override
  String get setTypeCluster => 'Кластер';

  @override
  String get setTypeClusterInfo =>
      'Подход, разбитый на короткие блоки с паузами 15–30 секунд. Записывай общее число повторений.';

  @override
  String timesBodyweight(String value) {
    return '$value× твоего веса';
  }

  @override
  String get archiveRoutine => 'Архивировать программу';

  @override
  String get routineArchived => 'Программа в архиве';

  @override
  String get archivedRoutines => 'Архив';

  @override
  String get autoBackup => 'Автокопия';

  @override
  String get autoBackupHint =>
      'Сохраняет ZIP со всеми данными в выбранную папку. Синхронизируй её через Nextcloud, Syncthing или другое приложение, чтобы копия была не только на телефоне.';

  @override
  String get autoBackupFolder => 'Выбрать папку';

  @override
  String get autoBackupNoFolder => 'Папка не выбрана';

  @override
  String get autoBackupOff => 'Выключено';

  @override
  String get autoBackupWorkout => 'После каждой тренировки';

  @override
  String get autoBackupDaily => 'Раз в день';

  @override
  String get autoBackupWeekly => 'Раз в неделю';

  @override
  String get autoBackupOnLeave => 'При выходе из приложения';

  @override
  String get autoBackupKeep => 'Хранить копий';

  @override
  String get autoBackupNow => 'Сделать копию сейчас';

  @override
  String autoBackupLast(String when) {
    return 'Последняя копия $when';
  }

  @override
  String get autoBackupNever => 'Копий пока нет';

  @override
  String get autoBackupLost => 'Не удалось сохранить последнюю копию. Выбери папку заново.';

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
  String get autoBackupSaved => 'Копия сохранена';

  @override
  String get prepPortions => 'Порции';

  @override
  String get rotationAddRest => 'Добавить день отдыха';

  @override
  String get rotationRestHint => 'Сам сменится на следующий день';

  @override
  String get rotationRestToday => 'Сегодня';

  @override
  String get rotationSkipRest => 'Пропустить этот отдых';

  @override
  String rotationRestUpNext(String name) {
    return 'Дальше: $name';
  }

  @override
  String get trainAnyway => 'Всё равно тренироваться';

  @override
  String get healthTitle => 'Здоровье';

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
  String get healthSetting => 'Данные о здоровье';

  @override
  String get healthSettingHint => 'Данные Health Connect в Прогрессе';

  @override
  String get healthPickTitle => 'Данные о здоровье';

  @override
  String get healthPickHint =>
      'Pick what to bring from Health Connect. Android asks once for each one. It\'s only read. It stays on your phone and in your own backups.';

  @override
  String get healthGroupHeart => 'Сердце';

  @override
  String get healthGroupVitals => 'Показатели';

  @override
  String get healthGroupActivity => 'Активность';

  @override
  String get healthRestingHr => 'Пульс в покое';

  @override
  String get healthHeartRate => 'Средний пульс';

  @override
  String get healthHrv => 'Вариабельность пульса';

  @override
  String get healthSpo2 => 'Кислород в крови';

  @override
  String get healthRespiration => 'Частота дыхания';

  @override
  String get healthBloodPressure => 'Давление';

  @override
  String get healthTemperature => 'Температура тела';

  @override
  String get healthSleep => 'Сон';

  @override
  String get healthDistance => 'Дистанция';

  @override
  String get healthFloors => 'Пройдено этажей';

  @override
  String get healthElevation => 'Набор высоты';

  @override
  String get healthActiveKcal => 'Активные калории';

  @override
  String get healthNoData => 'Пока нет данных';

  @override
  String get healthReadFailed => 'Не удалось прочитать';

  @override
  String get healthAllow => 'Нажмите, чтобы разрешить';

  @override
  String get healthLast7 => 'Последние 7 дней';

  @override
  String get healthAvg30 => 'Среднее за 30 дней';

  @override
  String get healthLow => 'Минимум';

  @override
  String get healthHigh => 'Максимум';

  @override
  String get healthFrom => 'Из Health Connect · последние 30 дней';

  @override
  String get healthBpm => 'уд/мин';

  @override
  String get healthBreaths => 'вд/мин';

  @override
  String get weekTab => 'Неделя';

  @override
  String get muscleSetsList => 'Подходы по мышцам';

  @override
  String get fatTrans => 'Транс';

  @override
  String get fatTypesHint => 'Необязательно. Оставь пустым то, чего нет на этикетке.';

  @override
  String get sessionPhotos => 'Фото тренировки';

  @override
  String get sessionPhotosAdd => 'Добавить фото';

  @override
  String get sessionPhotosHint => 'Они сохраняются и в «Твои фото».';

  @override
  String get ladderTitle => 'Прогрессия';

  @override
  String get ladderHint =>
      'Расставьте шаги от лёгкого к трудному. Когда сделаете 3 подхода по 8 две тренировки подряд (5 в медленных), StrideLift предложит следующий.';

  @override
  String get ladderBuiltIn =>
      'Основана на прогрессии приложения. Добавьте, уберите или переставьте шаги — и она станет прогрессией этой тренировки.';

  @override
  String get ladderNone => 'Пока нет. Нажмите, чтобы создать.';

  @override
  String ladderStep(int n, int total) {
    return 'Шаг $n из $total';
  }

  @override
  String get ladderAdd => 'Добавить шаг';

  @override
  String get ladderInRoutine => 'В тренировке';

  @override
  String get ladderClear => 'Взять из приложения';

  @override
  String get ladderPick => 'Выберите шаг';

  @override
  String get periodWeek => 'на этой неделе';

  @override
  String get periodMonth => 'в этом месяце';

  @override
  String get periodYear => 'в этом году';

  @override
  String get periodAll => 'за всё время';

  @override
  String get settingsSearch => 'Поиск по настройкам';

  @override
  String get settingsNoResults => 'Нет настройки с таким названием';

  @override
  String get settingsGroupApp => 'Ваше приложение';

  @override
  String get settingsGroupHome => 'Главная и дополнительно';

  @override
  String get settingsGroupData => 'Данные и помощь';

  @override
  String get healthAllowAll => 'Включить всё';

  @override
  String get healthSeeAll => 'Смотреть все';

  @override
  String get healthPinTitle => 'На карточке';

  @override
  String get healthPinHint => 'Выберите до 3 для карточки «Прогресс».';

  @override
  String get blurSetting => 'Эффекты размытия';

  @override
  String get blurSettingHint => 'Отключите, если телефон тормозит';

  @override
  String get lowEndTitle => 'На телефоне мало памяти';

  @override
  String get lowEndBody => 'Без размытия всё работает плавнее. Вернуть можно в Настройки → Общие.';

  @override
  String get lowEndOff => 'Отключить размытие';

  @override
  String get lowEndKeep => 'Оставить';

  @override
  String get momentsThisMonth => 'В этом месяце';

  @override
  String get momentsDays => 'Дни с фото';

  @override
  String get awardsPick => 'Выбрать для профиля';

  @override
  String get awardsPickHint => 'Нажмите на те, что хотите видеть в профиле';

  @override
  String get gymPassPicture => 'Сохранить фото кода';

  @override
  String get gymPassPictureHint =>
      'Для кодов, которые приложение не читает: показывает фото на полной яркости';

  @override
  String get gymPassPictureFormat => 'Фото';

  @override
  String get gymPassUsePicture => 'Сохранить фото';

  @override
  String get gymPassChangePicture => 'Сменить фото';

  @override
  String get cropTitle => 'Обрежьте код';

  @override
  String get cropHint => 'Потяните углы, чтобы остался только код';

  @override
  String get rotatePhoto => 'Повернуть';

  @override
  String get cardioNoSets => 'Кардио не идёт в недельные подходы по мышцам';

  @override
  String get countsAsWater => 'Считается водой';

  @override
  String get countsAsWaterHint => 'Для шейков на воде: запись добавляется и к твоей воде';

  @override
  String get waterPerServing => 'Вода на порцию';

  @override
  String get estOneRm => 'расчётный 1ПМ';

  @override
  String get newInWorkout => 'Новое в этой тренировке';

  @override
  String newInWorkoutHint(String routine) {
    return 'Добавь его в $routine с подходами, которые ты только что сделал. Остальная программа не изменится.';
  }

  @override
  String get addedToRoutine => 'Добавлено';

  @override
  String get addShort => 'Добавить';

  @override
  String get allTimeLifted => 'ПОДНЯТО';

  @override
  String get pctBodyweight => '% от веса тела';

  @override
  String get ofBodyweight => 'от твоего веса';

  @override
  String get recoveryStateMid => 'Восстанавливается';

  @override
  String get recoveryStateReady => 'Готова';

  @override
  String recoveringIn(String time) {
    return 'Восстановится через $time';
  }

  @override
  String readyIn(String time) {
    return 'Готова через $time';
  }

  @override
  String get recoveryReadyNow => 'Можно тренировать снова';

  @override
  String get restAfterThisSet => 'Отдых после этого подхода';

  @override
  String restUsual(String time) {
    return 'Обычно: $time';
  }

  @override
  String get restJustToday => 'Только для этого подхода, сегодня';

  @override
  String get restUseUsual => 'Вернуть обычный отдых';

  @override
  String get restChange => 'Изменить';

  @override
  String get noRestTimer => 'Без таймера';

  @override
  String get sessionMuscles => 'Мышцы этой тренировки';

  @override
  String get sessionMusclesHint =>
      'Бледное ещё впереди, яркое уже сделано. Подходы на мышцу, вспомогательные считаются наполовину.';

  @override
  String get miniBodySetting => 'Маленькая карта мышц у программ';

  @override
  String get miniBodySettingHint => 'Мышцы каждой программы';

  @override
  String get balanceTitle => 'Баланс силы';

  @override
  String get balanceWhy => 'Как это работает';

  @override
  String get balanceGood => 'Базовые упражнения в балансе';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift отстаёт: не хватает примерно $gap';
  }

  @override
  String get balanceHint =>
      'Сравнивает твои расчётные 1ПМ за последние 4 месяца с классическими пропорциями: присед 100%, становая 120%, жим лёжа 75%, тяга в наклоне 52%, жим стоя 45%. Упражнение сильно ниже остальных обычно слабое место.';

  @override
  String get balanceEven => 'В балансе';

  @override
  String get balanceBehindShort => 'Отстаёт';

  @override
  String get balanceAheadShort => 'Опережает';

  @override
  String get holdProgress => 'Прогресс по времени';

  @override
  String get holdProgressHint => 'Добавляет секунды, когда ты выдерживаешь все подходы';

  @override
  String holdProgressOn(int s) {
    return '+$s с каждый раз, когда выдерживаешь все подходы';
  }

  @override
  String get paceTitle => 'Темп за неделю';

  @override
  String get paceOn => 'В темпе';

  @override
  String get paceTooFast => 'Быстрее твоего диапазона';

  @override
  String get paceTooSlow => 'Медленнее твоего диапазона';

  @override
  String get paceWrongWay => 'В обратную сторону';

  @override
  String get paceDrifting => 'Колеблется больше, чем допускает поддержание';

  @override
  String get paceSetAim => 'Нажми, чтобы выбрать цель';

  @override
  String get paceBasis => 'Тренд взвешиваний за последние 3 недели, чтобы солёный ужин тебя не обманул.';

  @override
  String get paceAimTitle => 'Какая у тебя цель?';

  @override
  String get paceAimHint => 'Карточка скажет, подходит ли темп';

  @override
  String get paceLose => 'Сбросить';

  @override
  String get paceHold => 'Держать';

  @override
  String get paceGain => 'Набрать';

  @override
  String get paceAuto => 'Автоматически';

  @override
  String get paceLoseRange => '0,5–1% веса в неделю';

  @override
  String get paceHoldRange => 'В пределах 0,25% в неделю';

  @override
  String get paceGainRange => '0,25–0,5% веса в неделю';

  @override
  String get paceAutoHint => 'По твоему целевому весу';

  @override
  String get weekShort => 'нед.';

  @override
  String get weightStack => 'Стек блинов';

  @override
  String get weightStackHint =>
      'Реальные веса этого тренажёра. Кнопки + и −, прогресс и разгрузка попадают только на них.';

  @override
  String get weightStackOff => 'Выключен: обычный шаг веса';

  @override
  String get stackFrom => 'От';

  @override
  String get stackTo => 'До';

  @override
  String get stackEvery => 'Каждые';

  @override
  String get stackFill => 'Заполнить стек';

  @override
  String get stackTapToFix => 'Нажми на вес, чтобы исправить странный или удалить.';

  @override
  String get stackAddWeight => 'Добавить вес';

  @override
  String get stackEditWeight => 'Вес на штифте';

  @override
  String get stackClear => 'Удалить стек';

  @override
  String stackCount(int n) {
    return 'Весов: $n';
  }

  @override
  String get healthLinksTitle => 'С твоими тренировками';

  @override
  String get healthLinkHeart => 'Пульс с часов';

  @override
  String get healthLinkHeartHint => 'Средний и максимальный пульс каждой тренировки, с любых часов';

  @override
  String get healthLinkWorkouts => 'Workouts from your watch';

  @override
  String get healthLinkWorkoutsHint =>
      'Runs, rides, swims and sports from the last 30 days. Never doubles one you logged here.';

  @override
  String get healthLinkWeight => 'Взвешивания из других приложений';

  @override
  String get healthLinkWeightHint =>
      'Взвешивания с весов за последние 30 дней. Никогда не заменяет те, что ты ввёл сам.';

  @override
  String get healthLinkDenied => 'Health Connect не дал разрешения';

  @override
  String get healthOpenSettings => 'Открыть';

  @override
  String hrMaxShort(int bpm) {
    return 'макс. $bpm';
  }

  @override
  String get setNote => 'Заметка к подходу';

  @override
  String get setNoteHint => 'Хват, дискомфорт, подсказка, которая сработала…';

  @override
  String setNoteLast(String note) {
    return 'В прошлый раз: $note';
  }

  @override
  String get lastTimeNotes => 'В прошлый раз';

  @override
  String setNoteLine(int n, String note) {
    return 'Подход $n · $note';
  }

  @override
  String get newMeasure => 'Новый замер';

  @override
  String get newMeasureHint => 'Что хочешь отслеживать: запястье, пульс в покое, воду в теле…';

  @override
  String get measureKindLength => 'Длина';

  @override
  String get measureKindLengthHint => 'В см или дюймах, как остальные';

  @override
  String get measureKindOther => 'Другое';

  @override
  String get measureKindOtherHint => 'Со своей единицей';

  @override
  String get measureUnit => 'Единица';

  @override
  String get measureUnitHint => 'мм, уд/мин, кг…';

  @override
  String get measureNameHint => 'Запястье, пульс в покое…';

  @override
  String get measureRename => 'Переименовать';

  @override
  String measureDeleteTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get measureDeleteBody => 'Все записанные значения тоже удалятся.';

  @override
  String get measureDelete => 'Удалить этот замер';

  @override
  String get measureEvery => 'Напоминать о замерах';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Через $n дня',
      many: 'Через $n дней',
      few: 'Через $n дня',
      one: 'Завтра',
      zero: 'Сегодня',
    );
    return '$_temp0';
  }

  @override
  String get measureDueNow => 'Пора замериться';

  @override
  String get notifMeasureChannel => 'Замеры тела';

  @override
  String get notifMeasureChannelWhy => 'Напоминание, когда пора снова замериться.';

  @override
  String get notifMeasureTitle => 'Пора замериться';

  @override
  String notifMeasureBody(int n) {
    return 'Прошло дней: $n. То же место, то же время дня.';
  }

  @override
  String get healthLinkWrite => 'Сохранять тренировки';

  @override
  String get healthLinkWriteHint =>
      'Каждая завершённая тренировка уходит в Health Connect со временем и типом, чтобы её учитывали и другие приложения. Также отправит последние 30 дней.';

  @override
  String get healthWorkoutTitle => 'Тренировка';

  @override
  String get circuits => 'Круговые на время';

  @override
  String get circuitsHint => 'Работа и отдых по таймеру, круг за кругом';

  @override
  String get newCircuit => 'Новая круговая';

  @override
  String get editCircuit => 'Изменить круговую';

  @override
  String get circuitDefaultName => 'Круговая';

  @override
  String get circuitNameHint => 'Название, например Финишер на пресс';

  @override
  String get circuitRounds => 'Круги';

  @override
  String get circuitRoundRest => 'Отдых между кругами';

  @override
  String get circuitWork => 'Работа';

  @override
  String get circuitRest => 'Отдых';

  @override
  String get circuitAdd => 'Добавить упражнение';

  @override
  String get circuitEmpty =>
      'Добавь упражнения в том порядке, в котором будешь их делать. Одно может быть дважды, как боковая планка на каждую сторону.';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps упражнения',
      many: '$steps упражнений',
      few: '$steps упражнения',
      one: '1 упражнение',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds круга',
      many: '$rounds кругов',
      few: '$rounds круга',
      one: '1 круг',
    );
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => 'Начать';

  @override
  String get circuitGetReady => 'Приготовься';

  @override
  String circuitRoundOf(int n, int total) {
    return 'Круг $n из $total';
  }

  @override
  String circuitNext(String name) {
    return 'Дальше: $name';
  }

  @override
  String get circuitFinishLine => 'Последнее, и всё';

  @override
  String get circuitDone => 'Круговая готова';

  @override
  String circuitDoneBody(String time) {
    return '$time · сохранено в истории';
  }

  @override
  String get circuitStopTitle => 'Остановить круговую?';

  @override
  String get circuitStopBody => 'Всё, что уже сделано, сохранится в истории.';

  @override
  String get circuitStop => 'Остановить';

  @override
  String get circuitKeepGoing => 'Продолжить';

  @override
  String circuitDeleteTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get circuitDeleteBody => 'Тренировки, уже сделанные с ней, останутся в истории.';

  @override
  String get circuitPickExercise => 'Выбери упражнение';

  @override
  String get circuitNoSteps => 'Добавь хотя бы одно упражнение';

  @override
  String get circuitPrevious => 'Назад';

  @override
  String get circuitUpNext => 'Сейчас будет';

  @override
  String get foodGroupNew => 'Новая категория';

  @override
  String get foodGroupHint => 'Готовая еда, заморозка…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n продукта',
      many: '$n продуктов',
      few: '$n продукта',
      one: '$n продукт',
      zero: 'Пока нет продуктов',
    );
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get foodGroupDeleteBody => 'Твои продукты останутся, просто без этой категории.';

  @override
  String onbHello(String name) {
    return 'Привет, $name';
  }

  @override
  String get onbPlaceHero => 'упражнений тебе доступно';

  @override
  String get settingsRests => 'Отдых';

  @override
  String get settingsDuring => 'Во время тренировки';

  @override
  String get settingsLook => 'Внешний вид';

  @override
  String get importCardTitle => 'Перенесите сюда свои тренировки';

  @override
  String get importCardBody => 'Из Hevy, Strong, FitNotes и других';

  @override
  String get checkInTitle => 'Как ты себя чувствовал?';

  @override
  String get checkInSleep => 'Сон';

  @override
  String get checkInEnergy => 'Энергия';

  @override
  String get checkInSkip => 'Необязательно';

  @override
  String get checkInLevel1 => 'Ужасно';

  @override
  String get checkInLevel2 => 'Слабо';

  @override
  String get checkInLevel3 => 'Нормально';

  @override
  String get checkInLevel4 => 'Хорошо';

  @override
  String get checkInLevel5 => 'Отлично';

  @override
  String get checkInSetting => 'Сон и энергия';

  @override
  String get checkInSettingHint => 'Спрашивать после каждой тренировки';

  @override
  String get readinessTitle => 'Сон и энергия';

  @override
  String get readinessWaiting => 'Продолжай оценивать тренировки';

  @override
  String get readinessWaitingHint =>
      'После нескольких хороших и плохих дней ты увидишь, как они меняют твои веса.';

  @override
  String readinessSleepLess(int n) {
    return 'В дни с плохим сном ты поднимаешь на $n% меньше';
  }

  @override
  String readinessSleepMore(int n) {
    return 'Забавно: в дни с плохим сном ты поднимаешь на $n% больше';
  }

  @override
  String get readinessSleepNone => 'Сон почти не влияет на твои веса';

  @override
  String readinessEnergyLess(int n) {
    return 'В дни с низкой энергией ты поднимаешь на $n% меньше';
  }

  @override
  String readinessEnergyMore(int n) {
    return 'В дни с низкой энергией ты всё равно поднимаешь на $n% больше';
  }

  @override
  String get readinessEnergyNone => 'Энергия почти не влияет на твои веса';

  @override
  String get readinessHint => 'Сравнивает каждый оценённый 1ПМ с твоим лучшим за предыдущие 90 дней.';

  @override
  String get readinessLast30 => 'Среднее за последние 30 дней';

  @override
  String get kindSport => 'Спорт';

  @override
  String get clearWorkouts => 'Удалить только тренировки';

  @override
  String get clearWorkoutsNone => 'Нет тренировок для удаления';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Удалить $n тренировки?',
      many: 'Удалить $n тренировок?',
      few: 'Удалить $n тренировки?',
      one: 'Удалить $n тренировку?',
    );
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      'Уйдут история, рекорды и медали. Останутся программы, упражнения, фото, замеры, питание и настройки. Сначала сделай резервную копию, если захочешь их вернуть.';

  @override
  String get clearWorkoutsConfirm => 'Удалить тренировки';

  @override
  String get clearWorkoutsDone => 'Тренировки удалены';

  @override
  String get reportTitle => 'Отчёт';

  @override
  String get reportHint => 'Выбери даты и поделись PDF или CSV';

  @override
  String get reportCustom => 'Другое';

  @override
  String get reportPickRange => 'Выбрать даты';

  @override
  String get reportEmpty => 'Между этими датами ничего не записано.';

  @override
  String get reportKicker => 'ОТЧЁТ О ТРЕНИРОВКАХ';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня',
      many: '$n дней',
      few: '$n дня',
      one: '$n день',
    );
    return '$_temp0';
  }

  @override
  String get reportWorkouts => 'ТРЕНИРОВКИ';

  @override
  String get reportPerWeek => 'В НЕДЕЛЮ';

  @override
  String get reportHours => 'ЧАСЫ';

  @override
  String get reportVsPrev => 'Проценты сравниваются с таким же числом дней сразу перед этим.';

  @override
  String get reportRecords => 'Новые рекорды';

  @override
  String get reportLifts => 'Упражнения';

  @override
  String get reportSessionsCol => 'ДНИ';

  @override
  String get reportBestCol => 'ЛУЧШИЙ 1ПМ';

  @override
  String get reportChangeCol => 'ИЗМЕНЕНИЕ';

  @override
  String get reportBestHint =>
      'Лучший 1ПМ оценивается по твоим подходам. Изменение сравнивает первый и последний день упражнения в этом отчёте.';

  @override
  String get reportMuscles => 'Подходы на мышцу';

  @override
  String get reportBody => 'Тело и восстановление';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Питание · среднее за $n дня',
      many: 'Питание · среднее за $n дней',
      few: 'Питание · среднее за $n дня',
      one: 'Питание · среднее за $n день',
    );
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n нового рекорда',
      many: '$n новых рекордов',
      few: '$n новых рекорда',
      one: '$n новый рекорд',
    );
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n упражнения',
      many: '$n упражнений',
      few: '$n упражнения',
      one: '$n упражнение',
    );
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return '$kcal и $protein г белка в день · записано дней: $days';
  }

  @override
  String get reportSharePdf => 'Поделиться PDF';

  @override
  String get reportShareCsv => 'Экспорт CSV';

  @override
  String get reportChooseCsv => 'Выберите, какими CSV-файлами поделиться.';

  @override
  String get reportWeighIns => 'Взвешивания';

  @override
  String get reportSessionDetails => 'Подробности тренировок';

  @override
  String get reportShareCsvBoth => 'Экспорт CSV (тренировки и питание)';

  @override
  String fastMinutes(int n) {
    return '$n мин';
  }

  @override
  String fastHours(int n) {
    return '$n ч';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h ч $m мин';
  }

  @override
  String get fastTracker => 'Интервальное голодание';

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
    return 'Голодание $fast:$eat';
  }

  @override
  String get fastOptions => 'Настройки голодания';

  @override
  String get fastWindowOpen => 'Окно питания открыто';

  @override
  String get fastLeft => 'Осталось';

  @override
  String get fastDoneLabel => 'Цель достигнута';

  @override
  String get fastIdle => 'Запусти после последнего приёма пищи';

  @override
  String fastLast(String time) {
    return 'Последнее голодание: $time';
  }

  @override
  String fastStreak(int n) {
    return '$n подряд';
  }

  @override
  String fastReached(String time) {
    return '$time сверх цели';
  }

  @override
  String fastEndsAt(String time) {
    return 'Закончится в $time';
  }

  @override
  String fastSince(String time) {
    return 'С $time';
  }

  @override
  String get fastStartedAt => 'Когда ты начал голодание?';

  @override
  String get fastStart => 'Начать голодание';

  @override
  String fastFromMeal(String time) {
    return 'С $time';
  }

  @override
  String get fastEnd => 'Завершить голодание';

  @override
  String get fastCancel => 'Отменить это голодание';

  @override
  String get fastPlan => 'План голодания';

  @override
  String get fastPlanHint => 'Часы голодания : часы питания';

  @override
  String get fastThisWeek => 'Последние 7 дней';

  @override
  String get fastCount => 'Голодания';

  @override
  String get fastReachedCount => 'Достигнуто';

  @override
  String get fastAverage => 'В среднем';

  @override
  String get fastHistory => 'Недавние голодания';

  @override
  String get notifFastLiveChannel => 'Идёт голодание';

  @override
  String get notifFastLiveChannelWhy => 'Тихий обратный отсчёт, пока ты голодаешь.';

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
  String get notifFastChannel => 'Голодание';

  @override
  String get notifFastChannelWhy => 'Сообщает, когда голодание завершено.';

  @override
  String get notifFastLiveTitle => 'Голодание';

  @override
  String notifFastLiveBody(String time) {
    return 'Окно питания откроется в $time';
  }

  @override
  String get notifFastDoneTitle => 'Голодание завершено';

  @override
  String notifFastDoneBody(int n) {
    return '$n ч. Окно питания открыто.';
  }

  @override
  String get newExerciseHint => 'Нужно только название. Остальное помогает, но его можно добавить позже.';

  @override
  String get supportThanksTitle => 'Спасибо, что ты здесь 🤍';

  @override
  String get supportThanksBody =>
      'StrideLift бесплатен и всегда будет бесплатным, без рекламы и подвохов.\n\nЕсли он помогает тебе тренироваться, угости меня кофе — это поднимет мне настроение ☕\nА если не можешь, ничего страшного: звезда на GitHub тоже ⭐';

  @override
  String get perfSetting => 'Производительность';

  @override
  String get perfSheetHint =>
      'Сколько ресурсов телефона использует StrideLift. Каждую часть можно изменить ниже.';

  @override
  String get perfLite => 'Экономный';

  @override
  String get perfLiteHint => 'Без размытия и со спокойными движениями. Для телефонов, которым тяжело.';

  @override
  String get perfBalanced => 'Сбалансированный';

  @override
  String get perfBalancedHint => 'Размытие и анимации без разряда батареи.';

  @override
  String get perfMax => 'Максимальный';

  @override
  String perfMaxHint(int hz) {
    return 'Более тонкое размытие и экран $hz Гц. Для флагманов.';
  }

  @override
  String get perfMaxHintNoHz => 'Более тонкое размытие везде. Для флагманов.';

  @override
  String get perfCustom => 'Свой';

  @override
  String get perfTweak => 'Тонкая настройка';

  @override
  String get perfFine => 'Тонкое размытие';

  @override
  String get perfFineHint => 'Мягче края и чётче фон за панелями';

  @override
  String perfHz(int hz) {
    return 'Экран $hz Гц';
  }

  @override
  String get perfHzHint => 'Всё прокручивается плавнее, за чуть больший расход батареи';

  @override
  String get lowEndLiteBody =>
      'В экономном режиме (без размытия, спокойные движения) на нём будет плавнее. Изменить можно в Настройки → Общие → Производительность.';

  @override
  String get lowEndLiteOn => 'Включить экономный режим';

  @override
  String get dayOffHint => 'Серия и напоминание не тронут этот день';

  @override
  String get dayOffTrained => 'Я тренировался, просто не записал';

  @override
  String get dayOffSick => 'Болезнь';

  @override
  String get dayOffTravel => 'Поездка';

  @override
  String get dayOffInjury => 'Травма';

  @override
  String get dayOffRest => 'Отдых';

  @override
  String get altsTitle => 'Замены';

  @override
  String get altsHint => 'На случай, если тренажёр занят';

  @override
  String altsPickHint(int count) {
    return 'Выбери до $count. Если тренажёр занят, заменишь одним касанием.';
  }

  @override
  String get placeDumbbells => 'Гантели';

  @override
  String get dumbbellsHint =>
      'Вес одной гантели. Прогрессия и кнопки + и − здесь будут попадать только на эти значения.';

  @override
  String get dumbbellOther => 'Другой вес';

  @override
  String get tuneTitle => 'Объём сегодня';

  @override
  String get tuneHint => 'Расскажи, как ощущалась каждая мышца, и я подстрою подходы на следующий раз.';

  @override
  String get tuneLess => 'Мало';

  @override
  String get tuneRight => 'В самый раз';

  @override
  String get tuneMore => 'Много';

  @override
  String tuneNext(String sets, String name) {
    return 'В следующий раз: $sets для $name';
  }

  @override
  String get tuneSame => 'В следующий раз без изменений';

  @override
  String get tuneSetting => 'Подходы под каждую мышцу';

  @override
  String get tuneSettingHint => 'После тренировки оцени каждую мышцу, и подходы подстроятся';

  @override
  String insightLoad(int pct) {
    return 'На $pct % больше подходов, чем в твою обычную неделю. Следи за восстановлением.';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle: без нагрузки $days дн.';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return 'Ты больше жмёшь, чем тянешь: $a подходов против $b за четыре недели.';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return 'Ты больше тянешь, чем жмёшь: $a подходов против $b за четыре недели.';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name: на $pct % сильнее, чем в прошлом месяце.';
  }

  @override
  String recapPull(String month) {
    return 'Тяни дальше, чтобы увидеть свой $month';
  }

  @override
  String get recapRelease => 'Отпусти';

  @override
  String recapHi(String name) {
    return 'Привет, $name';
  }

  @override
  String recapReady(String month) {
    return 'Посмотрим, что ты сделал за $month?';
  }

  @override
  String get recapGo => 'Поехали';

  @override
  String recapEmpty(String month) {
    return 'За $month пока нет тренировок. Первая всё откроет.';
  }

  @override
  String get recapClose => 'Закрыть';

  @override
  String get recapShare => 'Поделиться';

  @override
  String get recapWorkoutsKicker => 'В этом месяце у тебя';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'тренировки',
      many: 'тренировок',
      few: 'тренировки',
      one: 'тренировка',
    );
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'За $n разных дня',
      many: 'За $n разных дней',
      few: 'За $n разных дня',
      one: 'За $n разный день',
    );
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => 'Время под штангой';

  @override
  String recapLongest(String time, String date) {
    return 'Самая долгая тренировка: $time, $date';
  }

  @override
  String get recapVolumeKicker => 'Ты поднял';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Как поднять $count машины',
      many: 'Как поднять $count машин',
      few: 'Как поднять $count машины',
      one: 'Как поднять $count машину',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return 'Больше всего: $name, $volume';
  }

  @override
  String get recapMuscleKicker => 'Мышца месяца';

  @override
  String get recapRecordsKicker => 'Новые рекорды';

  @override
  String recapNoRecords(int n) {
    return 'В этот раз без рекордов, но подходов в копилке: $n.';
  }

  @override
  String get recapHabitKicker => 'Твоё время';

  @override
  String recapHabitStart(String time) {
    return 'Обычно ты начинаешь в $time';
  }

  @override
  String get recapShareKicker => 'Твой месяц, готов к публикации';

  @override
  String get recapTickWorkouts => 'Тренировки';

  @override
  String get recapTickTime => 'Время';

  @override
  String get recapTickVolume => 'Нагрузка';

  @override
  String get recapTickRecords => 'Рекорды';

  @override
  String recapAvg(int n) {
    return 'В среднем $n мин на тренировку';
  }

  @override
  String get recapLiftKicker => 'Упражнение месяца';

  @override
  String get recapBest => 'Лучший';

  @override
  String get recapTimes => 'Дни';

  @override
  String get recapDaysLabel => 'Дни';

  @override
  String get recapAvgLabel => 'Среднее';

  @override
  String recapCalendarLine(int workouts, int days) {
    return 'Тренировок: $workouts, дней: $days';
  }

  @override
  String get recapFavLabel => 'Твой день';

  @override
  String get recapWatermark => 'бесплатный дневник тренировок';

  @override
  String get recapTickSteps => 'Шаги';

  @override
  String get recapTickFood => 'Еда';

  @override
  String get recapCardioKicker => 'Кардио';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренировки',
      many: '$n тренировок',
      few: '$n тренировки',
      one: '$n тренировку',
    );
    return '$minutes мин за $_temp0';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n кардиотренировки',
      many: '$n кардиотренировок',
      few: '$n кардиотренировки',
      one: '$n кардиотренировка',
    );
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return 'Твой любимый: $name';
  }

  @override
  String get recapStepsKicker => 'Ты прошёл';

  @override
  String get recapStepsWord => 'шагов';

  @override
  String recapStepsAvg(String value) {
    return 'В среднем $value в день';
  }

  @override
  String recapStepsBest(String value, String date) {
    return 'Лучший день: $value, $date';
  }

  @override
  String get recapFoodKicker => 'В твоей тарелке';

  @override
  String get recapLiftRest => 'Следом идут';

  @override
  String recapSameAs(String month) {
    return 'Как и за $month';
  }

  @override
  String recapMoreThan(String value, String month) {
    return 'На $value больше, чем за $month';
  }

  @override
  String recapLessThan(String value, String month) {
    return 'На $value меньше, чем за $month';
  }

  @override
  String get recapTickMedals => 'Медали';

  @override
  String get recapTickSleep => 'Сон';

  @override
  String get recapMedalsKicker => 'Полученные медали';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'И ещё $n', one: 'И ещё одна');
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => 'Ты спал';

  @override
  String get recapSleepAvg => 'за ночь в среднем';

  @override
  String recapSleepBest(String value, String date) {
    return 'Лучшая ночь: $value, $date';
  }

  @override
  String get recapCardSummary => 'Итоги';

  @override
  String get recapCardCalendar => 'Календарь';

  @override
  String get recapCardLift => 'Упражнение';

  @override
  String get recapPeakKicker => 'Твоя самая тяжёлая тренировка';

  @override
  String get recapTickPeak => 'Тренировка';

  @override
  String get recapFreshKicker => 'Впервые в этом месяце';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'новых упражнения',
      many: 'новых упражнений',
      few: 'новых упражнения',
      one: 'новое упражнение',
    );
    return '$_temp0';
  }

  @override
  String get recapTickFresh => 'Новое';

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
    return 'Дней подряд: $n, твоя самая длинная серия';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренировки',
      many: '$n тренировок',
      few: '$n тренировки',
      one: '$n тренировка',
    );
    return 'Год назад: $_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return 'В этом месяце забыто: $muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return 'белка в день · цель $goal г';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'В тарелке $n дня',
      many: 'В тарелке $n дней',
      few: 'В тарелке $n дня',
      one: 'В тарелке $n день',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => 'Белок · г/день';

  @override
  String get recapFoodGoalDays => 'Цель выполнена';

  @override
  String get recapFoodWaterLabel => 'Вода/день';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня',
      many: '$n дней',
      few: '$n дня',
      one: '$n день',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => 'Твоя еда месяца';

  @override
  String get onbSpeedTitle => 'Чтобы всё шло плавно';

  @override
  String get onbSpeedWhy =>
      'Похоже, твоему телефону тяжело. Выключи это, и всё станет плавнее: попробуй и посмотри на превью.';

  @override
  String get onbSpeedMotion => 'Анимации';

  @override
  String get onbSpeedBlurHint => 'Матовое стекло за панелями и полосами';

  @override
  String get onbSpeedMotionHint => 'Выезжающие экраны и панели';

  @override
  String get onbSpeedLater => 'Изменить можно в любой момент в Настройки › Общие › Производительность.';

  @override
  String get notifSoundSetting => 'Звуки уведомлений';

  @override
  String get notifSoundRowHint => 'Как звучит каждый тип напоминания';

  @override
  String get notifSoundHint =>
      'Выбери звук для каждого типа напоминания. «С телефона» открывает звуки телефона, и на большинстве телефонов там можно добавить свою песню.';

  @override
  String get notifSoundTrain => 'Тренировки';

  @override
  String get notifSoundFood => 'Еда, добавки и голодание';

  @override
  String get notifSoundFoodOnly => 'Food';

  @override
  String get notifSoundOther => 'Фото и замеры';

  @override
  String get notifSoundNormal => 'Обычный';

  @override
  String get notifSoundPhone => 'С телефона';

  @override
  String get notifSoundSilent => 'Без звука';

  @override
  String get notifSoundPhoneHint => 'Нажми, чтобы послушать. Сохраняется сразу.';

  @override
  String get notifSoundMore => 'Другой файл…';

  @override
  String get notifSoundChange => 'Изменить';

  @override
  String get workoutNoteAdd => 'Закреплённая заметка: сиденье, хват, тренажёр…';

  @override
  String get autoProgressSetting => 'Автопрогрессия';

  @override
  String get autoProgressRowHint => 'Что она предлагает на следующий раз';

  @override
  String get autoProgressOff => 'Выключена';

  @override
  String get autoProgressWeight => 'Добавлять вес';

  @override
  String get autoProgressReps => 'Добавлять повторы';

  @override
  String get autoProgressHint =>
      'Когда ты начинаешь тренировку, StrideLift заполняет следующий шаг для каждого упражнения. С «Добавлять повторы» ты добавляешь один повтор на подход до 12, потом вес растёт и ты снова начинаешь с 8. Каждое упражнение всё равно можно настроить на его странице.';

  @override
  String get noteFolders => 'Папки';

  @override
  String get noteFolderNew => 'Новая папка';

  @override
  String get noteFolderEdit => 'Изменить папку';

  @override
  String get noteFolderName => 'Название папки';

  @override
  String get noteFolderLabel => 'Папка';

  @override
  String get noteFolderNone => 'Без папки';

  @override
  String get noteFolderDelete => 'Удалить папку?';

  @override
  String get noteFolderDeleteBody => 'Заметки останутся: они просто выйдут из папки.';

  @override
  String get foodArchivedToast => 'Продукт в архиве';

  @override
  String get planArchivedToast => 'План в архиве';

  @override
  String get suppArchivedToast => 'Добавка в архиве';

  @override
  String get voiceSetting => 'Голос тренировки';

  @override
  String get voiceSettingHint => 'Называет следующий подход и отсчитывает конец отдыха голосом телефона';

  @override
  String get voiceHello => 'Голос включён';

  @override
  String voiceRest(String time) {
    return 'Отдых $time.';
  }

  @override
  String voiceNext(String name, String load) {
    return 'Дальше: $name, $load.';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$reps повторов с $weight';
  }

  @override
  String voiceReps(int reps) {
    return '$reps повторов';
  }

  @override
  String get voiceGo => 'Поехали!';

  @override
  String get deloadSetting => 'Разгрузочная неделя';

  @override
  String get deloadOff => 'Никогда';

  @override
  String deloadEvery(int weeks) {
    return 'Каждые $weeks нед.';
  }

  @override
  String get deloadHint =>
      'Раз в несколько недель лёгкая неделя для восстановления: половина подходов и на 10 % меньше вес. Эта неделя не засчитывается в прогрессию.';

  @override
  String get deloadRowHint => 'Лёгкая неделя раз в несколько недель';

  @override
  String get deloadNow => 'Разгрузочная неделя';

  @override
  String get deloadNowHint => 'Сегодня половина подходов и на 10 % меньше вес';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Через $weeks недели',
      many: 'Через $weeks недель',
      few: 'Через $weeks недели',
      one: 'На следующей неделе',
      zero: 'На этой неделе',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => 'Тренироваться как обычно';

  @override
  String get voiceSheetTitle => 'Как работает голос';

  @override
  String get voicePointRest => 'Когда ты отмечаешь подход, он называет время отдыха и что будет дальше.';

  @override
  String get voicePointCount => 'Он считает 3, 2, 1 в конце отдыха и зовёт тебя обратно.';

  @override
  String get voicePointPhone => 'Он использует голос твоего телефона и звучит поверх музыки.';

  @override
  String get voiceTry => 'Проверить голос';

  @override
  String get voiceNoEngine => 'На твоём телефоне не включён синтезатор речи.';

  @override
  String get voiceNoLang => 'Нет голоса для твоего языка. Скачай его в настройках голоса телефона.';

  @override
  String get voiceOpenSettings => 'Настройки голоса';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минуты',
      many: '$count минут',
      few: '$count минуты',
      one: '1 минута',
    );
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунды',
      many: '$count секунд',
      few: '$count секунды',
      one: '1 секунда',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnd => 'и';

  @override
  String get repRecordsTitle => 'Лучший вес по повторам';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'капсулы',
      many: 'капсул',
      few: 'капсулы',
      one: 'капсула',
    );
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'таблетки',
      many: 'таблеток',
      few: 'таблетки',
      one: 'таблетка',
    );
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'мерной ложки',
      many: 'мерных ложек',
      few: 'мерные ложки',
      one: 'мерная ложка',
    );
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'капли',
      many: 'капель',
      few: 'капли',
      one: 'капля',
    );
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'порции',
      many: 'порций',
      few: 'порции',
      one: 'порция',
    );
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'МЕ';

  @override
  String get suppLeft => 'Остаток';

  @override
  String get suppLeftHint => 'Необязательно';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Хватит на $n дня',
      many: 'Хватит на $n дней',
      few: 'Хватит на $n дня',
      one: 'Хватит на $n день',
    );
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня',
      many: '$n дней',
      few: '$n дня',
      one: '$n день',
    );
    return '$_temp0';
  }

  @override
  String get suppRanOut => 'Закончилось';

  @override
  String get lightSession => 'Лёгкая тренировка';

  @override
  String get lightSessionHint => 'Сохраняется в истории и статистике, но не меняет твои следующие цели.';

  @override
  String get lightSessionNote => 'Не засчитывается в прогрессию';

  @override
  String get lightSessionOff => 'Выключить';

  @override
  String get eachSideRepsHint =>
      'Записывай повторы левой и правой стороны отдельно. Прогрессия ориентируется на более слабую сторону.';

  @override
  String get repsLeftCol => 'ПОВТ. Л';

  @override
  String get repsRightCol => 'ПОВТ. П';

  @override
  String get repsLeftTitle => 'ПОВТОРЫ СЛЕВА';

  @override
  String get repsRightTitle => 'ПОВТОРЫ СПРАВА';

  @override
  String sidesReps(int l, int r) {
    return 'Л$l П$r';
  }

  @override
  String get progSchemeTitle => 'Прогрессия веса';

  @override
  String get groupMoveUp => 'Переместить группу вверх';

  @override
  String get groupMoveDown => 'Переместить группу вниз';

  @override
  String get mealAiRow => 'Спросить ИИ';

  @override
  String get mealAiRowHint => 'Скопируй запрос, вставь ответ';

  @override
  String get mealAiTitle => 'Еда с ИИ';

  @override
  String get mealAiSubtitle => 'Works with any chatbot. The app itself never contacts one.';

  @override
  String get mealAiStepAsk => 'Спросить';

  @override
  String get mealAiStepPaste => 'Вставить';

  @override
  String get mealAiWholeDay => 'Весь день';

  @override
  String get mealAiTarget => 'Цель';

  @override
  String mealAiLeft(String kcal, int protein) {
    return 'Сегодня у тебя осталось $kcal и $protein г белка';
  }

  @override
  String get mealAiStyle => 'Твой вкус';

  @override
  String get mealAiTagProtein => 'Много белка';

  @override
  String get mealAiTagVeggie => 'Вегетарианское';

  @override
  String get mealAiTagVegan => 'Веганское';

  @override
  String get mealAiTagNoGluten => 'Без глютена';

  @override
  String get mealAiTagNoLactose => 'Без лактозы';

  @override
  String get mealAiTagQuick => 'Быстро';

  @override
  String get mealAiTagNoCook => 'Без готовки';

  @override
  String get mealAiTagCheap => 'Бюджетно';

  @override
  String get mealAiNotesHint => 'Дома есть… Не люблю… аллергии…';

  @override
  String get mealAiOptions => 'Варианты';

  @override
  String get mealAiCopy => 'Скопировать запрос';

  @override
  String get mealAiCopied => 'Запрос скопирован';

  @override
  String get mealAiCopiedHint => 'Вставь его в свой ИИ и вернись сюда с ответом';

  @override
  String get mealAiShowText => 'Показать запрос';

  @override
  String get mealAiHideText => 'Скрыть запрос';

  @override
  String get mealAiPasteHint => 'Вставь сюда ответ ИИ';

  @override
  String get mealAiReview => 'Проверить ответ';

  @override
  String get mealAiUnreadable => 'Я не нашёл в этом тексте ни одного продукта';

  @override
  String get mealAiUnreadableHint => 'Попроси ИИ прислать только JSON, одним блоком кода, в формате запроса.';

  @override
  String get mealAiCopyFix => 'Скопировать эту фразу';

  @override
  String mealAiOption(int n) {
    return 'Вариант $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return 'Добавить в: $meal';
  }

  @override
  String get mealAiAddDay => 'Добавить на сегодня';

  @override
  String get mealAiAddPick => 'Добавить';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Добавлено $n продукта',
      many: 'Добавлено $n продуктов',
      few: 'Добавлено $n продукта',
      one: 'Добавлен $n продукт',
    );
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => 'Сохранить как рецепт';

  @override
  String get mealAiSavePlan => 'Сохранить как план';

  @override
  String get mealAiRecipeSaved => 'Рецепт сохранён';

  @override
  String get mealAiPlanSaved => 'План сохранён';

  @override
  String get mealAiFlagEstimated => 'Оценка ИИ';

  @override
  String get mealAiFlagAdjusted => 'Калории исправлены по макросам';

  @override
  String get mealAiFlagDoubtful => 'Не сходится, проверь';

  @override
  String get mealAiFlagNoValues => 'Нет пищевой ценности';

  @override
  String get mealAiFlagNoAmount => 'Количество не указано';

  @override
  String get mealAiTruncated => 'Похоже, ответ обрезан. Я оставил полные продукты.';

  @override
  String get mealAiAmount => 'Количество';

  @override
  String mealAiTargetLine(String kcal) {
    return 'Цель $kcal';
  }

  @override
  String get mealAiNothingChosen => 'Включи хотя бы один продукт';

  @override
  String get cholesterolLabel => 'Холестерин';

  @override
  String get mealAiFlagMatched => 'Такой же, как сохранённый продукт';

  @override
  String get mealAiNotSame => 'Не то же самое';

  @override
  String get homeOrderRow => 'Порядок разделов';

  @override
  String get homeOrderHint => 'Удерживай и перетаскивай, чтобы изменить порядок на Главной.';

  @override
  String get homeOrderFolders => 'Ярлыки';

  @override
  String get equipNew => 'Новое';

  @override
  String get equipNewTitle => 'Новый инвентарь';

  @override
  String get equipNewHint => 'напр. Атлетический пояс';

  @override
  String get homeOrderWeekdays => 'Отметки недели';

  @override
  String get repsMaxTitle => 'Повторов до';

  @override
  String get repsRangeHint => 'Удерживай повторы, чтобы задать диапазон, например 8-12.';

  @override
  String get repsRangeClear => 'Убрать диапазон';

  @override
  String get noteLinksLabel => 'ССЫЛКИ';

  @override
  String get noteLinkAdd => 'Добавить ссылку';

  @override
  String get noteLinkEdit => 'Изменить ссылку';

  @override
  String get noteLinkNameHint => 'Название';

  @override
  String get noteLinkUrlHint => 'Веб-адрес';

  @override
  String get noteLinkInvalid => 'Этот адрес выглядит неправильно';

  @override
  String get changeRest => 'Отдых между упражнениями';

  @override
  String get changeRestHint => 'После последнего подхода, перед следующим упражнением';

  @override
  String get notifSuppTake => 'Принято';

  @override
  String get sideRest => 'Отдых между сторонами';

  @override
  String get sideRestHint => 'Упражнения на каждую сторону: первая ✓ завершает одну сторону';

  @override
  String get gfxCompat => 'Совместимая графика';

  @override
  String get gfxCompatHint =>
      'Для телефонов, где буквы выглядят сломанными. Размытие остаётся, некоторые эффекты упрощаются';

  @override
  String get gfxRestartTitle => 'Перезапустить StrideLift?';

  @override
  String get gfxRestartBody =>
      'Приложение закроется и откроется снова, чтобы изменить способ отрисовки экрана. Ничего сохранённого не пропадёт.';

  @override
  String get gfxRestart => 'Перезапустить';

  @override
  String get webSynced => 'Обновлено изменениями с другого устройства';

  @override
  String get webSyncedPhone => 'Изменения с телефона уже здесь';

  @override
  String get webWelcomeBlurb =>
      'Всё остаётся на твоём собственном сервере. Без аккаунта, без облака, без оплаты.';

  @override
  String get webOwnServer => 'Твой сервер, твои правила';

  @override
  String get webOwnServerWhy =>
      'Без аккаунтов и чужого облака. Твои данные живут там, где ты это запускаешь.';

  @override
  String get webServerSaved => 'Сохранено на твоём сервере';

  @override
  String get webServerOffline => 'Нет связи с твоим сервером';

  @override
  String get webServerLocal => 'Сохранено в этом браузере';

  @override
  String get webServerTitle => 'Твой сервер';

  @override
  String webPhoneLast(String date) {
    return 'Последняя копия с телефона: $date';
  }

  @override
  String get webPhoneNone => 'Копий с телефона пока нет';

  @override
  String get webPhoneScan => 'Забрать с телефона';

  @override
  String get webPhoneExport => 'Отправить на телефон';

  @override
  String get webPhoneExportDone => 'Оставлено в общей папке. Телефон заберёт это при синхронизации';

  @override
  String get webPhoneImported => 'Изменения с телефона уже здесь';

  @override
  String get webPhoneNothing => 'С телефона ничего нового';

  @override
  String get webPhoneHow =>
      'Включи на телефоне автокопию в папку, которую синхронизируешь через Syncthing. Сервер и телефон сами забирают изменения друг друга, а объединение никогда ничего не удаляет.';

  @override
  String get webPhoneGuide => 'Как это настроить';

  @override
  String get webSignOut => 'Выйти';

  @override
  String get wearSyncTitle => 'Телефон';

  @override
  String get wearSyncNever => 'Ещё не синхронизировано';

  @override
  String wearSyncLast(String when) {
    return 'Синхронизировано $when';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренировки ждут отправки на телефон',
      many: '$n тренировок ждут отправки на телефон',
      few: '$n тренировки ждут отправки на телефон',
      one: '$n тренировка ждёт отправки на телефон',
    );
    return '$_temp0';
  }

  @override
  String get wearSyncNow => 'Синхронизировать';

  @override
  String get wearSyncHow => 'На телефоне включи Настройки › Часы Wear OS и открой StrideLift на обоих.';

  @override
  String get routinesOrder => 'Изменить порядок программ';

  @override
  String get routinesOrderHint => 'Перетаскивай, чтобы поменять порядок.';

  @override
  String get webPhoneOff => 'Синхронизация с телефоном на этом сервере выключена';

  @override
  String get toolGroupBody => 'Тело';

  @override
  String get toolNameProtein => 'Белок';

  @override
  String get toolTitleProtein => 'Белок в день';

  @override
  String get toolDescProtein => 'Сколько белка в день';

  @override
  String get toolHintProtein => 'Граммов в день, разделённых на приёмы пищи';

  @override
  String get proteinGoalLabel => 'Цель';

  @override
  String get proteinExplain =>
      'Основано на диапазоне, с которым согласно большинство исследований для тех, кто тренируется: больше, когда худеешь, чтобы сохранить мышцы. Превышать его безопасно, просто пользы немного.';

  @override
  String protToolWhy(String g) {
    return '$g g for each kg of body weight, the same rule as My plan. More when you lose weight or train for muscle. Extra body fat counts only in part.';
  }

  @override
  String get bmiGrowing =>
      'The usual BMI groups are for adults from 18. Under 18, BMI is read by age and with a parent. A nurse or doctor can help you with it.';

  @override
  String get toolNameWater => 'Вода';

  @override
  String get toolTitleWater => 'Вода в день';

  @override
  String get toolDescWater => 'Сколько пить в день';

  @override
  String get toolHintWater => 'Литров в день, с учётом еды';

  @override
  String get waterTrainingLabel => 'Тренировка в день';

  @override
  String get waterExplain =>
      'Около 35 мл на килограмм веса тела, плюс немного за каждую минуту тренировки. В жару пей больше.';

  @override
  String get autoBackupSync => 'Синхронизировать сейчас';

  @override
  String get autoBackupMerged => 'Изменения с других устройств уже здесь';

  @override
  String get autoBackupShareHint =>
      'Share this folder with Syncthing and each device brings in what the others leave here.';

  @override
  String get autoBackupKeepSync => 'Keep devices in sync';

  @override
  String get autoBackupKeepSyncHint => 'Saves after each change and checks the folder every few minutes';

  @override
  String get webPhoneFolder => 'Общая папка';

  @override
  String get webPhoneFolderHow =>
      'Выбирается при установке сервера. Чтобы изменить, задай GYMMANE_SYNC в файле .env сервера и перезапусти его.';

  @override
  String get webPhoneOffHow =>
      'Чтобы включить, убери GYMMANE_SYNC=off из файла .env сервера и перезапусти его.';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Синхронизировано $n телефона',
      many: 'Синхронизировано $n телефонов',
      few: 'Синхронизировано $n телефона',
      one: 'Синхронизирован $n телефон',
      zero: 'Ни один телефон ещё не синхронизировался',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return 'Не удалось прочитать папку: $error';
  }

  @override
  String get duplicateExercise => 'Дублировать';

  @override
  String exerciseCopyName(String name) {
    return '$name (копия)';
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
  String get keepCounting => 'Считать дальше';

  @override
  String get keepCountingHint => 'Сигналит на твоём времени и идёт дальше, пока не остановишь';

  @override
  String get holdOvertime => 'Сверх времени';

  @override
  String get pairSetting => 'Пара гантелей';

  @override
  String get pairSettingHint => 'Записывай вес одной. Объём считает обе.';

  @override
  String get helpCommon => 'Частые вопросы';

  @override
  String get helpQuestions => 'Вопросы';

  @override
  String get helpNoResults => 'Ничего не нашлось. Попробуй другое слово';

  @override
  String get helpLbQ => 'Можно ли использовать фунты только для одного упражнения?';

  @override
  String helpLbA(String option) {
    return 'Да. Во время тренировки открой меню ⋯ упражнения и выбери «$option».';
  }

  @override
  String get helpSupersetQ => 'Как сделать суперсет?';

  @override
  String get helpSupersetA =>
      'В редакторе программы нажми на связь между двумя упражнениями, чтобы соединить их.';

  @override
  String get helpRangeQ => 'Как задать диапазон повторений, например 8-12?';

  @override
  String get helpRangeA => 'В редакторе программы зажми повторения.';

  @override
  String get helpRestQ => 'Может ли у каждого упражнения быть свой отдых?';

  @override
  String helpRestA(String settings, String rest, String section) {
    return 'Да: открой упражнение › $settings › $rest. Отдых по умолчанию в Настройках › $section.';
  }

  @override
  String get helpSidesQ => 'Как записывать левую и правую сторону отдельно?';

  @override
  String helpSidesA(String settings, String sides) {
    return 'Открой упражнение › $settings › $sides.';
  }

  @override
  String get helpPairQ => 'Гантели: записывать одну или обе?';

  @override
  String helpPairA(String pair) {
    return 'Одну. Включи «$pair» в настройках упражнения, и объём посчитает обе.';
  }

  @override
  String get helpKeepQ => 'Может ли подход на время идти дольше?';

  @override
  String helpKeepA(String keep) {
    return 'Да: включи «$keep» в настройках упражнения. Сигналит на твоём времени и считает дальше, пока не остановишь.';
  }

  @override
  String get helpDayOffQ => 'Как отметить день отдыха, болезни или поездки?';

  @override
  String get helpDayOffA => 'На главной зажми день в своей неделе. Серия и напоминание его не тронут.';

  @override
  String get helpImportQ => 'Можно перенести тренировки из Hevy, Strong или другого приложения?';

  @override
  String helpImportA(String section, String row) {
    return 'Да: Настройки › $section › $row. Ещё читает FitNotes, Fitbod, JEFIT, StrongLifts, Liftosaur и Lyfta.';
  }

  @override
  String get helpPhoneQ => 'Как перенести данные на новый телефон?';

  @override
  String helpPhoneA(String section, String import) {
    return 'Экспортируй копию в Настройках › $section и открой её на новом телефоне через «$import».';
  }

  @override
  String get helpSlowQ => 'Приложение тормозит на моём телефоне';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return 'Настройки › $section › $perf › $lite. Это выключает размытие, самую тяжёлую часть.';
  }

  @override
  String get helpStreakQ => 'Why did my streak break?';

  @override
  String helpStreakA(String section, String row) {
    return 'With a weekly plan, a planned day without a workout breaks it. Mark the day off with a long press on Home, or set Settings › $section › $row to weeks or your weekly goal.';
  }

  @override
  String get helpPlatesQ => 'Сколько блинов вешать на гриф?';

  @override
  String helpPlatesA(String tool, String places) {
    return 'Используй «$tool» в Инструментах. Блины и гриф твоего зала задаются в «$places».';
  }

  @override
  String get helpRaceQ => 'Как сравнить себя с прошлой тренировкой?';

  @override
  String helpRaceA(String race) {
    return 'Во время тренировки нажми на плашку сверху: «$race».';
  }

  @override
  String get helpFastQ => 'Я забыл закончить голодание';

  @override
  String helpFastA(String adjust) {
    return 'Закончи его и нажми «$adjust» в уведомлении или нажми на голодание в окне голодания, чтобы поменять время.';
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
  String get helpGo => 'Показать';

  @override
  String get helpHomeOrderQ => 'Можно поменять порядок на главной?';

  @override
  String helpHomeOrderA(String section, String row) {
    return 'Да: Настройки › $section › «$row». Зажми и перетаскивай разделы или выключи те, которыми не пользуешься.';
  }

  @override
  String get helpCustomQ => 'Можно создать своё упражнение?';

  @override
  String helpCustomA(String button) {
    return 'Да: в Упражнениях нажми «$button». Выбираешь название, мышцы и инвентарь, и оно работает как любое другое.';
  }

  @override
  String get helpWarmupQ => 'Может ли приложение само добавить разминочные подходы?';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return 'Да: открой упражнение › $settings › «$warm». Чтобы посчитать вручную, используй «$tool» в Инструментах.';
  }

  @override
  String get helpPassQ => 'Можно хранить карту зала в приложении?';

  @override
  String helpPassA(String row, String section) {
    return 'Да: «$row» в Настройках › $section. Показывает штрихкод или QR-код для входа.';
  }

  @override
  String get helpStepsQ => 'Почему я не вижу свои шаги?';

  @override
  String helpStepsA(String row, String section) {
    return 'Шаги берутся из Health Connect, который есть в Android 14 и новее. На старых телефонах его нет. Если он у тебя есть, включи «$row» в Настройках › $section.';
  }

  @override
  String get helpNfcQ => 'Можно начать тренировку касанием телефона?';

  @override
  String helpNfcA(String row, String section) {
    return 'Да, с NFC-меткой: «$row» в Настройках › $section. Приклей её в зале, и касание откроет сегодняшнюю тренировку.';
  }

  @override
  String get helpCleanQ => 'Как сделать экран Питания чище?';

  @override
  String helpCleanA(String button) {
    return 'В Питании нажми кнопку с ползунками сверху («$button») и выключи то, что не отслеживаешь.';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return 'Также работают $muscles';
  }

  @override
  String get wearSyncAllow => 'Разрешить Bluetooth';

  @override
  String get wearSyncSearching => 'Ищу телефон…';

  @override
  String get wearSyncNotFound => 'Телефон не найден';

  @override
  String get wearSyncBluetoothOff => 'Bluetooth выключен';

  @override
  String get watchRow => 'Часы Wear OS';

  @override
  String get watchTitle => 'Часы Wear OS';

  @override
  String get watchSubtitle => 'Программы на запястье, тренировки обратно на телефоне';

  @override
  String get watchPoint1 => 'Установи StrideLift на часы';

  @override
  String get watchPoint1Body =>
      'Это то же приложение, что и на телефоне. Нажми, чтобы открыть инструкцию по установке.';

  @override
  String get watchPoint2 => 'Открой StrideLift на обоих';

  @override
  String get watchPoint2Body =>
      'Они синхронизируются сами через Bluetooth, который уже связывает телефон и часы. Без интернета.';

  @override
  String get watchPoint3 => 'Тренируйся с часами';

  @override
  String get watchPoint3Body =>
      'То, что делаешь на часах, попадает на телефон, когда оба снова будут открыты.';

  @override
  String get watchUse => 'Синхронизация с часами';

  @override
  String get watchUseHint => 'Только если у тебя есть часы. Попросит доступ к Bluetooth';

  @override
  String get watchTurnOnBluetooth => 'Включить Bluetooth';

  @override
  String get watchSyncNow => 'Синхронизировать';

  @override
  String get watchSearching => 'Ищу часы…';

  @override
  String get watchSearchingHint => 'Открой StrideLift на часах, если ещё не открыто.';

  @override
  String get watchBluetoothOff => 'Bluetooth выключен.';

  @override
  String get watchNotFound => 'Часы не найдены. Открой на них StrideLift и попробуй снова.';

  @override
  String get watchNever => 'Ещё не синхронизировано.';

  @override
  String watchLast(String when) {
    return 'Синхронизировано $when.';
  }

  @override
  String watchLastWith(String name, String when) {
    return 'Синхронизировано с $name $when.';
  }

  @override
  String get watchTip => 'Бета: ещё проверено не на всех часах. Если не работает, напиши на GitHub.';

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
  String get qsRow => 'Плитки в быстрых настройках';

  @override
  String get qsRowHint => 'Тренировка на сегодня или абонемент, из верхней панели';

  @override
  String get qsTitle => 'Плитки в быстрых настройках';

  @override
  String get qsSubtitle => 'Опустите быстрые настройки и попадайте туда одним нажатием, не ища приложение';

  @override
  String get qsToday => 'Тренировка на сегодня';

  @override
  String get qsTodayHint => 'Как NFC-метка: открывает то, что запланировано на сегодня';

  @override
  String get qsPass => 'Абонемент в зал';

  @override
  String qsPassHint(String name) {
    return 'Открывает $name, чтобы приложить его на входе';
  }

  @override
  String get qsPassNone => 'Сначала добавьте абонемент в зал';

  @override
  String get qsRest => 'День отдыха';

  @override
  String get qsAdd => 'Добавить';

  @override
  String get qsAdded => 'Добавлено';

  @override
  String get qsManual =>
      'Опустите панель быстрых настроек, нажмите на карандаш и перетащите плитку StrideLift к своим.';

  @override
  String get qsPassUse => 'Открывать из быстрых настроек';

  @override
  String get qsPassUseHint => 'Плитка в быстрых настройках открывает этот абонемент';

  @override
  String get measureAbdomen => 'Живот';

  @override
  String get bfNeckBelow => 'Шея (под кадыком)';

  @override
  String get bfAbdomen => 'Живот (на уровне пупка)';

  @override
  String get bfWaistNarrow => 'Талия (самое узкое место)';

  @override
  String get bfHipWide => 'Бёдра (самое широкое место)';

  @override
  String get measureBp => 'Давление';

  @override
  String get measureLeft => 'Левая';

  @override
  String get measureRight => 'Правая';

  @override
  String get measureLeftShort => 'Л';

  @override
  String get measureRightShort => 'П';

  @override
  String get measureOneValue => 'Одно значение';

  @override
  String get measureNoteHint => 'Заметка (необязательно)';

  @override
  String get bpHigh => 'Систолическое';

  @override
  String get bpLow => 'Диастолическое';

  @override
  String get bpPulse => 'Пульс';

  @override
  String get bpPulseAdd => '+ Пульс';

  @override
  String get autoHold => 'Связывать подходы на время';

  @override
  String get autoHoldHint => 'После отдыха следующий подход на время начнётся сам';

  @override
  String get recoveryTitle => 'Восстановление';

  @override
  String get recoverySettingHint => 'Сауна, холод и дыхание отдельно от силовых';

  @override
  String get recoveryKindSauna => 'Сауна';

  @override
  String get recoveryKindCold => 'Холодная ванна';

  @override
  String get recoveryKindContrast => 'Контраст';

  @override
  String get recoveryKindBreath => 'Дыхание';

  @override
  String get recoveryDescSauna => 'Время, жар и заходы';

  @override
  String get recoveryDescCold => 'Ледяная ванна или холодный душ';

  @override
  String get recoveryDescContrast => 'Жар и холод, заход за заходом';

  @override
  String get recoveryDescBreath => 'С подсказками, чтобы всё замедлить';

  @override
  String get recoveryThisWeek => 'На этой неделе';

  @override
  String get recoveryHeat => 'Жар';

  @override
  String get recoveryCold => 'Холод';

  @override
  String get recoveryLog => 'Записать';

  @override
  String get recoveryRecent => 'Последние';

  @override
  String get recoveryEmpty =>
      'Пока ничего. Запиши сауну, холодную ванну или пару минут дыхания: это хранится отдельно от тренировок.';

  @override
  String get recoveryMinutes => 'Минуты';

  @override
  String get recoveryTemp => 'Температура';

  @override
  String get recoveryRounds => 'Заходы';

  @override
  String get recoveryAdd => 'Добавить';

  @override
  String get recoveryNoteHint => 'Как ощущения? (необязательно)';

  @override
  String get recoveryTimer => 'Засечь время';

  @override
  String get recoveryTimerStop => 'Стоп';

  @override
  String get recoveryDeleteTitle => 'Удалить эту запись?';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n заходов',
      few: '$n захода',
      one: '$n заход',
    );
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return '$min мин на этой неделе';
  }

  @override
  String get breathIn => 'Вдох';

  @override
  String get breathHold => 'Задержка';

  @override
  String get breathOut => 'Выдох';

  @override
  String get breathRest => 'Пауза';

  @override
  String get breathBox => 'Квадрат';

  @override
  String get breathRelax => 'Расслабление';

  @override
  String get breathEven => 'Ровное';

  @override
  String get breathStart => 'Начать';

  @override
  String get breathAgain => 'Ещё раз';

  @override
  String get breathDone => 'Готово';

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
  String get recoveryGoal => 'Цель';

  @override
  String get recoveryRest => 'Отдых';

  @override
  String get recoveryStart => 'Запустить таймер';

  @override
  String get recoveryJustLog => 'Записать без таймера';

  @override
  String get recoveryWhen => 'When';

  @override
  String get recoveryWhenHelp => 'When was the session?';

  @override
  String get recoveryErrFuture => 'That time hasn\'t come yet';

  @override
  String recoveryRoundOf(int n, int total) {
    return 'Заход $n из $total';
  }

  @override
  String get recoveryPause => 'Пауза';

  @override
  String get recoveryResume => 'Продолжить';

  @override
  String get recoveryNext => 'Дальше';

  @override
  String get recoveryFinish => 'Завершить';

  @override
  String get recoveryOvertime => 'Сверх';

  @override
  String get recoveryFeel => 'Как ощущения?';

  @override
  String get recoveryFeelLow => 'Хуже';

  @override
  String get recoveryFeelHigh => 'Лучше';

  @override
  String get recoveryGoalHeat => 'Цель по жару (минут в неделю)';

  @override
  String get recoveryGoalCold => 'Цель по холоду (минут в неделю)';

  @override
  String recoveryOfGoal(int min) {
    return 'из $min мин на этой неделе';
  }

  @override
  String recoveryBestCold(String time) {
    return 'Самый долгий холод: $time';
  }

  @override
  String recoveryBestHold(String time) {
    return 'Самая долгая задержка: $time';
  }

  @override
  String get recoveryMobility => 'Мобильность и растяжка';

  @override
  String get recoveryMobilityHint => 'Открыть растяжку в библиотеке';

  @override
  String get recoveryTipTitle => 'Перед началом';

  @override
  String get recoveryTipBody =>
      'Пей воду, выходи, если кружится голова, и никогда не делай сильный холод в одиночку. Если есть проблемы с сердцем или давлением, сначала спроси врача.';

  @override
  String get recoveryMinor => 'Under 18? Talk with a parent and your doctor first, and never do this alone.';

  @override
  String get recoveryTipOk => 'Понятно';

  @override
  String get breathRetention => 'Задержка';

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
    return '$breaths глубоких вдохов, потом выдохни и держи, пока комфортно. $rounds заходов.';
  }

  @override
  String get breathRetentionSafe => 'Сидя или лёжа, никогда в воде или за рулём.';

  @override
  String get breathFast => 'Дыши глубоко';

  @override
  String get breathHoldOut => 'Выдохни и держи';

  @override
  String get breathRelease => 'Дыши';

  @override
  String get breathRecover => 'Вдохни и держи';

  @override
  String get bodyLoadSetting => 'Учитывать свой вес';

  @override
  String get bodyLoadSettingHint =>
      'Объём считает твой вес в этот день плюс дополнительный вес (минус помощь в упражнениях с поддержкой). Рекорды по-прежнему считают дополнительный вес.';

  @override
  String get lengthUnitsLabel => 'Замеры тела';

  @override
  String get workoutFullView => 'Полный вид';

  @override
  String routineRepeatTag(int n, int total) {
    return 'Блок $n из $total';
  }

  @override
  String get routineAddAgain => 'Добавить ещё раз';

  @override
  String get routineAddAgainHint => 'Сделать ещё раз позже в этой тренировке, со своими подходами';

  @override
  String get routineAddedAgain => 'Добавлено ещё раз в конец';

  @override
  String get routineAddedAgainHint => 'Перетащи туда, где ты его делаешь';

  @override
  String get restGlowSetting => 'Свет в конце отдыха';

  @override
  String get restGlowHint =>
      'Края экрана светятся, когда отдых закончился, чтобы ты заметил это, даже если не слышишь сигнал';

  @override
  String bodyweightRatio(String x) {
    return 'Твой расчётный 1ПМ — $x× твоего веса';
  }

  @override
  String get healthAddReading => 'Добавить замер';

  @override
  String get healthFromYours => 'Из Health Connect и твоих замеров · последние 30 дней';

  @override
  String get reportKindSummary => 'Сводка';

  @override
  String get reportKindSummaryHint => 'Период с первого взгляда: итоги, рекорды и средние';

  @override
  String get reportKindTraining => 'Тренировки';

  @override
  String get reportKindTrainingHint => 'Для тренера: каждая тренировка с подходами, RPE и заметками';

  @override
  String get reportKindNutrition => 'Питание';

  @override
  String get reportKindNutritionHint => 'Для диетолога: цели, итоги по дням и каждый приём пищи';

  @override
  String get reportKindFull => 'Всё';

  @override
  String get reportKindFullHint => 'Тренировки, питание, тело и здоровье по дням';

  @override
  String get reportKindFullNoFoodHint => 'Тренировки, тело и здоровье по дням';

  @override
  String get reportKickerTraining => 'ПОДРОБНЫЙ ОТЧЁТ О ТРЕНИРОВКАХ';

  @override
  String get reportKickerNutrition => 'ОТЧЁТ О ПИТАНИИ';

  @override
  String get reportKickerFull => 'ПОЛНЫЙ ОТЧЁТ';

  @override
  String get reportWorkoutLog => 'Журнал тренировок';

  @override
  String get reportFoodLog => 'Журнал питания';

  @override
  String get reportDayByDay => 'По дням';

  @override
  String get reportGoalsLabel => 'Цель на день';

  @override
  String get reportGoalsRest => 'Цель в дни отдыха';

  @override
  String get reportKcalOnTarget => 'Дни в пределах 10 % от цели по калориям';

  @override
  String get reportProteinMet => 'Дни с выполненной целью по белку';

  @override
  String get reportDailyTotals => 'Итоги по дням';

  @override
  String get reportDateCol => 'ДАТА';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n замеров',
      few: '$n замера',
      one: '$n замер',
    );
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => 'Здоровье · среднее за день';

  @override
  String get reportBodyHealth => 'Тело и здоровье';

  @override
  String get reportCopyMarkdown => 'Копировать как Markdown';

  @override
  String reportDetailCap(int n) {
    return 'Подробные отчёты охватывают до $n дней, заканчивая последним выбранным днём.';
  }

  @override
  String get nutritionCopyDay => 'Копировать день';

  @override
  String get nutritionCopyFood => 'Только еда';

  @override
  String get nutritionCopyFoodHint => 'Приёмы пищи, продукты, калории и макро';

  @override
  String get nutritionCopyAll => 'Весь день';

  @override
  String get nutritionCopyAllHint => 'А также тренировка, вес и данные о здоровье';

  @override
  String get routineGroupHint =>
      'Группа — это папка для сортировки программ. Упражнения остаются в программе.';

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
  String get trendFullView => 'Полный вид';

  @override
  String get trendTop => 'Самый тяжёлый подход';

  @override
  String get trendTopAssisted => 'Меньше всего помощи';

  @override
  String get trendReps => 'Больше всего повторений';

  @override
  String get trendVolume => 'Объём';

  @override
  String get trendTotalReps => 'Всего повторений';

  @override
  String get trendSlope => 'Тренд';

  @override
  String get trendFlat => 'Стабильно';

  @override
  String trendUpMonth(String v) {
    return 'Рост примерно на $v в месяц';
  }

  @override
  String trendDownMonth(String v) {
    return 'Спад примерно на $v в месяц';
  }

  @override
  String trendUpWeek(String v) {
    return 'Рост примерно на $v в неделю';
  }

  @override
  String trendDownWeek(String v) {
    return 'Спад примерно на $v в неделю';
  }

  @override
  String get trendFlatLine => 'Стабильно за этот период';

  @override
  String trendPerMonth(String v) {
    return '$v/мес';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/нед';
  }

  @override
  String get trendLineHint => 'Пунктир — это твой тренд. Проведи по графику, чтобы увидеть каждый день.';

  @override
  String get trendNeedMore => 'Запиши это ещё пару раз за период, чтобы увидеть тренд.';

  @override
  String get muscleGoalsHint =>
      'Сколько тяжёлых подходов ты хочешь на каждую мышцу. Выбери уровень для всех, затем настрой отдельные мышцы.';

  @override
  String get muscleGoalsAll => 'Все мышцы';

  @override
  String get muscleLevelKeep => 'Поддержание';

  @override
  String get muscleLevelLight => 'Лёгкий';

  @override
  String get muscleLevelStandard => 'Стандарт';

  @override
  String get muscleLevelHigh => 'Высокий';

  @override
  String get muscleLevelMax => 'Очень высокий';

  @override
  String get muscleGoalsWeek => 'В неделю';

  @override
  String get muscleGoalsMonth => 'В месяц';

  @override
  String get muscleGoalOff => 'Не тренирую';

  @override
  String get muscleGoalReset => 'Как у всех';

  @override
  String get muscleGoalsEdit => 'Цели';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$done из $goal';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$n из $total мышц в цели';
  }

  @override
  String get addMusclesWidget => 'Добавить виджет подходов по мышцам';

  @override
  String get widgetHintMuscles => 'Твои подходы за неделю по каждой мышце, списком';

  @override
  String get bodyShareSetting => 'Доля веса тела';

  @override
  String get bodyShareHint =>
      'Какую часть веса ты двигаешь. Отжимания около 65 %, подтягивания и приседания 100 %.';

  @override
  String bodyShareCustom(int percent) {
    return 'Своё значение · нажми, чтобы вернуть $percent %';
  }

  @override
  String get recoveryAdjust => 'Настроить';

  @override
  String get recoverySpeedTitle => 'Твоё восстановление';

  @override
  String get recoverySpeedHint => 'Если карта говорит, что мышца готова, а она ещё болит, выбери Медленно.';

  @override
  String get recoverySpeedLabel => 'Как быстро ты восстанавливаешься';

  @override
  String get recoverySpeedFast => 'Быстро';

  @override
  String get recoverySpeedNormal => 'Нормально';

  @override
  String get recoverySpeedSlow => 'Медленно';

  @override
  String get recoveryHowItWorks =>
      'Учитывается каждый подход с повторениями, насколько он был тяжёлым для тебя (по сравнению с твоим лучшим результатом в упражнении) и записанное усилие: подход до отказа утомляет больше, чем с 3 повторениями в запасе, а долгая тренировка проходит дольше.';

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
  String get trendChange => 'Изменение за период';

  @override
  String get trendCount => 'Записи';

  @override
  String get trendLow => 'Минимум';

  @override
  String get dayTapHint => 'Нажми на упражнение или время, чтобы исправить.';

  @override
  String get forgotEndTitle => 'Забыл завершить?';

  @override
  String forgotEndBody(String time) {
    return 'Твой последний подход был в $time. Если ты закончил тогда, заверши тренировку в это время, чтобы длительность была верной.';
  }

  @override
  String forgotEndAction(String time) {
    return 'Завершить в $time';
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
