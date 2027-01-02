// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get languageName => 'বাংলা';

  @override
  String vsLastMonthLabel(String pct) {
    return 'গত মাসের তুলনায় $pct%';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return 'লেভেল $level · $streak';
  }

  @override
  String get save => 'সেভ করো';

  @override
  String get cancel => 'বাতিল';

  @override
  String get cancelCaps => 'বাতিল';

  @override
  String get deleteCaps => 'মুছে ফেলো';

  @override
  String get done => 'হয়ে গেছে';

  @override
  String get set => 'সেট';

  @override
  String get home => 'হোম';

  @override
  String get progress => 'অগ্রগতি';

  @override
  String get exercises => 'ব্যায়াম';

  @override
  String get settings => 'সেটিংস';

  @override
  String get today => 'আজ';

  @override
  String get thisWeek => 'এই সপ্তাহ';

  @override
  String get recommended => 'প্রস্তাবিত';

  @override
  String get goal => 'লক্ষ্য';

  @override
  String get volume => 'ভলিউম';

  @override
  String get setsToday => 'আজকের সেট';

  @override
  String get prs => 'PR';

  @override
  String get todaysFocus => 'আজকের ফোকাস';

  @override
  String get todaysRoutine => 'আজকের রুটিন';

  @override
  String get startWorkout => 'ওয়ার্কআউট শুরু করো';

  @override
  String get routines => 'রুটিন';

  @override
  String get tools => 'টুলস';

  @override
  String get firstSessionHint => 'তোমার পেশি বেছে নাও আর প্রথম সেশন লিখে রাখো';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি ব্যায়াম',
      one: '$nটি ব্যায়াম',
    );
    return '$_temp0';
  }

  @override
  String get pushDay => 'পুশ ডে';

  @override
  String get pullDay => 'পুল ডে';

  @override
  String get legDay => 'লেগ ডে';

  @override
  String get pushFocus => 'বুক · কাঁধ · ট্রাইসেপস';

  @override
  String get pullFocus => 'পিঠ · বাইসেপস · ট্র্যাপস';

  @override
  String get legFocus => 'কোয়াড · হ্যামস্ট্রিং · গ্লুট';

  @override
  String get train => 'ট্রেনিং';

  @override
  String get step1 => 'ধাপ 1 / 2';

  @override
  String get step2 => 'ধাপ 2 / 2';

  @override
  String get chooseFocus => 'তোমার ফোকাস বেছে নাও';

  @override
  String get buildSession => 'তোমার সেশন সাজাও';

  @override
  String get tapMuscles => 'যে পেশিগুলো ট্রেন করতে চাও সেগুলোতে ট্যাপ করো, সামনে আর পেছনে।';

  @override
  String get continueBtn => 'এগিয়ে যাও';

  @override
  String get nothingForFocus => 'এই ফোকাসের জন্য এখনও কিছু নেই';

  @override
  String get goBackPick => 'ফিরে যাও আর এমন একটা পেশি বেছে নাও যার ব্যায়াম তোমার লাইব্রেরিতে আছে।';

  @override
  String pickedHint(int n) {
    return 'আমরা তোমার জন্য একটা সেশন বেছে দিয়েছি। $nটির যেকোনোটা যোগ বা বাদ দিতে ট্যাপ করো।';
  }

  @override
  String get pickAnExercise => 'একটা ব্যায়াম বেছে নাও';

  @override
  String get searchAllExercises => 'যেকোনো ব্যায়াম খোঁজো…';

  @override
  String get noExercisesMatch => 'কোনো ব্যায়াম মেলেনি';

  @override
  String get createItInstead => 'বরং নিজের ব্যায়াম হিসেবে বানাও';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি ব্যায়াম',
      one: '$nটি ব্যায়াম',
    );
    return 'শুরু · $_temp0';
  }

  @override
  String get inProgress => 'চলছে';

  @override
  String get paused => 'থামানো';

  @override
  String get last => 'শেষবার';

  @override
  String get rest => 'বিশ্রাম';

  @override
  String get skip => 'বাদ দাও';

  @override
  String get addSet => '+ সেট যোগ করো';

  @override
  String get finishSession => 'সেশন শেষ করো';

  @override
  String get setDone => 'সেট শেষ';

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
  String get nextExercise => 'পরের ব্যায়াম';

  @override
  String get dropExerciseAction => 'ব্যায়াম বাদ দাও';

  @override
  String get restOff => 'বন্ধ';

  @override
  String get miniRest => 'রেস্ট-পজ আর ক্লাস্টার বিশ্রাম';

  @override
  String get miniRestHint => 'রেস্ট-পজ বা ক্লাস্টার সেটের আগে';

  @override
  String get gymPass => 'জিম পাস';

  @override
  String get gymPassEmpty => 'তোমার জিমের কোড এখানে রাখো আর কার্ড ছাড়াই ঢোকো';

  @override
  String get gymPassAdd => 'পাস যোগ করো';

  @override
  String get gymPassScan => 'কোডের ছবি তোলো';

  @override
  String get gymPassScanHint => 'ফোনের ক্যামেরা দিয়ে';

  @override
  String get gymPassPhoto => 'ছবি বা স্ক্রিনশট থেকে';

  @override
  String get gymPassPhotoHint => 'যেমন, তোমার জিমের অ্যাপের স্ক্রিনশট';

  @override
  String get gymPassType => 'নম্বরটা টাইপ করো';

  @override
  String get gymPassTypeHint => 'বারকোডের জন্য: এর নিচে ছাপা নম্বর';

  @override
  String get gymPassNotFound => 'ওই ছবিতে কোনো QR কোড নেই। আরও স্পষ্ট ছবি দাও বা নম্বরটা টাইপ করো।';

  @override
  String get gymPassName => 'জিমের নাম';

  @override
  String get gymPassDefaultName => 'আমার জিম';

  @override
  String get gymPassCode => 'কোড';

  @override
  String get gymPassFormat => 'কোডের ধরন';

  @override
  String get gymPassInvalid => 'ওই নম্বর এই কোডের ধরনের সাথে মেলে না';

  @override
  String get gymPassShowHint => 'রিডারের কাছে ধরো। উজ্জ্বলতা নিজে থেকেই বাড়বে।';

  @override
  String get gymPassDeleted => 'পাস মুছে ফেলা হয়েছে';

  @override
  String get gymPassEdit => 'পাস বদলাও';

  @override
  String get gymPassShow => 'দরজায় দেখাও';

  @override
  String get gymPassPrivate => 'Stays on your phone and in your own backups.';

  @override
  String get gymPassColor => 'রং';

  @override
  String get gymPassRescan => 'কোডটা আবার পড়ো';

  @override
  String get gymPassReading => 'কোড পড়া হচ্ছে…';

  @override
  String get gymPassSettingHint => 'প্রোফাইলে তোমার জিম কার্ড';

  @override
  String get gymPassMember => 'সদস্য';

  @override
  String get widgetHintActivity => 'তোমার ট্রেনিংয়ের দিনগুলোর মানচিত্র';

  @override
  String get widgetHintStats => 'এই সপ্তাহের স্ট্রিক, ভলিউম আর সেশন';

  @override
  String get widgetHintBody => 'যে পেশিগুলোতে কাজ করেছ';

  @override
  String get widgetHintToday => 'এক নজরে: আজ ট্রেনিং হয়েছে?';

  @override
  String get widgetHintWeek => 'তোমার সপ্তাহের প্ল্যান, দিন ধরে ধরে';

  @override
  String get supportHintBug => 'GitHub-এ জানাও কী ভেঙেছে';

  @override
  String get supportHintFeature => 'অ্যাপের জন্য একটা আইডিয়া দাও';

  @override
  String get supportHintStar => 'আরও মানুষ এটা খুঁজে পায়';

  @override
  String get supportHintCoffee => 'উন্নয়নে সাহায্য করে। বিনামূল্যে আর বিজ্ঞাপন ছাড়া';

  @override
  String get bodyweightNoteHint => 'একটা নোট যোগ করো: কেমন লাগছে, কী চেষ্টা করছ… (ঐচ্ছিক)';

  @override
  String exerciseUnitSwitch(String unit) {
    return 'এই ব্যায়ামে $unit ব্যবহার করো';
  }

  @override
  String get setCol => '#';

  @override
  String get repsCol => 'রেপ';

  @override
  String weightCol(String unit) {
    return 'ওজন ($unit)';
  }

  @override
  String get repsTitle => 'রেপ';

  @override
  String weightTitle(String unit) {
    return 'ওজন ($unit)';
  }

  @override
  String get sessionComplete => 'ওয়ার্কআউট লেখা হয়েছে';

  @override
  String get finishHeadlinePr => 'নতুন ব্যক্তিগত রেকর্ড';

  @override
  String get finishHeadlineGoal => 'সাপ্তাহিক লক্ষ্য পূরণ';

  @override
  String get finishHeadlineStreak => 'স্ট্রিক টিকে আছে';

  @override
  String get finishHeadlineDefault => 'আরও একটা খাতায় উঠল';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prsটি ব্যায়ামে',
      one: 'একটি ব্যায়ামে',
    );
    return 'তুমি $_temp0 আগের চেয়ে বেশি তুলেছ। এখন এটা তোমার রেকর্ডে আছে।';
  }

  @override
  String get finishBodyGoal => 'এই সপ্তাহে যতগুলো সেশন ঠিক করেছিলে, সব করেছ।';

  @override
  String finishBodyStreak(int streak) {
    return 'টানা $streak দিন। কঠিন অংশ হলো না থামা।';
  }

  @override
  String get finishBodyDefault => 'লেখা হলো, গোনা হলো। ধারাবাহিকতাই সংখ্যা বাড়ায়।';

  @override
  String get vsLastTime => 'গতবারের তুলনায়';

  @override
  String get firstTime => 'প্রথমবার লেখা';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি নতুন রেকর্ড',
      one: '$nটি নতুন রেকর্ড',
    );
    return '$_temp0';
  }

  @override
  String get duration => 'সময়কাল';

  @override
  String get setsCaps => 'সেট';

  @override
  String exerciseXofY(int i, int n) {
    return 'ব্যায়াম $i / $n';
  }

  @override
  String get decrease => 'কমাও';

  @override
  String get increase => 'বাড়াও';

  @override
  String markSet(int n) {
    return 'সেট $n শেষ বলে চিহ্নিত করো';
  }

  @override
  String get pauseWorkout => 'ওয়ার্কআউট থামাও';

  @override
  String get resumeWorkout => 'ওয়ার্কআউট আবার শুরু করো';

  @override
  String get discardTitle => 'ওয়ার্কআউট বাদ দেবে?';

  @override
  String get discardBody => 'এই সেশনের তোমার সেটগুলো হারিয়ে যাবে।';

  @override
  String get keepTraining => 'ট্রেনিং চালিয়ে যাও';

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
  String get discard => 'বাদ দাও';

  @override
  String get notifRestChannel => 'বিশ্রাম টাইমার';

  @override
  String get notifRestChannelWhy => 'সেটের মাঝের বিশ্রাম শেষ হলে জানায়';

  @override
  String get notifAlertChannel => 'বিশ্রাম টাইমার (সতর্কতা)';

  @override
  String get notifAlertChannelWhy => 'বিশ্রাম শেষ হওয়ার মুহূর্তে একটা ব্যানার দেখায়';

  @override
  String get restOverTitle => 'বিশ্রাম শেষ';

  @override
  String get restOverBody => 'চলো, পরের সেট অপেক্ষা করছে।';

  @override
  String get allTimeSessions => 'সেশন';

  @override
  String get allTimeTime => 'সময়';

  @override
  String get allTimeSets => 'সেট';

  @override
  String get consistency => 'ধারাবাহিকতা';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি সেশন লেখা',
      one: '$nটি সেশন লেখা',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    return '$n দিনের স্ট্রিক';
  }

  @override
  String get bodyweight => 'শরীরের ওজন';

  @override
  String get logBodyweight => 'ওজন লিখে রাখো';

  @override
  String get trackWeight => 'সময়ের সাথে তোমার ওজন দেখো';

  @override
  String get muscleMap => 'পেশির মানচিত্র';

  @override
  String get bodyMap => 'শরীরের মানচিত্র';

  @override
  String get days7 => '7দি';

  @override
  String get days30 => '30দি';

  @override
  String get days90 => '90দি';

  @override
  String get days365 => '1ব';

  @override
  String get daysAll => 'সব';

  @override
  String get weeklyAvgTitle => 'সাপ্তাহিক গড়';

  @override
  String weekOfDate(String date) {
    return '$date-এর সপ্তাহ';
  }

  @override
  String weightChangeRange(String change) {
    return 'এই সময়ে $change';
  }

  @override
  String get heatLow => 'অছোঁয়া';

  @override
  String get heatHigh => 'পূর্ণ ভলিউম';

  @override
  String get muscleMapEmpty => 'একটা সেশন লেখো আর তোমার শরীর এখানে জ্বলে উঠতে শুরু করবে।';

  @override
  String get muscleSeeExercises => 'Exercises';

  @override
  String get muscleMapHint => 'একটা পেশিতে ট্যাপ করে দেখো সেটা কী পেয়েছে।';

  @override
  String muscleMapBehind(String names) {
    return 'পিছিয়ে আছে: $names';
  }

  @override
  String ofTarget(int pct) {
    return 'লক্ষ্যের $pct%';
  }

  @override
  String get muscleSplit => 'পেশির ভাগ';

  @override
  String get personalRecords => 'ব্যক্তিগত রেকর্ড';

  @override
  String get strength1rm => 'শক্তি · আনুমানিক 1RM';

  @override
  String get strengthEmpty => 'একটা ব্যায়াম দুবার লেখো আর এখানে তার শক্তির রেখা দেখা যাবে।';

  @override
  String oneRmEst(String w) {
    return 'আনুমানিক 1RM $w';
  }

  @override
  String get restDayShort => 'বিশ্রামের দিন';

  @override
  String get restDay => 'বিশ্রামের দিন, কিছু লেখা নেই।';

  @override
  String get delete => 'মুছে ফেলো';

  @override
  String get deleteEntry => 'এই এন্ট্রি মুছবে?';

  @override
  String deleteEntryBody(String name) {
    return '\"$name\" এই দিন থেকে, আর তোমার রেকর্ড ও চার্ট থেকে মুছে যাবে।';
  }

  @override
  String get bodyweightHistory => 'ইতিহাস';

  @override
  String get exercisesCaps => 'ব্যায়াম';

  @override
  String get timeCaps => 'সময়';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'তোমার লাইব্রেরিতে $nটি ব্যায়াম',
      one: 'তোমার লাইব্রেরিতে $nটি ব্যায়াম',
    );
    return '$_temp0';
  }

  @override
  String get searchExercises => 'ব্যায়াম খোঁজো';

  @override
  String get muscleFilter => 'পেশি';

  @override
  String get levelFilter => 'স্তর';

  @override
  String get kindLabel => 'ধরন';

  @override
  String get kindStrength => 'শক্তি';

  @override
  String get kindCalisthenics => 'ক্যালিসথেনিক্স';

  @override
  String get kindCardio => 'কার্ডিও';

  @override
  String get kindStretch => 'স্ট্রেচিং';

  @override
  String get newExercise => 'নতুন ব্যায়াম';

  @override
  String get exerciseName => 'ব্যায়ামের নাম';

  @override
  String get equipmentLabel => 'সরঞ্জাম';

  @override
  String get addExercise => 'ব্যায়াম যোগ করো';

  @override
  String get advanced => 'উন্নত';

  @override
  String get demoMedia => 'ডেমো';

  @override
  String get addMedia => 'মিডিয়া যোগ করো';

  @override
  String get mediaHint => 'ছবি, GIF বা ভিডিও';

  @override
  String get changeMedia => 'বদলাও';

  @override
  String get videoSelected => 'ভিডিও বেছে নেওয়া হয়েছে';

  @override
  String get favouritesOnly => 'প্রিয়';

  @override
  String get noFavouritesYet => 'এখনও কোনো প্রিয় নেই';

  @override
  String get noFavouritesHint => 'কোনো ব্যায়ামের তারায় ট্যাপ করো, এখানে থাকবে।';

  @override
  String get clearFilters => 'ফিল্টার সরাও';

  @override
  String get quickAddAmount => 'কতটা খেয়েছ';

  @override
  String get homeCardsTitle => 'হোমের কার্ড';

  @override
  String get homeCardsHint => 'যা চালু করবে তা হোমে দেখা যাবে';

  @override
  String get homeCardFocus => 'আজ';

  @override
  String get homeCardSteps => 'পদক্ষেপ';

  @override
  String get homeCardWeek => 'এই সপ্তাহ';

  @override
  String get homeCardRoutines => 'রুটিন';

  @override
  String get homeCardRecommended => 'পরামর্শ';

  @override
  String get textSizeSetting => 'লেখার আকার';

  @override
  String get textSizeSmall => 'ছোট';

  @override
  String get textSizeNormal => 'সাধারণ';

  @override
  String get textSizeLarge => 'বড়';

  @override
  String get textSizeHint => 'ফোনের লেখার আকারের উপরে';

  @override
  String get calmMotionSetting => 'নড়াচড়া কমাও';

  @override
  String get calmMotionHint => 'স্ক্রিন স্লাইড না করেই আসে';

  @override
  String get dishArchive => 'আর্কাইভ করো';

  @override
  String get dishUnarchive => 'ফিরিয়ে আনো';

  @override
  String get dishArchivedToast => 'পদ আর্কাইভ হয়েছে';

  @override
  String get filterShowLabel => 'দেখাও';

  @override
  String get noExercisesFound => 'কোনো ব্যায়াম পাওয়া যায়নি';

  @override
  String get noExercisesHint => 'অন্য কিছু খোঁজো বা ফিল্টার সরাও।';

  @override
  String get personalRecord => 'ব্যক্তিগত রেকর্ড';

  @override
  String get history => 'ইতিহাস';

  @override
  String get noHistory => 'এখনও কোনো সেশন লেখা নেই। ইতিহাস গড়তে এই ব্যায়ামটা করো।';

  @override
  String get notes => 'নোট';

  @override
  String get notePlaceholder => 'টিপস, সেটআপ, কেমন লাগল…';

  @override
  String notHere(String gear, String place) {
    return '$place-এ $gear নেই';
  }

  @override
  String get notHereWhy => 'এমন কিছু দিয়ে বদলাও যা আজ সত্যিই করতে পারবে।';

  @override
  String get altHere => 'এখানে যা করতে পারো';

  @override
  String get places => 'আমার জায়গা';

  @override
  String get placesHint =>
      'বলো প্রতিটা জায়গায় তোমার কী আছে, আর লাইব্রেরি শুধু সেটাই দেখাবে যা সেখানে সত্যিই করতে পারো।';

  @override
  String get placeAll => 'যেকোনো জায়গা';

  @override
  String get placeNew => 'নতুন জায়গা';

  @override
  String get placeNamePlaceholder => 'বাড়ি, জিম, পার্ক…';

  @override
  String get placeGearLabel => 'সেখানে কী আছে';

  @override
  String placeExercises(int n) {
    return 'এখানে $nটি ব্যায়াম';
  }

  @override
  String get placeEmptyTitle => 'যেখানেই থাকো, ট্রেনিং করো';

  @override
  String get placeEmptyBody =>
      'জায়গা মানে সেখানে থাকা সরঞ্জামের তালিকা। শুরু করতে একটা বেছে নাও, পরে বদলাও।';

  @override
  String get placeDeleteTitle => 'জায়গা মুছে ফেলো';

  @override
  String get placeDeleteBody => 'শুধু জায়গাটা যাবে। তোমার ব্যায়াম আর সেশন থেকে যাবে।';

  @override
  String get placeGym => 'জিম';

  @override
  String get placeHome => 'বাড়ি';

  @override
  String get placeOutdoors => 'বাইরে';

  @override
  String get placeFilterLabel => 'জায়গা';

  @override
  String get noGearOnly => 'সরঞ্জাম ছাড়া';

  @override
  String placeActive(String name) {
    return '$name-এ ট্রেনিং';
  }

  @override
  String get journal => 'ডায়েরি';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি নোট',
      one: '1টি নোট',
      zero: 'কোনো নোট নেই',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => 'নোট';

  @override
  String get noteKindPlan => 'প্ল্যান';

  @override
  String get noteKindDone => 'জয়';

  @override
  String get noteKindPain => 'অস্বস্তি';

  @override
  String get noteFilterAll => 'সব';

  @override
  String get newNote => 'নতুন নোট';

  @override
  String get editNote => 'নোট বদলাও';

  @override
  String get addNote => 'নোট যোগ করো';

  @override
  String get noteEmptyTitle => 'এখনও কিছু লেখা নেই';

  @override
  String get noteEmptyBody => 'টিপস, পরেরবারের প্ল্যান, সেশনটা কেমন লাগল। চাইলে ছবি বা ভিডিও সহ।';

  @override
  String get noteNoneForExercise => 'এই ব্যায়ামে এখনও কোনো নোট নেই।';

  @override
  String get noteKindLabel => 'ধরন';

  @override
  String get noteTextLabel => 'নোট';

  @override
  String get noteDateLabel => 'তারিখ';

  @override
  String get noteExerciseLabel => 'ব্যায়াম';

  @override
  String get noteMediaLabel => 'ছবি ও ভিডিও';

  @override
  String get noteGeneral => 'কোনো ব্যায়াম নয়';

  @override
  String get noteAttach => 'যুক্ত করো';

  @override
  String get noteRemoveMedia => 'সংযুক্তি সরাও';

  @override
  String get deleteNoteTitle => 'নোট মুছে ফেলো';

  @override
  String get deleteNoteBody => 'নোট আর এর সাথে যুক্ত সবকিছু চিরতরে চলে যাবে।';

  @override
  String get noteToday => 'আজ';

  @override
  String get noteYesterday => 'গতকাল';

  @override
  String get noteAllNotes => 'সব নোট';

  @override
  String get noteCalendar => 'ক্যালেন্ডার';

  @override
  String get noteNoneOnDay => 'এই দিনে কিছু লেখা নেই';

  @override
  String get noteAddOnDay => 'এই দিনের নোট';

  @override
  String get notePrevMonth => 'আগের মাস';

  @override
  String get noteNextMonth => 'পরের মাস';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'এই মাসে $nটি নোট',
      one: 'এই মাসে 1টি নোট',
      zero: 'এই মাসে কোনো নোট নেই',
    );
    return '$_temp0';
  }

  @override
  String get measures => 'মাপ';

  @override
  String get measuresHint => 'গলা থেকে পায়ের ডিম পর্যন্ত: শুধু বার নয়, শরীরের বদল দেখো।';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি মাপ',
      one: '1টি মাপ',
      zero: 'কিছু লেখা নেই',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => 'এখনও লেখা হয়নি';

  @override
  String get measureHistory => 'ইতিহাস';

  @override
  String get measureNeck => 'গলা';

  @override
  String get measureShoulders => 'কাঁধ';

  @override
  String get measureChest => 'বুক';

  @override
  String get measureArm => 'বাহু';

  @override
  String get measureForearm => 'বাহুর নিচের অংশ';

  @override
  String get measureWaist => 'কোমর';

  @override
  String get measureHips => 'নিতম্ব';

  @override
  String get measureThigh => 'উরু';

  @override
  String get measureCalf => 'পায়ের ডিম';

  @override
  String get measureBodyfat => 'বডি ফ্যাট';

  @override
  String get timeline => 'টাইমলাইন';

  @override
  String get hidePhotos => 'ছবি লুকাও';

  @override
  String get showPhotos => 'ছবি দেখাও';

  @override
  String get timelineHint => 'একই ভঙ্গি, একই জায়গা, একই আলো। এক বছর পর নিজেই বিশ্বাস করতে পারবে না।';

  @override
  String get timelineEmptyTitle => 'তোমার প্রথম ছবি থেকেই গোনা শুরু';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি ছবি',
      one: '1টি ছবি',
      zero: 'কোনো ছবি নেই',
    );
    return '$_temp0';
  }

  @override
  String get poseFront => 'সামনে';

  @override
  String get poseSide => 'পাশে';

  @override
  String get poseBack => 'পেছনে';

  @override
  String get photoEvery => 'মনে করিয়ে দাও';

  @override
  String photoEveryDays(int n) {
    return 'প্রতি $n দিনে';
  }

  @override
  String get photoEveryOff => 'কখনো না';

  @override
  String get timelineEvery => 'এই ব্যবধানে দল';

  @override
  String get custom => 'কাস্টম';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'পরের ছবি $n দিন পরে',
      one: 'পরের ছবি আগামীকাল',
    );
    return '$_temp0';
  }

  @override
  String get photoDueNow => 'ছবির সময়: আজই তুলে নাও';

  @override
  String get addTodayPhotos => 'আজকের ছবি যোগ করো';

  @override
  String posePhoto(String pose) {
    return '$pose ছবি';
  }

  @override
  String get compare => 'তুলনা';

  @override
  String get compareNeedTwo => 'তোমার পরের ছবি এখানে আগে আর পরে দেখাবে।';

  @override
  String dayNumber(int n) {
    return 'দিন $n';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n দিনের ব্যবধান',
      one: '1 দিনের ব্যবধান',
      zero: 'একই দিন',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => 'এই দিনটা মুছে ফেলো';

  @override
  String get deleteDayBody => 'এর ছবিগুলোও চিরতরে চলে যাবে।';

  @override
  String get timelinePhotos => 'ছবি';

  @override
  String get timelineBody => 'পেশির মানচিত্র';

  @override
  String get timelineBodyEmpty =>
      'একটা সেশন লেখো আর তোমার পেশির মানচিত্র এখানে ভরতে শুরু করবে, ছবি লাগবে না।';

  @override
  String get timelineBodyHint => 'তোমার নিজের সেট থেকে তৈরি, কিছুই আপলোড হয় না।';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি সেশন',
      one: '1টি সেশন',
      zero: 'কোনো সেশন নেই',
    );
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => 'অগ্রগতির ছবি';

  @override
  String get notifPhotoChannelWhy => 'পরের অগ্রগতির ছবির সময় হলে মনে করিয়ে দেয়।';

  @override
  String get notifPhotoTitle => 'অগ্রগতির ছবির সময়';

  @override
  String notifPhotoBody(int n) {
    return 'শেষটার পর $n দিন। একই ভঙ্গি, একই আলো।';
  }

  @override
  String get share => 'শেয়ার করো';

  @override
  String get sharePick => 'কী দেখাতে চাও?';

  @override
  String get shareStreak => 'স্ট্রিক আর ধারাবাহিকতা';

  @override
  String get shareBody => 'যে পেশিতে কাজ হয়েছে';

  @override
  String get shareCompare => 'আগে আর পরে';

  @override
  String get shareHint =>
      'কার্ডটা তোমার ফোনেই তৈরি হয়। তুমি কোথায় পাঠাবে বেছে না নেওয়া পর্যন্ত কিছুই বাইরে যায় না।';

  @override
  String get shareFailed => 'কার্ডটা তৈরি করা গেল না';

  @override
  String get shareWeekOf => 'শেষ 7 দিন';

  @override
  String get shareStreakLabel => 'দিনের স্ট্রিক';

  @override
  String get shareSessionsLabel => 'সেশন';

  @override
  String get shareVolumeLabel => 'ভলিউম';

  @override
  String get restForExercise => 'এই ব্যায়ামের বিশ্রাম';

  @override
  String get restUsingDefault => 'তোমার ডিফল্ট';

  @override
  String get restCustom => 'শুধু এটার জন্য';

  @override
  String get setType => 'সেটের ধরন';

  @override
  String get setTypeNormal => 'ওয়ার্কিং';

  @override
  String get setTypeWarmup => 'ওয়ার্ম-আপ';

  @override
  String get setTypeDrop => 'ড্রপ সেট';

  @override
  String get setTypeFailure => 'ফেলিওর পর্যন্ত';

  @override
  String get addWarmup => 'ওয়ার্ম-আপ';

  @override
  String platesPerSide(String plates) {
    return 'প্রতি পাশে: $plates';
  }

  @override
  String get howTo => 'কীভাবে করবে';

  @override
  String get similar => 'একই রকম';

  @override
  String get primaryLabel => 'প্রধান';

  @override
  String get secondaryLabel => 'সহায়ক';

  @override
  String get none => 'কিছু না';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$nটি সেট', one: '$nটি সেট');
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return '$v ভলিউম';
  }

  @override
  String get weeklyPlan => 'সাপ্তাহিক প্ল্যান';

  @override
  String get yourRoutines => 'তোমার রুটিন';

  @override
  String get noRoutines => 'এখনও কোনো রুটিন নেই। একটা বানাও আর তোমার ব্যায়াম যোগ করো।';

  @override
  String get newRoutine => 'নতুন রুটিন';

  @override
  String get routineName => 'রুটিনের নাম';

  @override
  String get schedule => 'সময়সূচি';

  @override
  String get addFromList => 'নিচের তালিকা থেকে ব্যায়াম যোগ করো।';

  @override
  String get addExercises => 'ব্যায়াম যোগ করো';

  @override
  String get deleteRoutine => 'এই রুটিন মুছবে?';

  @override
  String exercisesWithCount(int n) {
    return 'ব্যায়াম · $n';
  }

  @override
  String setDay(String day) {
    return '$day ঠিক করো';
  }

  @override
  String get newRoutineName => 'নতুন রুটিন';

  @override
  String get dragToReorder => 'ক্রম বদলাতে বিন্দু দেওয়া হাতলটা টানো, এই ক্রমেই তুমি ট্রেনিং করবে।';

  @override
  String reorderHandle(String name) {
    return '$name-এর ক্রম বদলাও';
  }

  @override
  String get removeFromRoutine => 'রুটিন থেকে সরাও';

  @override
  String get dropExercise => 'এই ব্যায়াম বাদ দেবে?';

  @override
  String dropExerciseBody(String name) {
    return '\"$name\" এই ওয়ার্কআউট থেকে বাদ যাবে। যা লেখা আছে তা হারাবে না।';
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
  String get drop => 'বাদ দাও';

  @override
  String get resetData => 'আমার সব ডেটা মুছে ফেলো';

  @override
  String get resetTitle => 'সবকিছু মুছবে?';

  @override
  String get resetBody =>
      'সেশন, রেকর্ড, রুটিন, নোট আর প্রোফাইল। এটা ফেরানো যাবে না: পরে লাগতে পারে মনে হলে আগে একটা ব্যাকআপ এক্সপোর্ট করে নাও।';

  @override
  String get resetConfirm => 'সব মুছে ফেলো';

  @override
  String get resetDone => 'সব ডেটা মুছে ফেলা হয়েছে';

  @override
  String get support => 'সাপোর্ট';

  @override
  String get reportBug => 'বাগ রিপোর্ট করো';

  @override
  String get requestFeature => 'ফিচার চাও';

  @override
  String get starOnGithub => 'GitHub-এ স্টার দাও';

  @override
  String get buyCoffee => 'আমাকে একটা কফি খাওয়াও';

  @override
  String get cantOpenLink => 'লিংকটা খোলা গেল না';

  @override
  String get theme => 'থিম';

  @override
  String get darkTheme => 'ডার্ক';

  @override
  String get lightTheme => 'লাইট';

  @override
  String get amoledTheme => 'AMOLED কালো';

  @override
  String get editDuration => 'ওয়ার্কআউটের সময়কাল';

  @override
  String get sessionName => 'ওয়ার্কআউটের নাম';

  @override
  String get nameWorkout => 'নাম দাও';

  @override
  String get sessionNameHint => 'যেমন লেগস, পুশ, ফুল বডি';

  @override
  String get secondaryPickHint => 'এই ব্যায়াম আর যে পেশিগুলোতে কাজ করে সেগুলোতে ট্যাপ করো।';

  @override
  String get languageLabel => 'ভাষা';

  @override
  String get unitsLabel => 'একক';

  @override
  String get restTimer => 'বিশ্রাম টাইমার';

  @override
  String get alarmBlockedTitle => 'নোটিফিকেশন বন্ধ';

  @override
  String get alarmBlockedBody => 'স্ক্রিন লক থাকলে বিশ্রামের অ্যালার্ম বাজবে না';

  @override
  String get alarmBlockedAction => 'চালু করো';

  @override
  String get alarmSound => 'অ্যালার্মের শব্দ';

  @override
  String get alarmDefaultName => 'ডিফল্ট';

  @override
  String get alarmSoundHint => 'নিজের শব্দ দাও, 15 সেকেন্ড পর্যন্ত';

  @override
  String get alarmChoose => 'একটা শব্দ বেছে নাও…';

  @override
  String get alarmPreview => 'বর্তমান শব্দ বাজাও';

  @override
  String get alarmReset => 'ডিফল্টে ফেরাও';

  @override
  String get alarmTooLong => 'ওই শব্দটা 15 সেকেন্ডের বেশি';

  @override
  String get alarmInvalid => 'ওই অডিও ফাইলটা পড়া গেল না';

  @override
  String alarmChanged(String name) {
    return 'অ্যালার্মের শব্দ \"$name\" করা হয়েছে';
  }

  @override
  String get alarmChangedDefault => 'ডিফল্ট শব্দে ফেরানো হয়েছে';

  @override
  String get addActivityWidget => 'অ্যাক্টিভিটি উইজেট যোগ করো';

  @override
  String get addStatsWidget => 'পরিসংখ্যান উইজেট যোগ করো';

  @override
  String get pinUnsupported => 'তোমার লঞ্চারের উইজেট মেনু থেকে যোগ করো';

  @override
  String get background => 'ব্যাকগ্রাউন্ড';

  @override
  String get bgNone => 'কিছু না';

  @override
  String get bgDots => 'বিন্দু';

  @override
  String get bgGrid => 'গ্রিড';

  @override
  String get exportCsv => 'ওয়ার্কআউট এক্সপোর্ট করো (CSV)';

  @override
  String get exportBackup => 'ব্যাকআপ এক্সপোর্ট করো (ZIP)';

  @override
  String get importBackup => 'ব্যাকআপ ইমপোর্ট করো';

  @override
  String get importHint =>
      'StrideLift থেকে এক্সপোর্ট করা একটা .zip (বা পুরোনো .json) ব্যাকআপ বেছে নাও। এতে তোমার বর্তমান ডেটা, মিডিয়াসহ, বদলে যাবে।';

  @override
  String get import => 'ইমপোর্ট করো';

  @override
  String get chooseFile => 'ফাইল বেছে নাও';

  @override
  String get importFromApp => 'অন্য অ্যাপ থেকে ইমপোর্ট করো';

  @override
  String get importUnknownFormat => 'ওই ফাইলে তারিখ, ব্যায়াম, রেপ আর ওজনের কলাম লাগবে';

  @override
  String get importZipNoWeights => 'ওই zip-এ কোনো ওজনের ফাইল নেই';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি ওজন ইমপোর্ট হয়েছে',
      one: '$nটি ওজন ইমপোর্ট হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get importReadFailed => 'ওই ফাইলটা পড়া গেল না';

  @override
  String get importUnitTitle => 'ওই ফাইল কোন এককে?';

  @override
  String get importUnitBody => 'এই এক্সপোর্টে বলা নেই ওজন কোন এককে।';

  @override
  String get importNothing => 'ইমপোর্ট করার মতো নতুন কিছু নেই';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি সেশন ইমপোর্ট হয়েছে',
      one: '$nটি সেশন ইমপোর্ট হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get aboutGymmane => 'StrideLift সম্পর্কে';

  @override
  String get yourProfile => 'তোমার প্রোফাইল';

  @override
  String get autofills => 'ক্যালকুলেটর নিজে থেকে ভরে';

  @override
  String get onbUnitsWhy => 'ওজন, মাপ আর দূরত্বের জন্য। সেটিংসে যেকোনো সময় বদলাতে পারো।';

  @override
  String get nameLabel => 'নাম';

  @override
  String get sexLabel => 'লিঙ্গ';

  @override
  String get macroProtein => 'প্রোটিন';

  @override
  String get macroCarbs => 'কার্বস';

  @override
  String get macroFat => 'ফ্যাট';

  @override
  String get male => 'পুরুষ';

  @override
  String get female => 'মহিলা';

  @override
  String get ageLabel => 'বয়স';

  @override
  String get birthDate => 'Date of birth';

  @override
  String get heightLabel => 'উচ্চতা';

  @override
  String get weightLabel => 'ওজন';

  @override
  String get weeklyGoal => 'সাপ্তাহিক লক্ষ্য';

  @override
  String get activityLabel => 'অ্যাক্টিভিটি';

  @override
  String get addPhoto => 'ছবি যোগ করো';

  @override
  String get removePhoto => 'ছবি সরাও';

  @override
  String get takePhoto => 'ছবি তোলো';

  @override
  String get chooseGallery => 'গ্যালারি থেকে বেছে নাও';

  @override
  String get backupImported => 'ব্যাকআপ ইমপোর্ট হয়েছে';

  @override
  String get backupFailed => 'ওই ব্যাকআপটা পড়া গেল না';

  @override
  String get nothingToExport => 'এখনও এক্সপোর্ট করার কিছু নেই: আগে একটা সেশন লেখো';

  @override
  String calculatorsCount(int n) {
    return 'তোমার ট্রেনিংয়ের জন্য $nটি ক্যালকুলেটর';
  }

  @override
  String get result => 'ফলাফল';

  @override
  String get weightLifted => 'তোলা ওজন';

  @override
  String get repsPerformed => 'করা রেপ';

  @override
  String get neck => 'গলা';

  @override
  String get waist => 'কোমর';

  @override
  String get hip => 'নিতম্ব (মহিলাদের জন্য)';

  @override
  String get targetWeight => 'লক্ষ্য ওজন';

  @override
  String get workingWeight => 'ওয়ার্কিং ওজন';

  @override
  String get activityLevel => 'অ্যাক্টিভিটির মাত্রা';

  @override
  String get barWeight => 'বারের ওজন';

  @override
  String get perSide => 'প্রতি পাশে';

  @override
  String get justTheBar => 'শুধু বার।';

  @override
  String perSideCount(int n) {
    return '× $n প্রতি পাশে';
  }

  @override
  String get toolNameRm => '1RM';

  @override
  String get toolNameBmi => 'BMI';

  @override
  String get toolNameCal => 'ক্যালরি';

  @override
  String get toolNameBf => 'বডি ফ্যাট';

  @override
  String get toolNamePlate => 'প্লেট';

  @override
  String get toolNameWarmup => 'ওয়ার্ম-আপ';

  @override
  String get toolTitleRm => '1RM ক্যালকুলেটর';

  @override
  String get toolTitleBmi => 'BMI ক্যালকুলেটর';

  @override
  String get toolTitleCal => 'ক্যালরি ও ম্যাক্রো';

  @override
  String get toolTitleBf => 'বডি ফ্যাট %';

  @override
  String get toolTitlePlate => 'প্লেট ক্যালকুলেটর';

  @override
  String get toolTitleWarmup => 'ওয়ার্ম-আপ সেট';

  @override
  String get toolHintRm => 'আনুমানিক 1-রেপ ম্যাক্স (Epley সূত্র)';

  @override
  String get toolHintCal => 'আনুমানিক দৈনিক রক্ষণাবেক্ষণ';

  @override
  String get toolHintBf => 'US Navy পদ্ধতিতে অনুমান';

  @override
  String get toolHintPlate => 'বারবেলের মোট ওজন';

  @override
  String get toolHintWarmup => 'ওয়ার্কিং ওজনের লক্ষ্য';

  @override
  String get toolDescRm => 'আনুমানিক ওয়ান-রেপ ম্যাক্স';

  @override
  String get toolDescBmi => 'বডি মাস ইনডেক্স';

  @override
  String get toolDescCal => 'ক্যালরি ও ম্যাক্রো';

  @override
  String get toolDescBf => 'বডি ফ্যাটের শতাংশ';

  @override
  String get toolDescPlate => 'বারবেল প্লেট ক্যালকুলেটর';

  @override
  String get toolDescWarmup => 'ধাপে ধাপে বাড়ানো সেট';

  @override
  String get bmiUnderweight => 'কম ওজন';

  @override
  String get bmiNormal => 'স্বাভাবিক';

  @override
  String get bmiOverweight => 'বেশি ওজন';

  @override
  String get bmiObese => 'স্থূল';

  @override
  String get actSedentary => 'বসে থাকা';

  @override
  String get actLight => 'হালকা';

  @override
  String get actActive => 'সক্রিয়';

  @override
  String get actModerate => 'মাঝারি';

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
  String get muscleChest => 'বুক';

  @override
  String get muscleBack => 'পিঠ';

  @override
  String get muscleLowerBack => 'নিচের পিঠ';

  @override
  String get muscleShoulders => 'কাঁধ';

  @override
  String get muscleBiceps => 'বাইসেপস';

  @override
  String get muscleTriceps => 'ট্রাইসেপস';

  @override
  String get muscleForearm => 'বাহুর নিচের অংশ';

  @override
  String get muscleTrapezius => 'ট্র্যাপিজিয়াস';

  @override
  String get muscleAbdomen => 'পেট';

  @override
  String get muscleObliques => 'অবলিক';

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
  String get muscleQuads => 'কোয়াড';

  @override
  String get muscleHamstrings => 'হ্যামস্ট্রিং';

  @override
  String get muscleGlutes => 'গ্লুট';

  @override
  String get muscleCalves => 'পায়ের ডিম';

  @override
  String get mgChest => 'বুক';

  @override
  String get mgBack => 'পিঠ';

  @override
  String get mgLegs => 'পা';

  @override
  String get mgShoulders => 'কাঁধ';

  @override
  String get mgArms => 'বাহু';

  @override
  String get mgCore => 'কোর';

  @override
  String get equipBarbell => 'বারবেল';

  @override
  String get equipDumbbell => 'ডাম্বেল';

  @override
  String get equipCable => 'কেবল';

  @override
  String get equipMachine => 'মেশিন';

  @override
  String get equipBodyweight => 'শরীরের ওজন';

  @override
  String get equipWeighted => 'ওজনসহ';

  @override
  String get equipBand => 'ব্যান্ড';

  @override
  String get equipKettlebell => 'কেটলবেল';

  @override
  String get equipRings => 'রিং';

  @override
  String get equipOther => 'অন্যান্য';

  @override
  String get diffBeginner => 'শিক্ষানবিশ';

  @override
  String get diffAdvanced => 'উন্নত';

  @override
  String get diffIntermediate => 'মাঝারি';

  @override
  String get about => 'সম্পর্কে';

  @override
  String version(String v) {
    return 'ভার্সন $v';
  }

  @override
  String get freeForever => 'চিরকাল বিনামূল্যে';

  @override
  String get freeForeverWhy => 'কোনো সাবস্ক্রিপশন নেই, বিজ্ঞাপন নেই, কিছুই টাকার দেয়ালের পেছনে বন্ধ নয়।';

  @override
  String get fullyOffline => 'Private by default';

  @override
  String get fullyOfflineWhy =>
      'No account needed. Your data stays on this phone and in your own backups. Only if you join Friends, the numbers you choose, your messages and your posts go online.';

  @override
  String get yoursToTake => 'তোমার ডেটা তোমারই';

  @override
  String get yoursToTakeWhy => 'যখন খুশি CSV-তে এক্সপোর্ট করো, আর এক ট্যাপে সব মুছে ফেলো।';

  @override
  String get whatsInside => 'ভেতরে কী আছে';

  @override
  String exercisesInside(int n) {
    return '$nটি ব্যায়াম';
  }

  @override
  String get exercisesInsideWhy => 'প্রতিটার সাথে অ্যানিমেশন আর ধাপে ধাপে নির্দেশনা।';

  @override
  String get calculatorsInside => '10টি ক্যালকুলেটর';

  @override
  String get calculatorsInsideWhy =>
      '1RM, প্লেট, BMI, ক্যালরি, বডি ফ্যাট, FFMI, ওয়ার্ম-আপ, RPE লোড, আর DOTS ও Wilks শক্তির স্কোর, সবই প্রকাশিত সূত্রে।';

  @override
  String get mathInside => 'সৎ হিসাব';

  @override
  String get mathInsideWhy => 'ভলিউম, রেকর্ড আর স্ট্রিক আসে তোমার নিজের সেট থেকে। এখানে কিছুই শুধু সাজ নয়।';

  @override
  String get aboutToolsTitle => 'Calculators';

  @override
  String get aboutToolsWhy => '1RM, plates, calories and more, each with its formula.';

  @override
  String get aboutContact => 'Contact and support';

  @override
  String get writeToMe => 'Write to me';

  @override
  String get streakCaps => 'স্ট্রিক';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'দিন', one: 'দিন');
    return '$_temp0';
  }

  @override
  String get reset => 'রিসেট';

  @override
  String get welcomeKicker => 'স্বাগতম';

  @override
  String get welcomeBlurb =>
      'Lifting, running, food, sleep and mood in one place. Your data stays on your phone, and nothing costs money.';

  @override
  String get welcomeStart => 'শুরু করো';

  @override
  String onbStep(int i, int n) {
    return 'ধাপ $i / $n';
  }

  @override
  String get onbNameTitle => 'তোমাকে কী নামে ডাকব?';

  @override
  String get onbNameHint => 'তোমার নাম';

  @override
  String get onbPhotoAdd => 'ছবি যোগ করো';

  @override
  String get onbPhotoChange => 'ছবি বদলাও';

  @override
  String get onbPhotoTitle => 'তোমার প্রোফাইলে একটা মুখ দাও';

  @override
  String get onbPhotoWhy =>
      'Optional. It stays on your phone and in your own backups. You can change it any time from your profile.';

  @override
  String get onbPhotoLater => 'পরে';

  @override
  String get onbNameWhy => 'Only used to greet you. It stays on your phone and in your own backups.';

  @override
  String get onbBodyTitle => 'কয়েকটা সংখ্যা';

  @override
  String get onbBodyWhy => 'এগুলো ক্যালকুলেটরে কাজে লাগে। সেটিংসে যেকোনো সময় বদলাতে পারো।';

  @override
  String get onbGoalTitle => 'কত ঘন ঘন ট্রেনিং করো?';

  @override
  String get onbGoalWhy => 'তোমার সাপ্তাহিক লক্ষ্যের রিং ঠিক করে। সৎ থাকো, উচ্চাকাঙ্ক্ষী নয়।';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'সপ্তাহে $nটি সেশন',
      one: 'সপ্তাহে $nটি সেশন',
    );
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => 'কিলো না পাউন্ড?';

  @override
  String get next => 'পরের';

  @override
  String get back => 'পেছনে';

  @override
  String get skip2 => 'বাদ দাও';

  @override
  String get madeWithLoveBy => 'ভালোবাসায় তৈরি';

  @override
  String get sourceCode => 'সোর্স কোড';

  @override
  String get suggested => 'প্রস্তাবিত';

  @override
  String get results => 'ফলাফল';

  @override
  String get noMatches => 'এই খোঁজার সাথে কোনো ব্যায়াম মেলে না।';

  @override
  String get tapToEdit => 'এন্ট্রি ঠিক করতে পেনসিলে, মুছতে ঝুড়িতে ট্যাপ করো।';

  @override
  String get editEntry => 'বদলাও';

  @override
  String get editEntryHint => 'যেকোনো সেটের রেপ বা ওজন ঠিক করো।';

  @override
  String get removeSet => 'সেট সরাও';

  @override
  String get continueWorkout => 'চালিয়ে যাও';

  @override
  String get continueWorkoutBody =>
      'ওয়ার্কআউট আবার চলমান হবে, আগে টিক দেওয়া সেটসহ। আবার শেষ করলে মূল দিনেই সেভ হবে।';

  @override
  String get addBodyWidget => 'পেশির মানচিত্রের উইজেট যোগ করো';

  @override
  String get repsOnly => 'শুধু রেপ';

  @override
  String get repsOnlyHint => 'এই ব্যায়ামটা ওজন ছাড়া লেখো।';

  @override
  String get eachSide => 'প্রতি পাশে';

  @override
  String get eachSideHint => 'টাইমার প্রতি পাশে একবার চলে আর দুই পাশের পরে বিশ্রাম শুরু হয়।';

  @override
  String get useDefaultArt => 'ডিফল্ট ছবিতে ফেরো';

  @override
  String daysShort(int n) {
    return '$nদি';
  }

  @override
  String get focusCard => 'আজকের ফোকাস';

  @override
  String get autoAdvance => 'নিজে থেকে এগিয়ে যাও';

  @override
  String get keepScreenOn => 'ট্রেনিংয়ের সময় স্ক্রিন চালু রাখো';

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
  String get lockWorkout => 'স্ক্রিন লক করো';

  @override
  String get unlockWorkout => 'আনলক করো';

  @override
  String get holdToUnlock => 'আনলক করতে চেপে ধরো';

  @override
  String get liveChannel => 'চলমান ওয়ার্কআউট';

  @override
  String get liveChannelWhy => 'ট্রেনিংয়ের সময় বর্তমান ব্যায়াম, সেট আর বিশ্রাম টাইমার দেখায়';

  @override
  String liveSet(int n, int total) {
    return 'সেট $n / $total';
  }

  @override
  String get liveResting => 'বিশ্রাম';

  @override
  String get liveAllDone => 'সব সেট শেষ';

  @override
  String get autoAdvanceHint => 'শেষ সেটের পরে এগিয়ে যায়';

  @override
  String get placePlates => 'প্লেট আর বার';

  @override
  String get platesAll => 'সব আছে';

  @override
  String platesOwned(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$nটি সাইজ', one: '$nটি সাইজ');
    return '$_temp0';
  }

  @override
  String get platePairs => 'জোড়া';

  @override
  String plateAchievable(String w) {
    return 'সবচেয়ে কাছের যা লাগাতে পারো: $w';
  }

  @override
  String get autoWarmup => 'ওয়ার্ম-আপ সেট দিয়ে শুরু করো';

  @override
  String get autoWarmupHint => 'ওয়ার্কআউট খুললেই ধাপে ধাপে বাড়ানো সেট যোগ করে।';

  @override
  String get trainReminder => 'ট্রেনিং রিমাইন্ডার';

  @override
  String get trainReminderHint => 'এই সময়ে একটা খোঁচা, শুধু যেদিন তোমার রুটিন ঠিক করা আছে।';

  @override
  String get reminderExactTime => 'ঠিক সময়';

  @override
  String get toastSoundSetting => 'নোটিশের শব্দ';

  @override
  String get toastSoundHint => 'প্রতিটা নোটিশে একটা নরম ঘণ্টা';

  @override
  String get notifTrainChannel => 'ট্রেনিং রিমাইন্ডার';

  @override
  String get notifTrainChannelWhy => 'যেদিন ঠিক করেছ সেদিন ট্রেনিংয়ের খোঁচা।';

  @override
  String get notifTrainTitle => 'ট্রেনিংয়ের সময়';

  @override
  String get notifTrainBody => 'তোমার রুটিন অপেক্ষা করছে।';

  @override
  String get planIntro => 'শুধু এই তালিকার ব্যায়াম দিয়ে আমার জন্য একটা ট্রেনিং রুটিন বানাও।';

  @override
  String get planFormat => 'শুধু JSON-এ উত্তর দাও, এই আকারে:';

  @override
  String get planNothing => 'ওই ফাইলের কোনো ব্যায়াম তোমার লাইব্রেরির সাথে মেলেনি';

  @override
  String get planFailed => 'ওই ফাইলটা এমন রুটিন নয় যা আমরা পড়তে পারি';

  @override
  String get routineGroup => 'দল';

  @override
  String get newGroup => 'নতুন দল';

  @override
  String get noGroup => 'কোনো দল নয়';

  @override
  String get groupNameHint => 'পুশ / পুল / লেগস, 5×5…';

  @override
  String get filters => 'ফিল্টার';

  @override
  String get setsPlannedHint => 'প্রতিটার কয়টা সেট চাও বেছে নাও। ওয়ার্কআউট সেগুলো তৈরি রেখে খুলবে।';

  @override
  String get nextTime => 'পরেরবার';

  @override
  String get nextHold => 'সব রেপ না হওয়া পর্যন্ত একই ওজন';

  @override
  String get bgPhoto => 'তোমার ছবি';

  @override
  String get bgPhotoPick => 'ছবি বেছে নাও';

  @override
  String get bgPhotoChange => 'ছবি বদলাও';

  @override
  String get bgPhotoRemove => 'ছবি সরাও';

  @override
  String get bgDim => 'কতটা গাঢ়';

  @override
  String get dimSoft => 'হালকা';

  @override
  String get dimMedium => 'মাঝারি';

  @override
  String get dimStrong => 'গাঢ়';

  @override
  String get bgPhotoHint => 'এটা সবকিছুর পেছনে থাকে, ঝাপসা করে যাতে অ্যাপ পড়া যায়।';

  @override
  String get reminderSmart => 'স্মার্ট';

  @override
  String get reminderFixed => 'নির্দিষ্ট সময়';

  @override
  String get reminderSmartHint =>
      'যে দিন আর সময়ে তুমি সত্যিই ট্রেনিং করো সেটা ব্যবহার করে, আর যেদিন ট্রেনিং হয়ে গেছে সেদিন চুপ থাকে।';

  @override
  String get reminderSmartEmpty => 'আরও কয়েকটা সেশন লেখো, তোমার দিনগুলো শিখে নেবে।';

  @override
  String habitFocus(String day) {
    return '$day-এ তুমি সাধারণত যা ট্রেন করো';
  }

  @override
  String get duplicateRoutine => 'রুটিনের কপি বানাও';

  @override
  String copySuffix(String name) {
    return '$name (কপি)';
  }

  @override
  String get saveAsRoutine => 'রুটিন হিসেবে সেভ করো';

  @override
  String get savedAsRoutine => 'রুটিন হিসেবে সেভ হয়েছে';

  @override
  String get templates => 'তৈরি প্ল্যান';

  @override
  String get templatesHint => 'ক্লাসিক প্রোগ্রাম, তোমার নিজের লাইব্রেরি দিয়ে তৈরি। পরে যা খুশি বদলাতে পারো।';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি রুটিন যোগ হয়েছে',
      one: '$nটি রুটিন যোগ হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get tplFullbody => 'সপ্তাহে তিনদিন ফুল বডি। শুরু করার জন্য এটাই।';

  @override
  String get tplPpl => 'পুশ, পুল আর লেগস। সপ্তাহে তিন বা ছয় দিন।';

  @override
  String get tplArnold => 'বুক আর পিঠ, কাঁধ আর বাহু, পা। ক্লাসিক ছয় দিনের ভাগ।';

  @override
  String get tplUpperlower => 'উপরের আর নিচের শরীর, সপ্তাহে চার দিন।';

  @override
  String get tplStronglifts => 'দুটো ওয়ার্কআউট, পাঁচটার পাঁচ সেট, পালা করে।';

  @override
  String get tplStartingstrength => 'প্রতি সেশনে স্কোয়াট, দুটো ওয়ার্কআউট পালা করে।';

  @override
  String get tplHome => 'শুধু ঝোলার মতো একটা বার আর মেঝে।';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n দিন', one: '$n দিন');
    return '$_temp0';
  }

  @override
  String get logRpe => 'পরিশ্রম লেখো (RPE)';

  @override
  String get rpeHint => '10 মানে আর কিছু বাকি নেই, 8 মানে দুটো রেপ বাকি ছিল।';

  @override
  String get superset => 'সুপারসেট';

  @override
  String get supersetLink => 'পরেরটার সাথে জোড়ো';

  @override
  String get supersetUnlink => 'পরেরটা থেকে আলাদা করো';

  @override
  String get supersetHint => 'জোড়া ব্যায়ামের মাঝে বিশ্রাম নেই, সরাসরি পরেরটায়।';

  @override
  String get jumpSet => 'জাম্প সেট';

  @override
  String get jumpSetHint => 'প্রতিটি যুক্ত ব্যায়ামের পরেও বিশ্রাম নিন, তারপর পরেরটিতে যান।';

  @override
  String get jumpSetLink => 'জাম্প সেট বানান';

  @override
  String get aiRoutine => 'AI দিয়ে রুটিন';

  @override
  String get aiIntro =>
      'StrideLift never talks to an AI. You take your exercise list out, you paste it into whatever assistant you already use, and you bring its answer back in.';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি নাম তোমার লাইব্রেরিতে ছিল না',
      one: '1টি নাম তোমার লাইব্রেরিতে ছিল না',
    );
    return '$_temp0';
  }

  @override
  String get importApps => 'কোন কোন অ্যাপ পড়ে';

  @override
  String get importOtherCsv => 'তারিখ, ব্যায়াম, রেপ আর ওজনসহ যেকোনো CSV';

  @override
  String get importAppsHint =>
      'Your workouts are added to what you already have. Nothing is replaced, and workouts you already imported are skipped.';

  @override
  String get importAskApp => 'অন্য অ্যাপ লাগবে? চেয়ে নাও';

  @override
  String get awardFirstStepName => 'প্রথম পদক্ষেপ';

  @override
  String get awardFirstStepLine => 'StrideLift-এ স্বাগতম। এটা আমাদের পক্ষ থেকে।';

  @override
  String get awardFirstWorkoutName => 'প্রথম ওয়ার্কআউট';

  @override
  String get awardFirstWorkoutLine => 'প্রথমটা লেখা হলো। সেটাই সবচেয়ে কঠিন।';

  @override
  String get awardFirstRoutineName => 'প্রথম রুটিন';

  @override
  String get awardFirstRoutineLine => 'এখন তোমার ফিরে আসার মতো একটা প্ল্যান আছে।';

  @override
  String get awardFirstRecordName => 'প্রথম রেকর্ড';

  @override
  String get awardFirstRecordLine => 'একটা ব্যায়ামে তুমি তোমার সেরা লিফট ভেঙেছ।';

  @override
  String get awardStreak3Name => 'টানা তিন';

  @override
  String get awardStreak3Line => 'টানা তিন দিন। এভাবেই শুরু হয়।';

  @override
  String get awardTonne1Name => 'এক টন';

  @override
  String get awardTonne1Line => 'তোমার সব সেট মিলিয়ে এক হাজার কিলো তোলা।';

  @override
  String get awardSets100Name => 'একশো সেট';

  @override
  String get awardSets100Line => 'একশো সেট শেষ, একটা একটা করে।';

  @override
  String get awardHours10Name => 'দশ ঘণ্টা';

  @override
  String get awardHours10Line => 'ঘড়িতে দশ ঘণ্টার ট্রেনিং।';

  @override
  String get awardWorkouts50Name => 'পঞ্চাশ ওয়ার্কআউট';

  @override
  String get awardWorkouts50Line => 'পঞ্চাশটা সেশন পেছনে ফেলে এসেছ।';

  @override
  String get awardHours50Name => 'পঞ্চাশ ঘণ্টা';

  @override
  String get awardHours50Line => 'জিমের ভেতরে পঞ্চাশ ঘণ্টা।';

  @override
  String get awardsTitle => 'মেডেল';

  @override
  String get yearTitle => 'তোমার বছর';

  @override
  String get yearBestMonth => 'সেরা মাস';

  @override
  String get yearMonths => 'মাস';

  @override
  String get awardSpinHint => 'মেডেল ঘোরাতে টানো';

  @override
  String get awardUnlocked => 'নতুন অর্জন খুলেছে';

  @override
  String get medalNotYet => 'Not yet';

  @override
  String medalNotYetOf(String name) {
    return '$name, not yet';
  }

  @override
  String get awardNice => 'দারুণ!';

  @override
  String get awardSaveImage => 'ছবি সেভ করো';

  @override
  String get awardSaved => 'তোমার গ্যালারিতে সেভ হয়েছে';

  @override
  String get awardStreak7Name => 'সাত দিন';

  @override
  String get awardStreak7Line => 'একদিনও বাদ না দিয়ে পুরো এক সপ্তাহ।';

  @override
  String get awardStreak30Name => 'তিরিশ দিন';

  @override
  String get awardStreak30Line => 'টানা এক মাস। এখন এটা অভ্যাস।';

  @override
  String get awardWorkouts100Name => 'একশো ওয়ার্কআউট';

  @override
  String get awardWorkouts100Line => 'একশো সেশন লেখা, শুরু থেকে শেষ।';

  @override
  String get awardTonnes100Name => 'একশো টন';

  @override
  String get awardTonnes100Line => 'তুমি যা কিছু তুলেছ সব মিলিয়ে 1,00,000 কিলো।';

  @override
  String get awardSets1000Name => 'এক হাজার সেট';

  @override
  String get awardSets1000Line => 'একটা একটা সেট করে, পুরো এক হাজার।';

  @override
  String get profile => 'প্রোফাইল';

  @override
  String get editProfile => 'প্রোফাইল বদলাও';

  @override
  String get pickBadge => 'ব্যাজ';

  @override
  String get statWorkouts => 'ওয়ার্কআউট';

  @override
  String get statTrained => 'ট্রেনিং';

  @override
  String get statSets => 'সেট';

  @override
  String get statLifted => 'তোলা';

  @override
  String get statStreak => 'স্ট্রিক';

  @override
  String get statDays => 'দিন';

  @override
  String get unitHours => 'ঘ';

  @override
  String get unitTonnes => 'tonnes';

  @override
  String get unitDays => 'দিন';

  @override
  String get snapshots => 'ছবি';

  @override
  String get snapNow => 'একটা তোলো';

  @override
  String get addCover => 'কভার যোগ করো';

  @override
  String get addTodayWidget => 'আজ হলো কি না';

  @override
  String get photosCard => 'তোমার ছবি';

  @override
  String get handleLabel => 'ইউজারনেম';

  @override
  String get setupTitle => 'এগুলো ভরো, বাকি পাতা নিজেই ভরে যাবে';

  @override
  String get setupHint => 'এখানের প্রতিটা সংখ্যা তোমার লেখা থেকে আসে। কিছুই কোথাও পাঠানো হয় না।';

  @override
  String get setupWorkout => 'তোমার প্রথম ওয়ার্কআউট লেখো';

  @override
  String get setupWeight => 'তোমার ওজন লেখো';

  @override
  String get setupMeasures => 'তোমার মাপ নাও';

  @override
  String get setupPhoto => 'তোমার প্রথম অগ্রগতির ছবি তোলো';

  @override
  String get progressTitle => 'অগ্রগতি';

  @override
  String get tileVolume30 => 'ভলিউম · 30দি';

  @override
  String get tileAddWeight => 'তোমারটা যোগ করো';

  @override
  String get heatToneTitle => 'হিটের রং';

  @override
  String get heatToneHint => 'শুধু গ্রিড আর শরীরের রং বদলায়।';

  @override
  String get thisWeekTitle => 'এই সপ্তাহ';

  @override
  String get momentsEmptyTitle => 'এখানে এখনও কিছু নেই';

  @override
  String get deletePhotoTitle => 'এই ছবিটা মুছবে?';

  @override
  String get deletePhotoBody => 'এটা চিরতরে চলে যাবে।';

  @override
  String get awardsEarned => 'অর্জিত';

  @override
  String get awardsLocked => 'বন্ধ';

  @override
  String get awardStreak100Name => 'একশো দিন';

  @override
  String get awardWorkouts10Name => 'দশ ওয়ার্কআউট';

  @override
  String get awardWorkouts10Line => 'প্রথম দশটাই সব ঠিক করে দেয়।';

  @override
  String get awardWorkouts365Name => 'তিনশো পঁয়ষট্টি';

  @override
  String get awardWorkouts365Line => 'বছরের প্রতিটা দিনের সমান একটা করে ওয়ার্কআউট, একটা একটা করে লেখা।';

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
  String get awardTonnes10Name => 'দশ টন';

  @override
  String get awardTonnes10Line => 'দশ হাজার কিলো তোমার হাত দিয়ে গেছে।';

  @override
  String get awardHours100Name => 'একশো ঘণ্টা';

  @override
  String get awardHours100Line => 'বারের নিচে একশো ঘণ্টা, হাতে স্টপওয়াচ।';

  @override
  String awardWonOn(String date) {
    return '$date তারিখে অর্জিত';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'gold': 'সোনালি',
      'blue': 'নীল',
      'green': 'সবুজ',
      'other': 'ব্যাজ',
    });
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return '$date থেকে';
  }

  @override
  String levelShort(int n) {
    return 'লেভেল $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'লেভেল $next পর্যন্ত $nটি ওয়ার্কআউট',
      one: 'লেভেল $next পর্যন্ত 1টি ওয়ার্কআউট',
    );
    return '$_temp0';
  }

  @override
  String heightCm(int n) {
    return '$n সেমি';
  }

  @override
  String heatToneName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'ember': 'অঙ্গার',
      'green': 'সবুজ',
      'blue': 'নীল',
      'mono': 'ধূসর',
      'other': 'রং',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$nটি সেট';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return 'এই সপ্তাহে $goal-এর মধ্যে $n';
  }

  @override
  String momentCount(int n) {
    return '$nটি ছবি';
  }

  @override
  String photosSelected(int n) {
    return '$nটি বাছাই';
  }

  @override
  String deletePhotosTitle(int n) {
    return '$nটি ছবি মুছবে?';
  }

  @override
  String get momentsEmptyHint =>
      'জিম, হোয়াইটবোর্ড, প্লেট সাজানো, যা মনে রাখতে চাও তার ছবি তোলো। এগুলো ফোনেই থাকে আর শুধু তুমি দেখো।';

  @override
  String get awardStreak100Line => 'টানা একশো দিন। এটা আর প্রেরণা নয়, এটাই তুমি।';

  @override
  String get coverLabel => 'কভার';

  @override
  String get removeCover => 'কভার সরাও';

  @override
  String get startTitle => 'ওয়ার্কআউট শুরু করো';

  @override
  String get logTitle => 'ওয়ার্কআউট লেখো';

  @override
  String get logHint => 'টাইমার নেই, শুধু যা করেছ তা ভরো।';

  @override
  String get orStartFrom => 'অথবা এখান থেকে শুরু করো';

  @override
  String get pickExercisesOption => 'ব্যায়াম বেছে নাও';

  @override
  String get chooseFocusOption => 'ফোকাস বেছে নাও';

  @override
  String get plannedRoutine => 'পরিকল্পিত';

  @override
  String get logWorkoutAction => 'ওয়ার্কআউট লেখো';

  @override
  String get logging => 'লেখা হচ্ছে';

  @override
  String get placesLabel => 'আমার জায়গা';

  @override
  String get undo => 'ফেরাও';

  @override
  String get deleteSet => 'সেট মুছে ফেলো';

  @override
  String get setDeleted => 'সেট মুছে ফেলা হয়েছে';

  @override
  String get removeWarmup => 'ওয়ার্ম-আপ সরাও';

  @override
  String get addWeightAction => 'ওজন যোগ করো';

  @override
  String get workoutOverview => 'এই ওয়ার্কআউট';

  @override
  String get allExercisesShort => 'সব';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total সেট';
  }

  @override
  String get nowLabel => 'এখন';

  @override
  String get deleteWorkout => 'ওয়ার্কআউট মুছে ফেলো';

  @override
  String get deleteWorkoutBody => 'এই ওয়ার্কআউট আর এর সব সেট তোমার ইতিহাস থেকে মুছে যাবে।';

  @override
  String get themeAuto => 'অটো';

  @override
  String get themeAutoHint => 'ফোন অনুযায়ী';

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
  String get demoSizeTitle => 'ট্রেনিংয়ের সময় ব্যায়ামের ডেমো';

  @override
  String get demoLarge => 'বড়';

  @override
  String get demoSmall => 'ছোট';

  @override
  String get demoOff => 'লুকানো';

  @override
  String get demoLoopTitle => 'ডেমো অ্যানিমেশন';

  @override
  String get demoLoopAlways => 'লুপ';

  @override
  String get demoLoopShort => '10 সেকেন্ড';

  @override
  String get demoLoopHint => 'প্রায় 10 সেকেন্ড চলে আর শুরুর ভঙ্গিতে থামে। আবার দেখতে ডেমোতে ট্যাপ করো।';

  @override
  String get alarmStyleTitle => 'বিশ্রাম শেষ হলে';

  @override
  String get alarmStyleLoud => 'সবসময় বাজবে';

  @override
  String get alarmStyleQuiet => 'সাইলেন্ট মোড মানবে';

  @override
  String get alarmStyleVibrate => 'শুধু ভাইব্রেট';

  @override
  String get alarmStyleHint =>
      'সবসময় বাজবে অ্যালার্মের ভলিউম ব্যবহার করে, সাইলেন্টেও। সাইলেন্ট মোড মানবে নোটিফিকেশনের ভলিউম ব্যবহার করে আর ফোন মিউট থাকলে শুধু ভাইব্রেট করে।';

  @override
  String get suggestedPicks => 'তোমার জন্য পরামর্শ';

  @override
  String get moreOptions => 'আরও বিকল্প';

  @override
  String get suggestInWorkouts => 'দ্রুত ওয়ার্কআউটে পরামর্শ দাও';

  @override
  String get suggestInWorkoutsHint =>
      'বন্ধ থাকলে তোমার জন্য বাছাইয়ে এটা আসবে না। হাতে করে তবুও যোগ করতে পারবে।';

  @override
  String get onbPlaceTitle => 'কোথায় ট্রেনিং করো?';

  @override
  String get onbPlaceWhy =>
      'যেখানে যেখানে ট্রেনিং করো সব বেছে নাও। আমরা প্রতিটায় শুধু সেটাই পরামর্শ দেব যা সেখানে করতে পারো।';

  @override
  String get onbPlaceGear => 'সেখানে কী কী আছে?';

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
    return 'দূরত্ব ($unit)';
  }

  @override
  String get timeCol => 'সময়';

  @override
  String get timePerSideCol => 'সময় / পাশ';

  @override
  String get timeMinutesTitle => 'সময় (মিনিট)';

  @override
  String get timeSecondsTitle => 'সময় (সেকেন্ড)';

  @override
  String distanceTitle(String unit) {
    return 'দূরত্ব ($unit)';
  }

  @override
  String get holdLabel => 'ধরে রাখো';

  @override
  String get stopLabel => 'থামো';

  @override
  String startHold(String time) {
    return 'শুরু · $time';
  }

  @override
  String get exerciseTypeLabel => 'কী দিয়ে লিখবে';

  @override
  String get typeReps => 'রেপ ও ওজন';

  @override
  String get typeTime => 'সময়';

  @override
  String get typeCardio => 'দূরত্ব ও সময়';

  @override
  String get exerciseTypeHint =>
      'দৌড় বা সাঁতারের মতো কার্ডিও দূরত্ব আর সময় লেখে। প্ল্যাঙ্কের মতো ধরে রাখার ব্যায়াম সময় লেখে।';

  @override
  String get howToLabel => 'কীভাবে করবে (ঐচ্ছিক)';

  @override
  String get howToHint => 'প্রতি লাইনে একটা ধাপ';

  @override
  String get editExercise => 'ব্যায়াম বদলাও';

  @override
  String get saveChanges => 'পরিবর্তন সেভ করো';

  @override
  String get noStepsYet => 'এখনও কোনো ধাপ নেই। নিজে লেখো যাতে মনে থাকে তুমি কীভাবে করো।';

  @override
  String get addSteps => 'ধাপগুলো লেখো';

  @override
  String get setTypeRestPause => 'রেস্ট-পজ';

  @override
  String get setTypeNormalInfo => 'সাধারণ সেট। তোমার ভলিউম আর রেকর্ডে গোনা হয়।';

  @override
  String get setTypeWarmupInfo => 'প্রস্তুত হওয়ার হালকা সেট। ভলিউম বা রেকর্ডে গোনা হয় না।';

  @override
  String get setTypeDropInfo => 'একটা সেটের ঠিক পরে ওজন কমাও আর বিশ্রাম না নিয়ে চালিয়ে যাও।';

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
      'যতক্ষণ না আর একটা পরিষ্কার রেপ করতে পারছ ততক্ষণ চালাও। সত্যিই যতগুলো রেপ করেছ সেটাই লেখো।';

  @override
  String get setTypeRestPauseInfo =>
      'সেটের পরে 10 থেকে 20 সেকেন্ড বিশ্রাম নাও, তারপর আরও কয়েকটা রেপ বের করো।';

  @override
  String get planFormatNotes =>
      'ব্যায়ামের নাম ঠিক তালিকায় যেমন আছে তেমনই লেখো। \"sets\", \"reps\" (একটা সংখ্যা বা \"8-12\"-এর মতো পরিসর), \"weight\" (দেওয়া এককে), সেকেন্ডে \"rest\" আর \"days\" ঐচ্ছিক। তালিকায় কার্ডিও বা সময় চিহ্নিত ব্যায়ামের জন্য \"reps\"-এর বদলে \"time\" (সেকেন্ডে, বা \"30:00\"-এর মতো) আর \"distance\" (কিমিতে) ব্যবহার করো; প্রতিটা সেটকে আলাদা মান দিতে \"plan\"-এ লেখো, প্রতি সেটের জন্য একটা এন্ট্রি তার নিজের \"reps\" আর \"weight\" সহ (ওয়ার্ম-আপ সেটের জন্য \"type\": \"warmup\" যোগ করো)। \"superset\": true একটা ব্যায়ামকে পরেরটার সাথে জোড়ে। কয়েক সপ্তাহের জন্য রুটিনগুলো \"weeks\"-এর ভেতরে দলবদ্ধ করো, দ্বিতীয় উদাহরণের মতো।';

  @override
  String get planSets => 'সেট ঠিক করো';

  @override
  String get planSetsHint =>
      'প্রতিটা সেটের ধরন, রেপ আর ওজন বেছে নাও। শেষ সেশন থেকে শুরু করতে ওজন অটোতে রাখো।';

  @override
  String get planHintReps => 'প্রতিটা সেটের ধরন আর রেপ বেছে নাও। অটো শেষ সেশন থেকে শুরু করে।';

  @override
  String get planHintTime => 'প্রতিটা সেটের ধরন আর সময় বেছে নাও। অটো শেষ সেশন থেকে শুরু করে।';

  @override
  String get planHintTimeWeight => 'প্রতিটা সেটের ধরন, সময় আর ওজন বেছে নাও। অটো শেষ সেশন থেকে শুরু করে।';

  @override
  String get planHintCardio => 'প্রতিটা সেটের দূরত্ব আর সময় বেছে নাও। অটো শেষ সেশন থেকে শুরু করে।';

  @override
  String get timeOnly => 'শুধু সময়';

  @override
  String get autoValue => 'অটো';

  @override
  String get clearPlan => 'প্ল্যান মুছে ফেলো';

  @override
  String get shareRoutine => 'রুটিন শেয়ার করো';

  @override
  String get shareWeek => 'আমার সপ্তাহ শেয়ার করো';

  @override
  String get shareWeekHint => 'তোমার সব রুটিন আর প্রতিটার দিন।';

  @override
  String shareMessage(String name) {
    return '$name: যোগ করতে ফাইলটা StrideLift দিয়ে খোলো।';
  }

  @override
  String get importRoutines => 'রুটিন ইমপোর্ট করো';

  @override
  String get importPasteHint =>
      'এখানে একটা রুটিন পেস্ট করো: StrideLift থেকে শেয়ার করা, AI-এর উত্তর, JSON বা CSV।';

  @override
  String get pasteAction => 'পেস্ট করো';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$nটি রুটিন', one: '1টি রুটিন');
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => 'এর সাপ্তাহিক সময়সূচিও ব্যবহার করো';

  @override
  String get useTheirScheduleHint => 'এর আনা দিনগুলো সেই দিনের তোমার প্ল্যানের জায়গা নেবে।';

  @override
  String get addToMyRoutines => 'আমার রুটিনে যোগ করো';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি রুটিন যোগ হয়েছে',
      one: '1টি রুটিন যোগ হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get nothingToImport => 'এখানে StrideLift ইমপোর্ট করার মতো কিছু নেই';

  @override
  String get aiStepCopy =>
      'অনুরোধটা কপি করো। এতে তোমার ব্যায়ামের তালিকা আর StrideLift যে ফরম্যাট পড়ে তা আছে।';

  @override
  String get aiStepAsk => 'যেকোনো AI-তে পেস্ট করো আর বলো কী চাও: সপ্তাহে কয় দিন, লক্ষ্য, কয় সপ্তাহ।';

  @override
  String get aiStepPaste => 'এর উত্তর নিচে পেস্ট করো আর ইমপোর্ট করো। ফাইল লাগবে না।';

  @override
  String get copyForAi => 'AI-এর জন্য কপি করো';

  @override
  String get copiedDone => 'কপি হয়েছে';

  @override
  String get aiPasteHint => 'AI-এর উত্তর এখানে পেস্ট করো';

  @override
  String get importAction => 'ইমপোর্ট করো';

  @override
  String get showFormat => 'ফরম্যাট দেখো';

  @override
  String get shareAsFile => 'ফাইল হিসেবে শেয়ার করো';

  @override
  String get recoveryTab => 'রিকভারি';

  @override
  String recoveryOverall(int pct) {
    return 'শরীর $pct% রিকভার';
  }

  @override
  String get recoveryAllFresh => 'সব রিকভার হয়ে গেছে। যা খুশি ট্রেন করার ভালো দিন।';

  @override
  String recoveryStill(String muscles) {
    return 'এখনও রিকভার হচ্ছে: $muscles';
  }

  @override
  String get recoveryTired => 'ক্লান্ত';

  @override
  String get recoveryFresh => 'তাজা';

  @override
  String get recoveryHint =>
      'পেশিতে ট্যাপ করে দেখো কতটা রিকভার হয়েছে। সাম্প্রতিক সেট বেশি গুরুত্ব পায়, আর ভারী সেট (RPE অনুযায়ী) আরও বেশি।';

  @override
  String recoveryPct(int pct) {
    return '$pct% রিকভার';
  }

  @override
  String readyInHours(int h) {
    return '~$h ঘ-এ তৈরি';
  }

  @override
  String get tplAbcd => 'চার দিন: বুক আর ট্রাইসেপস, পিঠ আর বাইসেপস, পা, কাঁধ আর পেট।';

  @override
  String get tplAbcde => 'পাঁচ দিন, প্রতিদিন একটা পেশির দল: বুক, পিঠ, পা, কাঁধ, বাহু।';

  @override
  String get elapsedCaps => 'কেটেছে';

  @override
  String get tapToChange => 'বদলাতে ট্যাপ করো';

  @override
  String get swipeToSkipHint => 'বিশ্রাম বাদ দিতে টাইমারটা পাশে সোয়াইপ করো।';

  @override
  String get screenLocked => 'স্ক্রিন লক';

  @override
  String get lockedHint => 'আনলক করতে উপরের আঙুলের ছাপে চেপে ধরো';

  @override
  String get liveDoneSet => 'সেট শেষ';

  @override
  String get liveSkipRest => 'বিশ্রাম বাদ দাও';

  @override
  String get livePause => 'থামাও';

  @override
  String get liveResume => 'চালিয়ে যাও';

  @override
  String get liveNext => 'পরের';

  @override
  String liveUpNext(String name) {
    return 'এরপর: $name';
  }

  @override
  String get stickerOpen => 'ছবির উপর শেয়ার করো';

  @override
  String get stickerNoPhoto => 'ছবি ছাড়া';

  @override
  String get stickerWorkout => 'ওয়ার্কআউট';

  @override
  String get stickerStreak => 'স্ট্রিক';

  @override
  String get stickerDate => 'তারিখ';

  @override
  String get stickerHint => 'সরাতে টানো, আকার বদলাতে বা ঘোরাতে পিঞ্চ করো';

  @override
  String get stickerSaved => 'তোমার গ্যালারিতে সেভ হয়েছে';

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
  String get stickerWeek => 'এই সপ্তাহ';

  @override
  String get getReady => 'তৈরি হও';

  @override
  String sideOfTwo(String n) {
    return 'পাশ $n / 2';
  }

  @override
  String get switchSides => 'পাশ বদলাও';

  @override
  String get stickerGallery => 'গ্যালারি';

  @override
  String get stickerCamera => 'ক্যামেরা';

  @override
  String get shareIntroTitle => 'এই রুটিন শেয়ার করো';

  @override
  String get shareIntroBody =>
      'তোমার সঙ্গী, বন্ধু বা পরিবারকে পাঠাও। ওরা একটা ছোট ফাইল পাবে যা StrideLift-এ খোলে আর এক ট্যাপে যোগ হয়, সেট আর ওজনসহ।';

  @override
  String get removedFromRoutine => 'রুটিন থেকে সরানো হয়েছে';

  @override
  String get radarTitle => 'শেষ 30 দিন';

  @override
  String get radarHint => 'দেখো কোন অংশে আরও কাজ লাগবে';

  @override
  String get radarEmpty => 'তোমার ভারসাম্য দেখতে কয়েক দিন ট্রেনিং করো';

  @override
  String get radarBalanced => 'এখন পর্যন্ত ভালো ভারসাম্য';

  @override
  String radarFocus(String list) {
    return 'আরও লাগবে: $list';
  }

  @override
  String get countdownReady => 'তৈরি হও';

  @override
  String get countdownSkip => 'এখনই শুরু করতে ট্যাপ করো';

  @override
  String get countdownSetting => 'শুরুর আগে কাউন্টডাউন';

  @override
  String get effortSetting => 'প্রতি সেটে পরিশ্রম লেখো';

  @override
  String get effortHint =>
      'RPE: 10 মানে আর কিছু বাকি নেই, 8 মানে দুটো রেপ বাকি ছিল। RIR বাকি থাকা রেপ গোনে। কোনো সেটে এটা থাকলে আনুমানিক 1RM RPE চার্ট ব্যবহার করে।';

  @override
  String get rirHint => '0 মানে আর কিছু বাকি নেই, 2 মানে দুটো রেপ বাকি ছিল।';

  @override
  String get addWeekWidget => 'সপ্তাহের উইজেট যোগ করো';

  @override
  String get gamificationSetting => 'মেডেল আর লেভেল';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$nটি রেপ', one: '$nটি রেপ');
    return '$_temp0';
  }

  @override
  String get prBestSet => 'সেরা সেট';

  @override
  String get weekStartSetting => 'সপ্তাহ শুরু হয়';

  @override
  String get streakByGoalSetting => 'Streak by weekly goal';

  @override
  String get stepOutOfWorkout => 'থামাও আর বেরোও';

  @override
  String get saveToRoutine => 'পরিবর্তন রুটিনে সেভ করো';

  @override
  String get routineUpdated => 'রুটিন আপডেট হয়েছে';

  @override
  String saveChangesTitle(String name) {
    return '$name-এ পরিবর্তন সেভ করবে?';
  }

  @override
  String get saveChangesBody => 'পরেরবার শুরু করলে রুটিনে এই পরিবর্তনগুলো থাকবে।';

  @override
  String get routineOrderChanged => 'ব্যায়ামের নতুন ক্রম';

  @override
  String get mineOnly => 'তোমার বানানো';

  @override
  String createNamed(String name) {
    return 'এখানে নেই? “$name” বানাও';
  }

  @override
  String get orStartWith => 'অথবা এটা দিয়ে শুরু করো';

  @override
  String get warmupFocus => 'ওয়ার্ম-আপ';

  @override
  String get warmupFocusHint => 'মোবিলিটি আর অ্যাক্টিভেশন, সরঞ্জামসহ বা ছাড়া';

  @override
  String get cardioFocus => 'কার্ডিও';

  @override
  String get cardioPickHint => 'Tap what you want to do today, one or more.';

  @override
  String get cardioFocusHint => 'দৌড়, সাইকেল, রোয়িং বা স্কিপিং, দূরত্ব আর সময় দিয়ে';

  @override
  String get homeRecommended => 'হোমে প্রস্তাবিত';

  @override
  String get homeRoutines => 'হোমে রুটিন';

  @override
  String get homeRoutinesHint => 'সবশেষে করাটা আগে';

  @override
  String get homeWeekStats => 'হোমে এই সপ্তাহ';

  @override
  String get homeWeekStatsHint => 'সপ্তাহের ভলিউম, সেট আর PR';

  @override
  String get stepsSetting => 'Health Connect থেকে পদক্ষেপ';

  @override
  String get stepsSettingHint => 'হোমে আজকের পদক্ষেপ';

  @override
  String get stepsToday => 'আজকের পদক্ষেপ';

  @override
  String stepsOfGoal(String goal) {
    return '$goal-এর মধ্যে';
  }

  @override
  String stepsTodayCount(String count) {
    return 'আজ $count পদক্ষেপ';
  }

  @override
  String get stepsGoal => 'দৈনিক পদক্ষেপের লক্ষ্য';

  @override
  String get stepsNoAccess => 'তোমার পদক্ষেপে প্রবেশাধিকার নেই';

  @override
  String get stepsGrant => 'Health Connect-এ অনুমতি দিতে ট্যাপ করো';

  @override
  String get stepsInfoRead =>
      'এটা শুধু তোমার পদক্ষেপের সংখ্যা পড়ে। অন্য কিছু কখনো পড়ে না, আর Health Connect-এ লেখেও না।';

  @override
  String get stepsInfoLocal => 'Your steps stay on your phone and in your own backups.';

  @override
  String get stepsInfoOff => 'সেটিংস বা Health Connect-এ যেকোনো সময় বন্ধ করো।';

  @override
  String get stepsManage => 'অনুমতি সামলাও';

  @override
  String get routineDoneToday => 'আজকের মতো শেষ · দারুণ';

  @override
  String get trainAgain => 'আবার ট্রেনিং করো';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n দিন আগে',
      one: 'গতকাল করা',
      zero: 'আজ করা',
    );
    return '$_temp0';
  }

  @override
  String get archivedFilter => 'আর্কাইভ';

  @override
  String get archiveExercise => 'ব্যায়াম আর্কাইভ করো';

  @override
  String get restoreExercise => 'ফিরিয়ে আনো';

  @override
  String get archivedToast => 'ব্যায়াম আর্কাইভ হয়েছে';

  @override
  String get archivedToastHint => 'ব্যায়াম › আর্কাইভ-এ খুঁজে পাবে';

  @override
  String get archivedBanner => 'আর্কাইভ। এটা তালিকা আর পরামর্শের বাইরে থাকে; তোমার ইতিহাস রাখা আছে।';

  @override
  String get videoMarksHint => 'কোনো ধাপে থামাও আর পিনে ট্যাপ করো, পরেরবার সরাসরি সেখানে যেতে।';

  @override
  String get videoMarkHere => 'এই ধাপটা এখানে চিহ্নিত করো';

  @override
  String get sectionGeneral => 'সাধারণ';

  @override
  String get sectionTraining => 'ট্রেনিং';

  @override
  String get sectionAlerts => 'রিমাইন্ডার ও অ্যালার্ম';

  @override
  String get sectionHome => 'হোম';

  @override
  String get sectionWidgets => 'উইজেট';

  @override
  String get sectionData => 'ডেটা ও ব্যাকআপ';

  @override
  String get multiPlanSetting => 'দিনে কয়েকটা রুটিন';

  @override
  String get multiPlanHint => 'এই দিনের প্রতিটা রুটিনে ট্যাপ করো। যে ক্রমে যোগ করবে সেই ক্রমে চলবে।';

  @override
  String routineOfDay(int n, int total) {
    return 'আজ $total-এর মধ্যে $n';
  }

  @override
  String get nextToday => 'আজ এরপর';

  @override
  String get planAboutMe => 'আমার সম্পর্কে:';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex, $age বছর, উচ্চতা $height, $weight।';
  }

  @override
  String planDays(int n) {
    return 'আমি সপ্তাহে $n দিন ট্রেনিং করতে চাই।';
  }

  @override
  String get planNoHistory =>
      'এখনও কোনো ওয়ার্কআউট লেখা নেই: আমাকে শিক্ষানবিশ ধরো আর ভলিউম ও ওজন সাবধানে রাখো।';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'শেষ 30 দিনে $nটি ওয়ার্কআউট লেখা।',
      one: 'শেষ 30 দিনে 1টি ওয়ার্কআউট লেখা।',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => 'সাম্প্রতিক সেরা সেট';

  @override
  String get planAskFirst =>
      'যদি আমার লক্ষ্য (শক্তি, পেশি, চর্বি কমানো বা সাধারণ ফিটনেস) বা প্রতিটা সেশন কতক্ষণ হতে পারে না জানো, আগে একটা ছোট বার্তায় জিজ্ঞেস করো। উত্তর পেলে শুধু JSON-এ উত্তর দাও।';

  @override
  String get backToTop => 'উপরে ফেরো';

  @override
  String get deleteExerciseTitle => 'এই ব্যায়াম মুছবে?';

  @override
  String deleteExerciseBody(String name) {
    return '\"$name\" তোমার লাইব্রেরি আর রুটিন থেকে মুছে যাবে। তোমার আগের সেট রাখা থাকবে।';
  }

  @override
  String get exportForStravaHint =>
      'ব্রাউজারে strava.com/upload/select-এ আপলোড করো (Strava অ্যাপ ফাইল ইমপোর্ট করতে পারে না)। এটা তোমার সেটসহ Weight Training হিসেবে দেখা যাবে।';

  @override
  String get manualStartTime => 'শুরুর সময়';

  @override
  String get manualDuration => 'সময়কাল';

  @override
  String get manualDurationUnset => 'সময়কাল যোগ করো';

  @override
  String get stravaRow => 'Strava-য় এক্সপোর্ট করো (বেটা)';

  @override
  String get stravaBeta => 'বেটা';

  @override
  String get stravaIntro =>
      'Strava-য় নিতে একটা ওয়ার্কআউট বেছে নাও। একটা .fit ফাইল পাবে: ব্রাউজারে strava.com/upload/select-এ আপলোড করো আর এটা তোমার সেটসহ Weight Training হিসেবে দেখা যাবে।';

  @override
  String shareTo(String app) {
    return 'Share to $app';
  }

  @override
  String get shareMore => 'More';

  @override
  String get shareFeed => 'My feed';

  @override
  String get stravaEmpty => 'এখনও এক্সপোর্ট করার মতো ওয়ার্কআউট নেই।';

  @override
  String get tapToPause => 'থামাতে ট্যাপ করো';

  @override
  String get holdPausedHint => 'থামানো · চালাতে ট্যাপ করো';

  @override
  String get finishHoldNow => 'সেট এখনই শেষ করো';

  @override
  String get barWeightExercise => 'বার বা স্লেজের ওজন';

  @override
  String get barWeightHint => 'প্লেট ক্যালকুলেটর ব্যবহার করে';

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
  String get barWeightCustom => 'তোমার · রিসেট করতে ট্যাপ করো';

  @override
  String get groupRename => 'দলের নাম বদলাও';

  @override
  String get groupUngroup => 'দল সরাও, রুটিন রাখো';

  @override
  String get groupDeleteAll => 'দল আর রুটিন মুছে ফেলো';

  @override
  String groupDeleteTitle(String name) {
    return '“$name” মুছবে?';
  }

  @override
  String groupDeleteBody(String count) {
    return '$count মুছে যাবে। তোমার ওয়ার্কআউটের ইতিহাস রাখা থাকবে।';
  }

  @override
  String get tplRr => 'r/bodyweightfitness-এর ক্লাসিক: সপ্তাহে তিন দিন ফুল বডি। সহজ লাগলে এক ধাপ উপরে।';

  @override
  String get levelUpKicker => 'পরের ধাপ';

  @override
  String levelUpBody(int reps, String name) {
    return '$name-এ টানা দুটো ওয়ার্কআউটে 3×$reps। পরের ধাপের জন্য তৈরি?';
  }

  @override
  String levelUpSwap(String routine) {
    return '$routine-এ বদলাও';
  }

  @override
  String get levelUpSee => 'কীভাবে করে দেখো';

  @override
  String get levelUpLater => 'এখন না';

  @override
  String get levelUpStay => 'এটাই রাখো';

  @override
  String levelUpSwapped(String name, String routine) {
    return '$name এখন $routine-এ';
  }

  @override
  String get levelUpStayed => 'এটার জন্য আর লেভেল-আপের পরামর্শ নয়';

  @override
  String get levelHintsSetting => 'পরের ধাপের পরামর্শ দাও';

  @override
  String get heatmapLabelsSetting => 'অ্যাক্টিভিটি মানচিত্রে দিন আর মাস';

  @override
  String get rmPercent => 'শতাংশ';

  @override
  String rmAtPercent(String pct) {
    return 'তোমার সর্বোচ্চের $pct';
  }

  @override
  String get copyWorkout => 'লেখা হিসেবে কপি করো';

  @override
  String get goalSet => 'লক্ষ্য ঠিক করো';

  @override
  String get goalTargetReps => 'লক্ষ্য রেপ';

  @override
  String goalToGo(String value) {
    return 'আর $value';
  }

  @override
  String get goalReached => 'লক্ষ্য পূরণ';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n দিন বাকি', one: '1 দিন বাকি');
    return '$_temp0';
  }

  @override
  String get goalOverdue => 'তারিখ পেরিয়ে গেছে';

  @override
  String get goalDeadline => 'শেষ তারিখ';

  @override
  String get goalNoDeadline => 'শেষ তারিখ নেই';

  @override
  String get goalRemove => 'লক্ষ্য সরাও';

  @override
  String get exerciseNameMissing => 'একটা নাম দাও';

  @override
  String get aliasesLabel => 'অন্য নাম (ঐচ্ছিক)';

  @override
  String get aliasesHint => 'অন্য নাম, কমা দিয়ে আলাদা';

  @override
  String alsoCalled(String names) {
    return 'আরও: $names';
  }

  @override
  String get addToRoutine => 'রুটিনে যোগ করো';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি রুটিনে',
      one: '1টি রুটিনে',
      zero: 'এখনও কোনো রুটিনে নেই',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => 'আগে থেকেই আছে';

  @override
  String get restInRoutine => 'এই রুটিনে বিশ্রাম';

  @override
  String get restInRoutineHint => 'ব্যায়ামের মতোই';

  @override
  String get restInRoutineReset => 'শুধু এখানে · ফেরাতে ট্যাপ করো';

  @override
  String get swapExercise => 'ব্যায়াম বদলাও';

  @override
  String get swapShort => 'বদলাও';

  @override
  String swapHint(String name) {
    return '$name-এর বদলে, শুধু আজকের জন্য। শেষ করলে এটা রুটিনে রাখতে পারবে।';
  }

  @override
  String get swapKeepsDone => 'যে সেটগুলো করে ফেলেছ সেগুলো লেখা থাকবে; নতুনটা বাকিটা সামলাবে।';

  @override
  String swapSameMuscle(String muscle) {
    return 'একই পেশি · $muscle';
  }

  @override
  String get swapDoneBefore => 'আগে করা';

  @override
  String get multiPlanSettingHint => 'একই দিনে একাধিক রুটিন';

  @override
  String get levelHintsHint => 'কঠিন সংস্করণের পরামর্শ দেয়';

  @override
  String get focusCardHint => 'আজকের রুটিন, হোমের একদম উপরে';

  @override
  String get gamificationHint => 'মেডেল, লেভেল আর উদযাপন';

  @override
  String get exerciseSettings => 'এই ব্যায়ামের সেটিংস';

  @override
  String get exerciseSettingsHint => 'বিশ্রাম, অগ্রগতি, ওয়ার্ম-আপ আর আরও';

  @override
  String get appIcon => 'অ্যাপ আইকন';

  @override
  String get appIconHint => 'হোম স্ক্রিনে StrideLift দেখতে কেমন';

  @override
  String get appIconColors => 'রং';

  @override
  String get appIconDesigns => 'ডিজাইন';

  @override
  String get appIconNote => 'হোম স্ক্রিনে পরিবর্তন দেখাতে কয়েক সেকেন্ড লাগতে পারে।';

  @override
  String get appIconDefault => 'আসল';

  @override
  String get appIconLight => 'হালকা';

  @override
  String get appIconSand => 'বালি';

  @override
  String get appIconGraphite => 'গ্রাফাইট';

  @override
  String get appIconSage => 'সেজ';

  @override
  String get appIconNight => 'রাত';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => 'পদক';

  @override
  String get appIconGlass => 'কাচ';

  @override
  String get appIconStopwatch => 'স্টপওয়াচ';

  @override
  String get appIconMarble => 'মার্বেল';

  @override
  String get nfcRow => 'NFC স্টিকার';

  @override
  String get nfcRowHint => 'ফোন কাছে এনে আজকের ওয়ার্কআউট দেখো';

  @override
  String get nfcTitle => 'NFC স্টিকার';

  @override
  String get nfcSubtitle => 'পুরো সপ্তাহের জন্য একটি স্টিকার';

  @override
  String get nfcPoint1 => 'আজকের ওয়ার্কআউট, তৈরি';

  @override
  String get nfcPoint1Body =>
      'ফোন কাছে আনো, আজকের রুটিন তার এক্সারসাইজসহ খুলে যাবে। তৈরি হলে নিজেই শুরু করো।';

  @override
  String get nfcPoint2 => 'বিশ্রামের দিনে জানিয়ে দেয়';

  @override
  String get nfcPoint2Body => 'আজ বিশ্রামের দিন হলে দেখতে পাবে, আর চাইলে তবুও ট্রেনিং করতে পারো।';

  @override
  String get nfcPoint3 => 'একবার লিখলেই হয়';

  @override
  String get nfcPoint3Body => 'যখন খুশি প্ল্যান বদলাও: স্টিকার সবসময় সেদিনের নির্ধারিত ওয়ার্কআউট খোলে।';

  @override
  String get nfcUse => 'স্টিকার ব্যবহার করো';

  @override
  String get nfcUseHint => 'বন্ধ থাকলে স্টিকার কাছে আনলে কিছুই হয় না';

  @override
  String get nfcWrite => 'স্টিকার লেখো';

  @override
  String get nfcOn => 'চালু';

  @override
  String get nfcOff => 'বন্ধ';

  @override
  String get todayRestBody => 'বিশ্রামও প্ল্যানের অংশ। রিকভারির সময় পেশি বাড়ে।';

  @override
  String get todayNotNow => 'এখন না';

  @override
  String get nfcWaitTitle => 'স্টিকার ফোনের কাছে আনো';

  @override
  String get nfcWaitBody => 'ফোনের পেছনে, ক্যামেরার কাছে, কাঁপা পর্যন্ত ধরে রাখো।';

  @override
  String get nfcTip => 'যেকোনো NTAG213, 215 বা 216 স্টিকার চলবে। এগুলোই সবচেয়ে প্রচলিত আর খুব সস্তা।';

  @override
  String get nfcDoneTitle => 'স্টিকার তৈরি';

  @override
  String get nfcDoneBody => 'এমন জায়গায় লাগাও যেখানে পৌঁছেই চোখে পড়ে: জিম ব্যাগ, বোতল বা লকার।';

  @override
  String get nfcOffTitle => 'NFC বন্ধ আছে';

  @override
  String get nfcOffBody => 'স্টিকার লিখতে ফোনের সেটিংসে NFC চালু করো।';

  @override
  String get nfcOpenSettings => 'সেটিংস খোলো';

  @override
  String get nfcFailTitle => 'লেখা গেল না';

  @override
  String get nfcErrLocked => 'এই স্টিকার লক করা, এতে লেখা যায় না।';

  @override
  String get nfcErrSmall => 'এই স্টিকারে আঁটে না। NTAG213 বা বড় কিছু ব্যবহার করো।';

  @override
  String get nfcErrLost => 'শেষ হওয়ার আগেই স্টিকার নড়ে গেছে। স্থির রেখে আবার চেষ্টা করো।';

  @override
  String get nfcErrUnsupported => 'এই স্টিকার সমর্থিত নয়। NTAG213, 215 বা 216 ব্যবহার করো।';

  @override
  String get nfcRetry => 'আবার চেষ্টা করো';

  @override
  String get raceTitle => 'গত সেশনের তুলনায়';

  @override
  String raceSince(String date) {
    return '$date-এর তুলনায়';
  }

  @override
  String get raceAhead => 'তুমি এগিয়ে';

  @override
  String get raceBehind => 'এখনও ধরছ';

  @override
  String get raceEven => 'সমানে সমান';

  @override
  String get raceToday => 'আজ';

  @override
  String get raceThen => 'তখন';

  @override
  String get raceHint => 'শুধু একই সেট তুলনা হয়: 2টি করলে সেদিনের প্রথম 2টির সাথে।';

  @override
  String get placeActiveNow => 'তুমি এখানে';

  @override
  String get placeTapToUse => 'এখানে ট্রেনিং করতে ট্যাপ করো';

  @override
  String get intervalDays => 'দিন';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target দিন';
  }

  @override
  String get toolNameRpe => 'RPE লোড';

  @override
  String get toolTitleRpe => 'RPE অনুযায়ী লোড';

  @override
  String get toolDescRpe => 'যে পরিশ্রম চাও তার জন্য ওজন';

  @override
  String get toolNameDots => 'শক্তির স্তর';

  @override
  String get toolTitleDots => 'শক্তির স্তর (DOTS)';

  @override
  String get toolDescDots => 'তোমার ওজনের তুলনায় তোমার শক্তি';

  @override
  String rpeResultHint(int reps, String rpe) {
    return 'RPE $rpe-এ $reps রেপের জন্য';
  }

  @override
  String get rpeYourSet => 'এইমাত্র করা একটা সেট';

  @override
  String get rpeGoal => 'যা করতে চাও';

  @override
  String rpeOneRmLine(String value) {
    return 'আনুমানিক 1RM: $value';
  }

  @override
  String get rpeExplain => 'RPE 10 মানে আর একটাও হতো না; 8 মানে দুটো বাকি ছিল।';

  @override
  String get dotsBestLifts => 'তোমার সেরা লিফট';

  @override
  String get dotsSquat => 'স্কোয়াট';

  @override
  String get dotsBench => 'বেঞ্চ প্রেস';

  @override
  String get dotsDeadlift => 'ডেডলিফট';

  @override
  String dotsTotalLine(String value) {
    return 'মোট: $value';
  }

  @override
  String get dotsExplain =>
      'তোমার শক্তি যে কারও সাথে তুলনা করে, তার ওজন যা-ই হোক। তোমার সেরা একক রেপ, বা আনুমানিক 1RM ব্যবহার করো।';

  @override
  String get dotsLevel0 => 'শিক্ষানবিশ';

  @override
  String get dotsLevel1 => 'মাঝারি';

  @override
  String get dotsLevel2 => 'উন্নত';

  @override
  String get dotsLevel3 => 'খুব উন্নত';

  @override
  String get dotsLevel4 => 'এলিট';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Wilks স্কোর';

  @override
  String get toolDescWilks => 'ক্লাসিক পাওয়ারলিফটিং স্কোর';

  @override
  String get wilksExplain =>
      'ক্লাসিক পাওয়ারলিফটিং সূত্র। 2020 সালে DOTS এর জায়গা নিয়েছে, কিন্তু অনেক প্রতিযোগিতা আর র‍্যাঙ্কিং এখনও এটা ব্যবহার করে।';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => 'চর্বিহীন ভর সূচক';

  @override
  String get toolDescFfmi => 'তোমার উচ্চতার তুলনায় কতটা পেশি';

  @override
  String get ffmiBodyFat => 'বডি ফ্যাট';

  @override
  String ffmiLeanLine(String value) {
    return 'চর্বিহীন ভর: $value';
  }

  @override
  String get ffmiExplain =>
      'BMI-এর মতো, তবে চর্বি বাদে: শুধু তোমার চর্বিহীন ভর গোনে। উচ্চতা অনুযায়ী সমন্বয় করা, যাতে লম্বা আর খাটো মানুষের তুলনা ন্যায্য হয়।';

  @override
  String get ffmiLevel0 => 'গড়ের নিচে';

  @override
  String get ffmiLevel1 => 'গড়';

  @override
  String get ffmiLevel2 => 'গড়ের উপরে';

  @override
  String get ffmiLevel3 => 'চমৎকার';

  @override
  String get ffmiLevel4 => 'অসাধারণ';

  @override
  String get rpeEffortLabel => 'পরিশ্রম (RPE)';

  @override
  String get restRowHint => 'সেটের মাঝে, যদি না ব্যায়ামের নিজের থাকে';

  @override
  String get effortRowHint => 'প্রতিটা সেটে RPE বা RIR লেখো';

  @override
  String get countdownHint => 'প্রথম সেটের আগে 3, 2, 1';

  @override
  String get keepScreenOnHint => 'ট্রেনিংয়ের সময় স্ক্রিন চালু থাকে';

  @override
  String get librePodsHrmSetting => 'Control AirPods heart rate with LibrePods';

  @override
  String get librePodsHrmHint =>
      'Starts heart rate on your AirPods Pro 3 with the workout, shows it live and stops it at the end';

  @override
  String get librePodsHrmMissing => 'LibrePods isn\'t installed, so this does nothing yet';

  @override
  String get demoSizeRowHint => 'ওয়ার্কআউটের সময় ব্যায়ামের ছবি';

  @override
  String get demoLoopRowHint => 'অ্যানিমেশন বারবার চলবে নাকি থামবে';

  @override
  String get trainReminderRowHint => 'ট্রেনিংয়ের দিনে একটা খোঁচা';

  @override
  String get alarmSoundRowHint => 'বিশ্রাম শেষ হলে কী বাজবে';

  @override
  String get alarmStyleRowHint => 'সাইলেন্ট মোডে বাজবে কি না';

  @override
  String get recommendedRowHint => 'হোমে আমাদের প্রস্তাবিত ব্যায়াম';

  @override
  String get weightStepSetting => 'ওজনের ধাপ';

  @override
  String get weightStepHint => '− আর + বোতাম কতটা যোগ করে';

  @override
  String get prBestWorkout => 'সেরা ওয়ার্কআউট';

  @override
  String get mergeExercise => 'মেশাও';

  @override
  String mergeExerciseInto(String name) {
    return '$name-কে মেশাও এর সাথে…';
  }

  @override
  String get mergeExerciseTitle => 'ব্যায়াম মেশাবে?';

  @override
  String mergeExerciseBody(String from, String to) {
    return '\"$from\"-এর পুরো ইতিহাস \"$to\"-তে চলে যাবে। \"$from\" তোমার লাইব্রেরিতে থেকে যাবে। এটা ফেরানো যাবে না।';
  }

  @override
  String get mergedToast => 'ইতিহাস মেশানো হয়েছে';

  @override
  String get nutrition => 'পুষ্টি';

  @override
  String get nutritionHomeEmpty => 'পানি, প্রোটিন আর ক্যালরি';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · $protein গ্রা প্রোটিন';
  }

  @override
  String get nutritionToday => 'আজ';

  @override
  String get nutritionYesterday => 'গতকাল';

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
  String get nutritionGoals => 'দৈনিক লক্ষ্য';

  @override
  String get kcalLabel => 'ক্যালরি';

  @override
  String get kcalOver => 'বেশি';

  @override
  String get waterLabel => 'পানি';

  @override
  String get waterDone => 'লক্ষ্য পূরণ';

  @override
  String get waterCustom => 'অন্য পরিমাণ';

  @override
  String get glassSize => 'গ্লাসের আকার';

  @override
  String get supplementsLabel => 'সাপ্লিমেন্ট';

  @override
  String get suppDoctor => 'From my doctor, such as iron';

  @override
  String get supplementsEmpty => 'যোগ করতে একটায় ট্যাপ করো, বা নিজের জন্য +।';

  @override
  String get supplementsOwn => 'If you take something regularly, you can add it here.';

  @override
  String get addSupplement => 'নতুন সাপ্লিমেন্ট';

  @override
  String get supplementNameHint => 'ক্রিয়েটিন, ভিটামিন D…';

  @override
  String removeSupplementTitle(String name) {
    return '$name সরাবে?';
  }

  @override
  String get removeSupplementBody => 'যে দিনগুলো খাওয়া বলে চিহ্নিত করেছিলে সেগুলোও যাবে।';

  @override
  String get suppCreatine => 'ক্রিয়েটিন';

  @override
  String get suppVitaminD => 'ভিটামিন D';

  @override
  String get suppOmega3 => 'ওমেগা-3';

  @override
  String get suppMagnesium => 'ম্যাগনেসিয়াম';

  @override
  String get suppMultivitamin => 'মাল্টিভিটামিন';

  @override
  String get suppCaffeine => 'ক্যাফেইন';

  @override
  String get myFoods => 'আমার খাবার';

  @override
  String get newFood => 'নতুন খাবার';

  @override
  String get editFood => 'খাবার বদলাও';

  @override
  String get foodNameHint => 'হুয়ে প্রোটিন, ওটস, পাউরুটি…';

  @override
  String get servingLabel => 'পরিবেশন';

  @override
  String get servingHint => '1 স্কুপ · 30 গ্রা';

  @override
  String get perServing => 'প্রতি পরিবেশনে';

  @override
  String get servingsLabel => 'পরিবেশন';

  @override
  String get foodPhotoHint => 'সাদামাটা ব্যাকগ্রাউন্ডে এটা স্টিকার হয়ে যায়।';

  @override
  String get cutoutWorking => 'কাটা হচ্ছে…';

  @override
  String get cutoutTry => 'ব্যাকগ্রাউন্ড সরাও';

  @override
  String get cutoutKeep => 'পুরো ছবি';

  @override
  String deleteFoodTitle(String name) {
    return '$name মুছবে?';
  }

  @override
  String get deleteFoodBody => 'এটা তোমার খাবার থেকে চলে যাবে। যা আগে লিখেছ তা থাকবে।';

  @override
  String get mealBreakfast => 'সকালের নাস্তা';

  @override
  String get mealLunch => 'দুপুরের খাবার';

  @override
  String get mealDinner => 'রাতের খাবার';

  @override
  String get mealSnacks => 'জলখাবার';

  @override
  String get nothingLogged => 'এখনও কিছু লেখা নেই।';

  @override
  String addToMeal(String meal) {
    return '$meal-এ যোগ করো';
  }

  @override
  String get quickAdd => 'দ্রুত যোগ';

  @override
  String get quickAddHint => 'শুধু সংখ্যা, খাবার সেভ না করে।';

  @override
  String get quickAddName => 'কী ছিল? (ঐচ্ছিক)';

  @override
  String get logFood => 'যোগ করো';

  @override
  String loggedToast(String meal) {
    return '$meal-এ যোগ হয়েছে';
  }

  @override
  String get entryRemoved => 'সরানো হয়েছে';

  @override
  String get goalsFromProfile => 'আমার প্রোফাইল থেকে হিসাব করো';

  @override
  String get goalsFromPlan => 'Use the numbers of My plan';

  @override
  String get goalsFromProfileHint =>
      'তোমার প্রোফাইল থেকে ক্যালরি, আর শরীরের প্রতি কিলোতে 1.8 গ্রা প্রোটিন ও 35 মিলি পানি।';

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
  String get kcalEaten => 'খাওয়া';

  @override
  String get kcalRemaining => 'বাকি';

  @override
  String waterTapHint(String amount) {
    return 'গ্লাসে ট্যাপ করো: + $amount';
  }

  @override
  String get shakeEmpty => 'তোমার শেক বেছে নিতে ট্যাপ করো';

  @override
  String shakeTapHint(String name) {
    return 'ট্যাপ করো: + $name';
  }

  @override
  String get shakePick => 'তোমার শেক';

  @override
  String get shakePickHint => 'শেকারে ট্যাপ করো, এক বারেই লেখা হয়ে যাবে।';

  @override
  String get proteinLetter => 'P';

  @override
  String get carbsLetter => 'C';

  @override
  String get fatLetter => 'F';

  @override
  String get addBurnedLabel => 'পোড়ানো ক্যালরি যোগ করো';

  @override
  String get addBurnedHint =>
      'তোমার লক্ষ্য আগে থেকেই তোমার সাধারণ অ্যাক্টিভিটি গোনে। শুধু যদি নিজেকে বসে থাকা হিসেবে ঠিক করে থাকো তবেই চালু করো: এটা বিশ্রামের উপরে প্রতিটা ওয়ার্কআউটে পোড়া ক্যালরি যোগ করে।';

  @override
  String get amountLabel => 'পরিমাণ';

  @override
  String amountIn(String unit) {
    return 'পরিমাণ ($unit)';
  }

  @override
  String get bodyweightLabel => 'শরীরের ওজন';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি খাবার কপি হয়েছে',
      one: '1টি খাবার কপি হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => 'যা আগে লিখেছ তা যেমন আছে তেমনই থাকবে।';

  @override
  String get fiberLabel => 'ফাইবার';

  @override
  String get sugarLabel => 'চিনি';

  @override
  String get sodiumLabel => 'সোডিয়াম';

  @override
  String get foodDatabase => 'খাবারের ডেটাবেস';

  @override
  String get kcalBurned => 'পোড়ানো';

  @override
  String get mealOptions => 'খাবারের বিকল্প';

  @override
  String get moreNutrients => 'ফাইবার, চিনি আর সোডিয়াম';

  @override
  String ofGoal(String goal, String unit) {
    return '$goal $unit-এর মধ্যে';
  }

  @override
  String per100(String unit) {
    return 'প্রতি 100 $unit';
  }

  @override
  String get perServingShort => 'প্রতি পরিবেশনে';

  @override
  String get foodCategory => 'বিভাগ';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countটি', one: '1টি');
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count টুকরো', one: '1 টুকরো');
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count স্কুপ', one: '1 স্কুপ');
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count টেবিল চামচ',
      one: '1 টেবিল চামচ',
    );
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count চা চামচ',
      one: '1 চা চামচ',
    );
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count কাপ', one: '1 কাপ');
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count গ্লাস', one: '1 গ্লাস');
    return '$_temp0';
  }

  @override
  String get recentFoods => 'সাম্প্রতিক';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি খাবার',
      one: '1টি খাবার',
    );
    return '$_temp0';
  }

  @override
  String get renameLabel => 'নাম বদলাও';

  @override
  String get repeatFrom => 'এখান থেকে আবার';

  @override
  String get repeatNone => 'অন্য দিনে এই খাবারের জন্য এখনও কিছু লেখা নেই।';

  @override
  String get restDayGoals => 'বিশ্রামের দিনে আলাদা লক্ষ্য';

  @override
  String get trainingDays => 'ট্রেনিংয়ের দিন';

  @override
  String get restDays => 'বিশ্রামের দিন';

  @override
  String get trainingDay => 'ট্রেনিংয়ের দিন';

  @override
  String get saveAsMeal => 'খাবার হিসেবে সেভ করো';

  @override
  String get savedMealNameHint => 'যেমন রোজকার নাস্তা';

  @override
  String get savedMealToast => 'খাবার সেভ হয়েছে';

  @override
  String get savedMeals => 'সেভ করা খাবার';

  @override
  String get searchFoodsHint => 'খাবার খোঁজো';

  @override
  String get searchFoodsEmpty => 'ছবিসহ 500-র বেশি খাবার খোঁজো, বা নিজের যোগ করো।';

  @override
  String searchFoodsNone(String query) {
    return '\"$query\"-এর জন্য কিছু পাওয়া যায়নি। নিজের খাবার হিসেবে বানাও।';
  }

  @override
  String get servingWeight => 'গ্রাম';

  @override
  String get weekAverage => 'এই সপ্তাহ';

  @override
  String get weekAvgEnergy => 'দৈনিক গড়';

  @override
  String get weekAvgProtein => 'দিনে প্রোটিন';

  @override
  String get weekEnergyOnTarget => 'ক্যালরি লক্ষ্যে';

  @override
  String get weekProteinOnTarget => 'প্রোটিন লক্ষ্যে';

  @override
  String weekProteinAvg(int grams) {
    return 'দিনে $grams গ্রা প্রোটিন';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$days দিনের মধ্যে $met দিন লক্ষ্যে';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিন লেখা',
      one: '1 দিন লেখা',
    );
    return '$_temp0';
  }

  @override
  String get weekNoData => 'এখনও কিছু লেখা নেই';

  @override
  String get weekOnTargetHint => 'লক্ষ্যে মানে: ক্যালরি লক্ষ্যের 10%-এর মধ্যে আর অন্তত 90% প্রোটিন।';

  @override
  String get weightGoalLabel => 'লক্ষ্য ওজন';

  @override
  String weightGoalTitle(String unit) {
    return 'লক্ষ্য ওজন ($unit)';
  }

  @override
  String weightGoalLine(String weight) {
    return 'লক্ষ্য $weight';
  }

  @override
  String get weightGoalNone => 'লক্ষ্য ঠিক করতে চেপে ধরো';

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
  String get weightGoalReached => 'লক্ষ্য পূরণ';

  @override
  String weightToLose(String weight) {
    return 'আরও $weight কমাতে হবে';
  }

  @override
  String weightToGain(String weight) {
    return 'আরও $weight বাড়াতে হবে';
  }

  @override
  String get aminoHis => 'হিস্টিডিন';

  @override
  String get aminoIle => 'আইসোলিউসিন';

  @override
  String get aminoLeu => 'লিউসিন';

  @override
  String get aminoLys => 'লাইসিন';

  @override
  String get aminoSaa => 'মেথিওনিন';

  @override
  String get aminoAaa => 'ফিনাইলঅ্যালানিন';

  @override
  String get aminoThr => 'থ্রিওনিন';

  @override
  String get aminoTrp => 'ট্রিপটোফ্যান';

  @override
  String get aminoVal => 'ভ্যালিন';

  @override
  String get animalProtein => 'প্রাণিজ প্রোটিন';

  @override
  String get proteinQuality => 'প্রোটিনের মান';

  @override
  String get qualityComplete => 'সম্পূর্ণ';

  @override
  String get qualityAlmost => 'প্রায় সম্পূর্ণ';

  @override
  String get qualityIncomplete => 'অসম্পূর্ণ';

  @override
  String get qualityNoData => 'এখনও ডেটা নেই';

  @override
  String get qualityNoDataHint => 'তোমার অ্যামিনো অ্যাসিড দেখতে ডেটাবেস থেকে খাবার লেখো।';

  @override
  String get qualityAllCovered => 'নয়টি প্রয়োজনীয় অ্যামিনো অ্যাসিডই পূরণ হয়েছে।';

  @override
  String qualityLimiting(String amino) {
    return '$amino কম। এতে ভরপুর খাবারের সাথে মিলিয়ে খাও।';
  }

  @override
  String qualityCoverage(int pct) {
    return 'তোমার প্রোটিনের $pct%-এর ভিত্তিতে: তোমার নিজের খাবারে অ্যামিনো অ্যাসিডের ডেটা নেই।';
  }

  @override
  String get fatTypes => 'চর্বির ধরন';

  @override
  String get fatSaturated => 'স্যাচুরেটেড';

  @override
  String get fatMono => 'মনো';

  @override
  String get fatPoly => 'পলি';

  @override
  String satLimitLine(String grams, int limit) {
    return 'স্যাচুরেটেড $grams গ্রা, সর্বোচ্চ $limit গ্রা (ক্যালরির 10%)';
  }

  @override
  String get sugarSodium => 'চিনি আর সোডিয়াম';

  @override
  String get shakeCard => 'প্রোটিন শেক';

  @override
  String get mealOther => 'খাবার';

  @override
  String get mealAdd => 'একটা খাবার যোগ করো';

  @override
  String get mealAddHint => 'যেমন প্রি-ওয়ার্কআউট';

  @override
  String get mealsOfDay => 'দিনের খাবার';

  @override
  String get mealsHint => 'যত খুশি বানাও। একটা সরালে তাতে যা লিখেছিলে তা উপরেরটায় চলে যায়।';

  @override
  String get trackersTitle => 'সাজিয়ে নাও';

  @override
  String get trackersHint => 'শুধু সেটাই দেখাও যা ট্র্যাক করতে চাও।';

  @override
  String get trackersDaily => 'দৈনিক সারাংশ';

  @override
  String get trackersDetail => 'বিস্তারিত';

  @override
  String get trackersCards => 'কার্ড';

  @override
  String get prepTitle => 'মিল প্রেপ';

  @override
  String get prepNewShort => 'নতুন ব্যাচ';

  @override
  String get prepNew => 'নতুন ব্যাচ';

  @override
  String get prepEdit => 'ব্যাচ বদলাও';

  @override
  String get prepHint => 'পুরো হাঁড়ি একবার লেখো, তারপর একটু একটু করে খাও।';

  @override
  String get prepEmpty => 'বড় করে রান্না করেছ? একবার লেখো, তারপর শুধু বলো বাকিটার কতটা খেলে।';

  @override
  String get prepNameHint => 'যেমন চিকেন আর ভাত';

  @override
  String get prepDefaultName => 'ব্যাচ';

  @override
  String get prepIngredients => 'উপকরণ';

  @override
  String get prepAddIngredient => 'উপকরণ যোগ করো';

  @override
  String get prepCookedWeight => 'রান্নার পরের ওজন';

  @override
  String prepCookedHint(String grams) {
    return 'সঠিক সংখ্যার জন্য রান্নার পর হাঁড়িটা মাপো। খালি রাখলে কাঁচা মোট ($grams গ্রা) ব্যবহার হবে।';
  }

  @override
  String get prepNeedWeight => 'রান্নার পরের ওজন যোগ করো: কিছু উপকরণের গ্রাম নেই।';

  @override
  String prepLeftOf(String left, String total) {
    return '$total-এর মধ্যে $left বাকি';
  }

  @override
  String get prepOfWhatsLeft => 'বাকির %';

  @override
  String get prepAll => 'সব';

  @override
  String prepLogAmount(String grams) {
    return '$grams লেখো';
  }

  @override
  String get prepWeighLeft => 'বাকিটা মাপো';

  @override
  String get prepFinished => 'এই ব্যাচ শেষ।';

  @override
  String get approxValues => 'আনুমানিক';

  @override
  String get editValues => 'মান বদলাও';

  @override
  String get editValuesHint => 'শুধু এই এন্ট্রি বদলায়। পরের জন্য খাবারটা ঠিক করতে আমার খাবার থেকে বদলাও।';

  @override
  String get editLibraryHint => 'তোমার নিজের খাবার হিসেবে সেভ, একই ছবিসহ';

  @override
  String per100Line(String energy, String unit) {
    return 'প্রতি 100 $unit-এ $energy';
  }

  @override
  String get rawLabel => 'কাঁচা';

  @override
  String get cookedLabel => 'রান্না করা';

  @override
  String get rawHint => 'রান্নার আগের ওজন';

  @override
  String cookedHint(String factor) {
    return 'রান্নার পরের ওজন (কাঁচা ওজনের ×$factor)';
  }

  @override
  String get servingsUnit => 'পরিবেশন';

  @override
  String logAmount(String energy) {
    return 'লেখো · $energy';
  }

  @override
  String get catFruit => 'ফল';

  @override
  String get catVeg => 'সবজি';

  @override
  String get catMeat => 'মাংস';

  @override
  String get catFish => 'মাছ';

  @override
  String get catEgg => 'ডিম';

  @override
  String get catDairy => 'দুগ্ধজাত';

  @override
  String get catGrain => 'শস্য';

  @override
  String get catBakery => 'বেকারি';

  @override
  String get catLegume => 'ডাল';

  @override
  String get catNut => 'বাদাম';

  @override
  String get catOil => 'তেল';

  @override
  String get catPantry => 'ভাঁড়ার';

  @override
  String get catDrink => 'পানীয়';

  @override
  String get catSauce => 'সস';

  @override
  String get catSpice => 'মশলা';

  @override
  String get searchFoodsPrompt => 'কী খেয়েছ?';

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
      'একটা খাবার খোঁজো বা নিজের খাবারের ছবি তোলো: যেগুলো সবচেয়ে বেশি লেখো সেগুলো এখানে দেখা যাবে।';

  @override
  String get repeatEntry => 'আবার লেখো';

  @override
  String get notifSuppChannel => 'সাপ্লিমেন্ট';

  @override
  String get notifSuppChannelWhy => 'সাপ্লিমেন্ট খাওয়ার দৈনিক রিমাইন্ডার';

  @override
  String get energySplit => 'ক্যালরি কোথা থেকে আসে';

  @override
  String get typicalServing => 'সাধারণ পরিবেশন';

  @override
  String cookedYieldLine(String factor) {
    return 'কাঁচা ওজনের $factor× হয়';
  }

  @override
  String get readyDishes => 'পদ';

  @override
  String weightLastLine(String weight) {
    return 'শেষ ওজন $weight';
  }

  @override
  String get proteinAnimalShort => 'প্রাণিজ';

  @override
  String get proteinPlantShort => 'উদ্ভিজ্জ';

  @override
  String kcalFromMacros(String value) {
    return 'এই ম্যাক্রো মিলিয়ে প্রায় $value';
  }

  @override
  String get useValue => 'ব্যবহার করো';

  @override
  String get suppRowHint => 'চিহ্নিত করতে ট্যাপ · বিস্তারিত দেখতে চেপে ধরো';

  @override
  String get suppPhoto => 'ছবি';

  @override
  String get suppDose => 'ডোজ';

  @override
  String get suppDoseHint => '5 গ্রা, 2টি ক্যাপসুল…';

  @override
  String get suppRemind => 'মনে করিয়ে দাও';

  @override
  String mealPlanDefault(int n) {
    return 'প্ল্যান $n';
  }

  @override
  String get mealPlansTitle => 'খাবারের প্ল্যান';

  @override
  String get mealPlanNew => 'নতুন প্ল্যান';

  @override
  String fromPlan(String name) {
    return '$name থেকে';
  }

  @override
  String get logPlan => 'লেখো';

  @override
  String get planFromDay => 'এই দিনটা কপি করো';

  @override
  String get planNewHint => 'রুটিনের মতো দিনগুলো প্ল্যান করো, তারপর এক ট্যাপে পুরো খাবার লেখো।';

  @override
  String get planLogDay => 'খালি খাবারগুলো লেখো';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি খাবার লেখা হয়েছে',
      one: '1টি খাবার লেখা হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get planNoPlan => 'প্ল্যান নেই';

  @override
  String get planWeekHint => 'একটা দিনে প্ল্যান দিতে সেই দিনে ট্যাপ করো।';

  @override
  String get planDuplicate => 'কপি বানাও';

  @override
  String planDeleteTitle(String name) {
    return '$name মুছবে?';
  }

  @override
  String get planDeleteBody => 'তোমার লেখা দিনগুলো যেমন আছে তেমনই থাকবে।';

  @override
  String get sectionBeta => 'বেটা';

  @override
  String get nutritionBeta => 'পুষ্টি';

  @override
  String get nutritionBetaHint => 'খাবার, পানি আর সাপ্লিমেন্ট';

  @override
  String get nutritionAboutTitle => 'পুষ্টি সম্পর্কে';

  @override
  String get nutritionAboutSub => 'এটা কী, আর এটা কখনো কী হবে না।';

  @override
  String get nutritionAboutWhatTitle => 'তোমার ট্রেনিংয়ের অংশ';

  @override
  String get nutritionAboutWhat =>
      'ওয়ার্কআউটের ঠিক পাশে খাবার, পানি, প্রোটিন আর সাপ্লিমেন্ট লেখার সহজ উপায়। StrideLift আগে জিম অ্যাপ: পুষ্টি এখানে আছে যাতে সব এক জায়গায় রাখতে পারো, কোনো আলাদা ডায়েট অ্যাপের জায়গা নিতে নয়।';

  @override
  String get nutritionAboutScanTitle => 'স্ক্যানিং কখনো নয়';

  @override
  String get nutritionAboutScan =>
      'বারকোড স্ক্যান করলেই সব তথ্য ভরে গেলে সুবিধা হতো। কিন্তু তার জন্য ইন্টারনেট আর বিশাল এক অনলাইন খাবারের ডেটাবেস লাগে, আর তুমি কী খাও তা অন্য কারও সার্ভারে গিয়ে পৌঁছায়। সেই ডেটা দেখায় তুমি কখন খাও, কী খাও আর শরীরের কীভাবে যত্ন নাও, আর এটা বিজ্ঞাপনে ব্যবহার হতে পারে বা বড় কোম্পানির হাতে যেতে পারে। তাই কোনো স্ক্যানার নেই, আর কখনো থাকবেও না।';

  @override
  String get nutritionAboutLocalTitle => 'সব তোমার ফোনে';

  @override
  String get nutritionAboutLocal =>
      'Hundreds of foods come inside the app, many with photos. You can add your own and change their values. What you log stays on your phone and in your own backups.';

  @override
  String get nutritionAboutBetaTitle => 'এখনও বেটায়';

  @override
  String get nutritionAboutIdeasTitle => 'Ideas and suggestions';

  @override
  String get nutritionAboutBeta =>
      'কিছু কম মনে হলে GitHub-এ জানাও। শুধু স্ক্যানিং বা আরও বড় খাবারের ডেটাবেস নয়: তোমার গোপনীয়তার পাশাপাশি এতে অ্যাপটা অনেক ভারী হয়ে যাবে। পুষ্টি লাগবে না? সেটিংসে বন্ধ করো, তোমার ডেটা থেকে যাবে।';

  @override
  String get nutritionAboutSuggest => 'আইডিয়া দাও';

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
  String get nutritionAboutOk => 'বুঝেছি';

  @override
  String get planShare => 'শেয়ার করো';

  @override
  String get planImport => 'প্ল্যান ইমপোর্ট করো';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি প্ল্যান ইমপোর্ট হয়েছে',
      one: '1টি প্ল্যান ইমপোর্ট হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get planImportNone => 'ওই ফাইলে কোনো খাবারের প্ল্যান নেই।';

  @override
  String get planMoveUp => 'উপরে সরাও';

  @override
  String get planMoveDown => 'নিচে সরাও';

  @override
  String get cutoutEdit => 'কাটআউট ঠিক করো';

  @override
  String get cutoutEditHint =>
      'মুছতে বা ফেরাতে টানো। একটা অংশ পুরো সরাতে বা ফেরাতে তাতে ট্যাপ করো। জুম করতে পিঞ্চ করো।';

  @override
  String get cutoutErase => 'মুছে ফেলো';

  @override
  String get cutoutRestore => 'ফেরাও';

  @override
  String get cutoutReset => 'স্বয়ংক্রিয়তে ফেরো';

  @override
  String get cutoutByHand => 'হাতে কাটো';

  @override
  String notifSuppTitleFor(String names) {
    return 'খাওয়ার সময়: $names';
  }

  @override
  String get notifSuppTap => 'খাওয়ার পর StrideLift-এ টিক দাও।';

  @override
  String get suppNoneToday => 'আজ কিছু খাওয়ার নেই।';

  @override
  String get suppOtherDays => 'অন্য দিন';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'প্রতি $n দিনে', one: 'প্রতিদিন');
    return '$_temp0';
  }

  @override
  String get suppDaily => 'প্রতিদিন';

  @override
  String suppFromDate(String date) {
    return '$date থেকে';
  }

  @override
  String suppUntilDate(String date) {
    return '$date পর্যন্ত';
  }

  @override
  String get suppSomeDays => 'কিছু দিন';

  @override
  String get suppEveryShort => 'প্রতি X দিনে';

  @override
  String get suppWhen => 'কখন';

  @override
  String get suppEveryLead => 'প্রতি';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'দিনে');
    return '$_temp0';
  }

  @override
  String get suppStarts => 'শুরু';

  @override
  String get suppEnds => 'শেষ';

  @override
  String get suppTomorrow => 'আগামীকাল';

  @override
  String get suppPickDate => 'তারিখ বেছে নাও';

  @override
  String get suppNever => 'কখনো না';

  @override
  String get suppOneWeek => '1 সপ্তাহ পরে';

  @override
  String get suppOneMonth => '1 মাস পরে';

  @override
  String get planPickHint => 'এই দিনের প্ল্যান বেছে নাও, বা নতুন বানাও।';

  @override
  String planSetForDay(String day) {
    return '$day-এর জন্য প্ল্যান ঠিক হয়েছে';
  }

  @override
  String get planSaved => 'প্ল্যান সেভ হয়েছে';

  @override
  String get planDiscardTitle => 'পরিবর্তন বাদ দেবে?';

  @override
  String get planDiscardBody => 'যা বদলেছ তা সেভ হবে না।';

  @override
  String get planDiscard => 'বাদ দাও';

  @override
  String get planEdit => 'প্ল্যান বদলাও';

  @override
  String get planNameHint => 'প্ল্যানের নাম';

  @override
  String get planDaysQuestion => 'কোন কোন দিন?';

  @override
  String get planDaysHint => 'সেই দিনগুলোতে এটা পুষ্টিতে দেখা যাবে যাতে এক ট্যাপে লিখতে পারো।';

  @override
  String get planDaysNone => 'অন্তত একটা দিন বেছে নাও, নইলে কোথাও দেখা যাবে না।';

  @override
  String get planNothingToLog => 'ওই খাবারগুলো আগেই লেখা আছে';

  @override
  String get planSave => 'প্ল্যান সেভ করো';

  @override
  String get planToday => 'আজকের প্ল্যান';

  @override
  String get planLogRest => 'বাকিটা লেখো';

  @override
  String get dishNew => 'আমার পদ বানাও';

  @override
  String get dishNewHint => 'উপকরণ আর পরিমাণ বেছে নাও, সেভ করো আর এক ট্যাপে লেখো।';

  @override
  String get dishEdit => 'পদ বদলাও';

  @override
  String get dishNameHint => 'যেমন মায়ের ডাল';

  @override
  String get dishIngredients => 'উপকরণ';

  @override
  String get dishEmptyHint => 'এতে যা যায় তা সাধারণত যতটা খাও সেই পরিমাণে যোগ করো।';

  @override
  String get dishSave => 'পদ সেভ করো';

  @override
  String get dishNeedsName => 'একটা নাম দাও';

  @override
  String get dishNeedsItems => 'অন্তত একটা উপকরণ যোগ করো';

  @override
  String get suppHistory => 'শেষ 14 দিন';

  @override
  String suppTakenOf(int n, int total) {
    return '$total-এর মধ্যে $n খাওয়া';
  }

  @override
  String get suppNoReminder => 'রিমাইন্ডার নেই';

  @override
  String get suppMarkTaken => 'খাওয়া হয়েছে বলে চিহ্নিত করো';

  @override
  String get suppUnmark => 'চিহ্ন সরাও';

  @override
  String get suppEdit => 'বদলাও';

  @override
  String get mealMoveTo => 'এখানে সরাও';

  @override
  String get mealClear => 'খাবার খালি করো';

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
  String get mealCleared => 'খাবার খালি হয়েছে';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি খাবার সরানো হয়েছে',
      one: '1টি খাবার সরানো হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => 'পুরো দিনটা আবার করো';

  @override
  String createFoodNamed(String name) {
    return '“$name” বানাও';
  }

  @override
  String get entryDay => 'দিন';

  @override
  String get movedToDay => 'সরানো হয়েছে';

  @override
  String get favFoodsHint => 'কোনো খাবারে ☆ ট্যাপ করো';

  @override
  String get favFoodsEmpty => 'যেকোনো খাবারের তারায় ট্যাপ করো যাতে এখানে এক ট্যাপ দূরে থাকে।';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি খাবার',
      one: '1টি খাবার',
    );
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty => 'একটা খাবার তার ••• মেনু থেকে সেভ করো, বা নিজের পদ বানাও।';

  @override
  String get sugarLimitLabel => 'চিনির সীমা';

  @override
  String get sodiumLimitLabel => 'সোডিয়ামের সীমা';

  @override
  String get waterOptions => 'পানির বিকল্প';

  @override
  String get waterNone => 'এখনও পানি লেখা নেই।';

  @override
  String get waterDailyGoal => 'দৈনিক পানি';

  @override
  String get trackersScreen => 'স্ক্রিন';

  @override
  String get vesselMotion => 'নড়তে থাকা পানি আর শেক';

  @override
  String get vesselMotionHint => 'স্ক্রিন ধীর মনে হলে বন্ধ করো: গ্লাস তবুও ভরে, শুধু নড়া বন্ধ হয়।';

  @override
  String get planFixedWeek => 'নির্দিষ্ট সপ্তাহ';

  @override
  String get planRotation => 'রোটেশন';

  @override
  String get rotationTitle => 'রোটেশন';

  @override
  String get rotationHint => 'পরেরটা হলো তোমার শেষ ওয়ার্কআউটের পরে যেটা আসে, দিন যা-ই হোক।';

  @override
  String get rotationEmpty => 'যে ক্রমে করবে সেই ক্রমে রুটিন যোগ করো: A, B, C…';

  @override
  String rotationProgress(int done, int total) {
    return 'এই রাউন্ডে $total-এর মধ্যে $done শেষ';
  }

  @override
  String get rotationNext => 'পরের';

  @override
  String get rotationAdd => 'রুটিন যোগ করো';

  @override
  String get rotationPickHint => 'যে ক্রমে ট্যাপ করবে সেই ক্রমে যাবে।';

  @override
  String get rotationSkip => 'পরেরটায় যাও';

  @override
  String get rotationRestart => 'নতুন রাউন্ড শুরু করো';

  @override
  String get rotationMakeNext => 'এটাকে পরেরটা করো';

  @override
  String get rotationRemove => 'রোটেশন থেকে সরাও';

  @override
  String rotationPlace(int n, int total) {
    return 'রোটেশনে $total-এর মধ্যে $n';
  }

  @override
  String get moveToDay => 'অন্য দিনে সরাও';

  @override
  String get moveToDayHint => 'শুধু এবারের জন্য; তোমার সাপ্তাহিক প্ল্যান একই থাকবে।';

  @override
  String get movedToast => 'ওয়ার্কআউট সরানো হয়েছে';

  @override
  String get backToPlan => 'সাপ্তাহিক প্ল্যানে ফেরো';

  @override
  String get tomorrow => 'আগামীকাল';

  @override
  String get untrainedTab => 'ট্রেন না করা';

  @override
  String get untrainedRecent => 'সাম্প্রতিক';

  @override
  String get untrainedLong => 'অনেক আগে';

  @override
  String untrainedWaiting(String list) {
    return 'সবচেয়ে বেশি অপেক্ষায়: $list';
  }

  @override
  String get untrainedAllRecent => 'এই সপ্তাহে প্রতিটা পেশিতে কাজ হয়েছে। দারুণ।';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n দিন আগে',
      one: 'গতকাল ট্রেন করা',
      zero: 'আজ ট্রেন করা',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => 'এখনও ট্রেন করা হয়নি';

  @override
  String get layoutSetting => 'ওয়ার্কআউটের বিন্যাস';

  @override
  String get layoutCards => 'কার্ড';

  @override
  String get layoutList => 'তালিকা';

  @override
  String get layoutHint =>
      'কার্ড একবারে একটা ব্যায়াম দেখায়। তালিকা পুরো ওয়ার্কআউট এক স্ক্রিনে, সেট ধরে ধরে দেখায়।';

  @override
  String get layoutRowHint => 'একবারে একটা ব্যায়াম, বা পুরো ওয়ার্কআউট তালিকায়';

  @override
  String get previousCol => 'আগের';

  @override
  String get usePrevious => 'গতবারের সংখ্যা ব্যবহার করো';

  @override
  String get skipShort => 'বাদ দাও';

  @override
  String get moveUp => 'উপরে সরাও';

  @override
  String get moveDown => 'নিচে সরাও';

  @override
  String get widgetNutritionOff => 'এই উইজেট ব্যবহার করতে সেটিংস › বেটা-তে পুষ্টি চালু করো।';

  @override
  String get widgetNutritionOffHome => 'Turn on Nutrition in Settings › Home to use this widget.';

  @override
  String get widgetPickShake => 'তোমার শেক বেছে নাও';

  @override
  String get heatRangeSetting => 'অ্যাক্টিভিটি ক্যালেন্ডার';

  @override
  String get heatRangeWeeks => '12 সপ্তাহ';

  @override
  String get heatRangeYear => '12 মাস';

  @override
  String get heatRangeHint =>
      '12 মাস পুরো বছর দেখায়। পেছনে যেতে পাশে সোয়াইপ করো, একদম প্রথম ওয়ার্কআউট পর্যন্ত।';

  @override
  String get pdfPlan => 'প্ল্যান PDF হিসেবে';

  @override
  String get pdfPlanHint =>
      'তোমার সপ্তাহ আর প্রতিটা রুটিন নিয়ে একটা পরিষ্কার পাতা, প্রিন্ট বা পাঠানোর জন্য তৈরি।';

  @override
  String get pdfExport => 'PDF হিসেবে এক্সপোর্ট করো';

  @override
  String get pdfFooter => 'Free and open source';

  @override
  String get shakeTag => 'এটা একটা শেক';

  @override
  String get shakeTagHint => 'এটা তোমার শেক-এ দেখা যায়';

  @override
  String get shakeNone => 'তোমার শেকগুলো চিহ্নিত করো, এখানে শুধু সেগুলোই দেখা যাবে।';

  @override
  String get shakeMarkLabel => 'শেক হিসেবে চিহ্নিত করো';

  @override
  String get shakeNew => 'নতুন শেক';

  @override
  String get shakeUntag => 'শেক নয়';

  @override
  String get pdfKicker => 'ট্রেনিং প্ল্যান';

  @override
  String get pdfStatDays => 'দিন / সপ্তাহ';

  @override
  String get pdfStatMinutes => 'মিনিট / ওয়ার্কআউট';

  @override
  String pdfMinutes(int n) {
    return '≈ $n মিনিট';
  }

  @override
  String get workoutNotesTitle => 'ব্যায়ামের নোট';

  @override
  String get workoutNoteEvery => 'প্রতিবার';

  @override
  String get workoutNoteNext => 'পরেরবার';

  @override
  String get workoutNoteEveryHint => 'প্রতিবার এই ব্যায়াম করলে দেখা যায়। সিট বা পুলির সেটিংয়ের জন্য ভালো।';

  @override
  String get workoutNoteNextHint => 'শুধু পরেরবার দেখা যায়, তারপর চলে যায়।';

  @override
  String workoutNoteFromLast(String date) {
    return 'গতবার থেকে · $date';
  }

  @override
  String get workoutNoteHint => 'সিট গর্ত 2-এ, পুলি 19-এ…';

  @override
  String get notePinWorkout => 'ওয়ার্কআউটের সময় দেখাও';

  @override
  String get assistedSetting => 'সহায়ক মেশিন';

  @override
  String get assistedSettingHint =>
      'ওজন তোমাকে সাহায্য করে, তাই কম মানে ভালো: তোমার রেকর্ড আর পরামর্শ নিচে নামে।';

  @override
  String get assistedRecordHint => 'সবচেয়ে কম সাহায্য';

  @override
  String get trainAgainLabel => 'এখনও ট্রেনিং হয়নি? আবার মনে করিয়ে দাও';

  @override
  String get trainAgainOff => 'না';

  @override
  String trainAgainAfter(int n) {
    return '+$n ঘ';
  }

  @override
  String get trainAgainHint => 'শুধু একবার, আর শুধু যদি সেদিন কোনো ওয়ার্কআউট লেখা না থাকে।';

  @override
  String get notifTrainAgainBody => 'আজ ট্রেনিংয়ের এখনও সময় আছে।';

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
    return 'হালকা: টানা $nটি ওয়ার্কআউটে সব রেপ হয়নি';
  }

  @override
  String get historyTitle => 'ইতিহাস';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি ওয়ার্কআউট',
      one: '1টি ওয়ার্কআউট',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'এই মাসে কোনো ওয়ার্কআউট নেই';

  @override
  String get historyEmptyHint => 'অন্য মাস দেখতে পাশে সোয়াইপ করো বা তীর ব্যবহার করো।';

  @override
  String historyMore(int n) {
    return '+$n আরও';
  }

  @override
  String get stopwatch => 'স্টপওয়াচ';

  @override
  String get proteinSource => 'প্রোটিনের উৎস';

  @override
  String get proteinMixedShort => 'মিশ্র';

  @override
  String get kcalActive => 'সক্রিয়';

  @override
  String get kcalEstimated => 'আনুমানিক';

  @override
  String get kcalYours => 'তোমার মান';

  @override
  String kcalTotalRest(String value) {
    return 'মোট $value, বিশ্রামে পোড়া ক্যালরিসহ';
  }

  @override
  String get inclineLabel => 'ঢাল';

  @override
  String get kcalUseOwn => 'আমার মান ব্যবহার করো';

  @override
  String get kcalBackToEstimate => 'অনুমানে ফেরো';

  @override
  String get kcalNeedsData => 'ক্যালরি অনুমান করতে দূরত্ব আর সময় যোগ করো';

  @override
  String get kcalHowEstimated => 'দূরত্ব, সময়, ঢাল আর তোমার ওজন থেকে অনুমান (ACSM সূত্র)।';

  @override
  String get kcalOwnTitle => 'সক্রিয় ক্যালরি';

  @override
  String get planMine => 'আমার প্ল্যান';

  @override
  String get planNew => 'নতুন প্ল্যান';

  @override
  String get planSaveWeek => 'এই সপ্তাহ সেভ করো';

  @override
  String get planSaveWeekHint => 'বর্তমান সপ্তাহটা এমন প্ল্যান হিসেবে রাখো যাতে ফিরে আসতে পারো';

  @override
  String get planEmptyWeek => 'খালি সপ্তাহ শুরু করো';

  @override
  String get planEmptyWeekHint => 'তোমার বর্তমান সপ্তাহ প্ল্যান হিসেবে সেভ থাকবে';

  @override
  String get planName => 'প্ল্যানের নাম';

  @override
  String get planRename => 'নাম বদলাও';

  @override
  String get planDelete => 'প্ল্যান মুছে ফেলো';

  @override
  String get plansHint => 'সপ্তাহের পরিবর্তন বেছে নেওয়া প্ল্যানে সেভ হয়';

  @override
  String get progression => 'প্রোগ্রেশন';

  @override
  String get progManual => 'হাতে';

  @override
  String get progManualHint => 'কোনো পরামর্শ নেই: প্রতিটা ওজন তুমি বেছে নাও।';

  @override
  String get progLinear => 'লিনিয়ার';

  @override
  String get progLinearHint => 'সব রেপ হলে ওজন বাড়ে।';

  @override
  String get progDouble => 'ডাবল প্রোগ্রেশন';

  @override
  String get progDoubleHint => 'পরিসরের উপর পর্যন্ত রেপ বাড়াও, তারপর ওজন।';

  @override
  String get progVolume => 'রেপ, সেট আর ওজন';

  @override
  String get progVolumeHint => 'উপর পর্যন্ত রেপ, তারপর আরও একটা সেট, তারপর বেশি ওজন।';

  @override
  String get progAmrap => 'শেষ সেট পুরো জোরে';

  @override
  String get progAmrapHint => 'শেষ সেট: যত রেপ পারো। লক্ষ্যের দ্বিগুণ হলে দুবার লাফ দেয়।';

  @override
  String get progStep => 'ওজনের লাফ';

  @override
  String get progRange => 'রেপের পরিসর';

  @override
  String get progSets => 'সেট';

  @override
  String get progDeload => 'এর পরে হালকা';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$nটি ব্যর্থতা', one: '1টি ব্যর্থতা');
    return '$_temp0';
  }

  @override
  String get progDeloadPct => 'এতটা হালকা করো';

  @override
  String get progApply => 'পরের ওয়ার্কআউট ভরো';

  @override
  String get progApplyHint => 'বন্ধ থাকলে শুধু পরামর্শ হিসেবে দেখা যায়।';

  @override
  String get nextMoreReps => 'একই ওজন, আরও একটা রেপ';

  @override
  String get nextAddSet => 'আরও একটা সেট';

  @override
  String get nextAmrap => 'শেষ সেট: যত পারো';

  @override
  String leftAfterKcal(String kcal) {
    return 'তোমার $kcal বাকি থাকবে';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return 'তোমার $kcal আর $grams গ্রা প্রোটিন বাকি থাকবে';
  }

  @override
  String leftAfterOver(String kcal) {
    return 'লক্ষ্যের চেয়ে $kcal বেশি';
  }

  @override
  String perDayUnit(String unit) {
    return 'দিনে $unit';
  }

  @override
  String get byZone => 'অংশ অনুযায়ী';

  @override
  String get importAlreadyHave => 'এই রুটিনগুলো আগেই তোমার আছে। কপি হিসেবে আবার যোগ করতে পারো।';

  @override
  String get importAsCopy => 'কপি হিসেবে যোগ করো';

  @override
  String get routineExerciseNote => 'রুটিন নোট';

  @override
  String get importRoutineNotes => 'রুটিনের বাদ পড়া নোট যোগ করো';

  @override
  String get routineNotesAdded => 'রুটিন নোট যোগ হয়েছে';

  @override
  String get importOwned => 'আগেই তোমার';

  @override
  String get setDuplicated => 'সেটের কপি হয়েছে';

  @override
  String get setTypeCluster => 'ক্লাস্টার';

  @override
  String get setTypeClusterInfo => 'একটা সেট ছোট ছোট খণ্ডে ভাগ, মাঝে 15–30 সেকেন্ড। মোট রেপ লেখো।';

  @override
  String timesBodyweight(String value) {
    return 'তোমার ওজনের $value×';
  }

  @override
  String get archiveRoutine => 'রুটিন আর্কাইভ করো';

  @override
  String get routineArchived => 'রুটিন আর্কাইভ হয়েছে';

  @override
  String get archivedRoutines => 'আর্কাইভ';

  @override
  String get autoBackup => 'অটো ব্যাকআপ';

  @override
  String get autoBackupHint =>
      'তোমার সব ডেটা নিয়ে একটা ZIP তোমার বেছে নেওয়া ফোল্ডারে সেভ করে। ফোনের বাইরে কপি রাখতে Nextcloud, Syncthing বা যেকোনো সিঙ্ক অ্যাপ সেই ফোল্ডারে লাগাও।';

  @override
  String get autoBackupFolder => 'ফোল্ডার বেছে নাও';

  @override
  String get autoBackupNoFolder => 'এখনও ফোল্ডার নেই';

  @override
  String get autoBackupOff => 'বন্ধ';

  @override
  String get autoBackupWorkout => 'প্রতিটা ওয়ার্কআউটের পরে';

  @override
  String get autoBackupDaily => 'দিনে একবার';

  @override
  String get autoBackupWeekly => 'সপ্তাহে একবার';

  @override
  String get autoBackupOnLeave => 'অ্যাপ থেকে বেরোলে';

  @override
  String get autoBackupKeep => 'কয়টা কপি রাখবে';

  @override
  String get autoBackupNow => 'এখনই ব্যাকআপ নাও';

  @override
  String autoBackupLast(String when) {
    return 'শেষ ব্যাকআপ $when';
  }

  @override
  String get autoBackupNever => 'এখনও কোনো ব্যাকআপ নেই';

  @override
  String get autoBackupLost => 'শেষ ব্যাকআপ সেভ করা যায়নি। ফোল্ডারটা আবার বেছে নাও।';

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
  String get autoBackupSaved => 'ব্যাকআপ সেভ হয়েছে';

  @override
  String get prepPortions => 'ভাগ';

  @override
  String get rotationAddRest => 'একটা বিশ্রামের দিন যোগ করো';

  @override
  String get rotationRestHint => 'পরের দিন নিজে থেকেই এগিয়ে যায়';

  @override
  String get rotationRestToday => 'আজ';

  @override
  String get rotationSkipRest => 'এই বিশ্রামের দিন বাদ দাও';

  @override
  String rotationRestUpNext(String name) {
    return 'এরপর: $name';
  }

  @override
  String get trainAnyway => 'তবুও ট্রেনিং করো';

  @override
  String get healthTitle => 'স্বাস্থ্য';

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
  String get healthSetting => 'স্বাস্থ্যের ডেটা';

  @override
  String get healthSettingHint => 'অগ্রগতিতে Health Connect-এর ডেটা';

  @override
  String get healthPickTitle => 'স্বাস্থ্যের ডেটা';

  @override
  String get healthPickHint =>
      'Pick what to bring from Health Connect. Android asks once for each one. It\'s only read. It stays on your phone and in your own backups.';

  @override
  String get healthGroupHeart => 'হৃদয়';

  @override
  String get healthGroupVitals => 'প্রাণচিহ্ন';

  @override
  String get healthGroupActivity => 'অ্যাক্টিভিটি';

  @override
  String get healthRestingHr => 'বিশ্রামের হৃৎস্পন্দন';

  @override
  String get healthHeartRate => 'গড় হৃৎস্পন্দন';

  @override
  String get healthHrv => 'হৃৎস্পন্দনের পরিবর্তনশীলতা';

  @override
  String get healthSpo2 => 'রক্তে অক্সিজেন';

  @override
  String get healthRespiration => 'শ্বাসের হার';

  @override
  String get healthBloodPressure => 'রক্তচাপ';

  @override
  String get healthTemperature => 'শরীরের তাপমাত্রা';

  @override
  String get healthSleep => 'ঘুম';

  @override
  String get healthDistance => 'দূরত্ব';

  @override
  String get healthFloors => 'ওঠা তলা';

  @override
  String get healthElevation => 'ওঠা উচ্চতা';

  @override
  String get healthActiveKcal => 'সক্রিয় ক্যালরি';

  @override
  String get healthNoData => 'এখনও ডেটা নেই';

  @override
  String get healthReadFailed => 'পড়া গেল না';

  @override
  String get healthAllow => 'অনুমতি দিতে ট্যাপ করো';

  @override
  String get healthLast7 => 'শেষ 7 দিন';

  @override
  String get healthAvg30 => '30 দিনের গড়';

  @override
  String get healthLow => 'সর্বনিম্ন';

  @override
  String get healthHigh => 'সর্বোচ্চ';

  @override
  String get healthFrom => 'Health Connect থেকে · শেষ 30 দিন';

  @override
  String get healthBpm => 'bpm';

  @override
  String get healthBreaths => 'শ্বাস/মিনিট';

  @override
  String get weekTab => 'সপ্তাহ';

  @override
  String get muscleSetsList => 'প্রতি পেশির সেট';

  @override
  String get fatTrans => 'ট্রান্স';

  @override
  String get fatTypesHint => 'ঐচ্ছিক। লেবেলে যা লেখা নেই তা খালি রাখো।';

  @override
  String get sessionPhotos => 'ওয়ার্কআউটের ছবি';

  @override
  String get sessionPhotosAdd => 'ছবি যোগ করো';

  @override
  String get sessionPhotosHint => 'এগুলো তোমার ছবিতেও রাখা হয়।';

  @override
  String get ladderTitle => 'প্রোগ্রেশন';

  @override
  String get ladderHint =>
      'ধাপগুলো সবচেয়ে সহজ থেকে সবচেয়ে কঠিন ক্রমে সাজাও। টানা দুই সেশনে 8-এর 3 সেট করলে (ধীরগুলোতে 5), StrideLift পরের ধাপ প্রস্তাব করবে।';

  @override
  String get ladderBuiltIn =>
      'অ্যাপের প্রোগ্রেশন থেকে শুরু হয়। ধাপ যোগ করো, সরাও বা ক্রম বদলাও, তাহলে এটা এই রুটিনের নিজের হয়ে যাবে।';

  @override
  String get ladderNone => 'এখনও নেই। বানাতে ট্যাপ করো।';

  @override
  String ladderStep(int n, int total) {
    return 'ধাপ $n / $total';
  }

  @override
  String get ladderAdd => 'ধাপ যোগ করো';

  @override
  String get ladderInRoutine => 'রুটিনে';

  @override
  String get ladderClear => 'অ্যাপের প্রোগ্রেশন ব্যবহার করো';

  @override
  String get ladderPick => 'একটা ধাপ বেছে নাও';

  @override
  String get periodWeek => 'এই সপ্তাহে';

  @override
  String get periodMonth => 'এই মাসে';

  @override
  String get periodYear => 'এই বছরে';

  @override
  String get periodAll => 'সব মিলিয়ে';

  @override
  String get settingsSearch => 'সেটিংস খোঁজো';

  @override
  String get settingsNoResults => 'এই নামে কোনো সেটিং নেই';

  @override
  String get settingsGroupApp => 'তোমার অ্যাপ';

  @override
  String get settingsGroupHome => 'হোম আর বাড়তি';

  @override
  String get settingsGroupData => 'ডেটা আর সাহায্য';

  @override
  String get healthAllowAll => 'সব চালু করো';

  @override
  String get healthSeeAll => 'সব দেখো';

  @override
  String get healthPinTitle => 'কার্ডে';

  @override
  String get healthPinHint => 'অগ্রগতি কার্ডের জন্য 3টি পর্যন্ত বেছে নাও।';

  @override
  String get blurSetting => 'ব্লার ইফেক্ট';

  @override
  String get blurSettingHint => 'ফোন ধীর মনে হলে বন্ধ করো';

  @override
  String get lowEndTitle => 'তোমার ফোনে মেমরি কম';

  @override
  String get lowEndBody => 'ব্লার বন্ধ করলে এতে সবকিছু আরও মসৃণ চলে। সেটিংস → সাধারণ-এ আবার চালু করতে পারো।';

  @override
  String get lowEndOff => 'ব্লার বন্ধ করো';

  @override
  String get lowEndKeep => 'রেখে দাও';

  @override
  String get momentsThisMonth => 'এই মাস';

  @override
  String get momentsDays => 'ছবিওয়ালা দিন';

  @override
  String get awardsPick => 'তোমার প্রোফাইলের জন্য বেছে নাও';

  @override
  String get awardsPickHint => 'প্রোফাইলে যেগুলো চাও সেগুলোতে ট্যাপ করো';

  @override
  String get gymPassPicture => 'কোডের ছবি সেভ করো';

  @override
  String get gymPassPictureHint => 'যে কোড অ্যাপ পড়তে পারে না তার জন্য: তোমার ছবি পুরো উজ্জ্বলতায় দেখায়';

  @override
  String get gymPassPictureFormat => 'ছবি';

  @override
  String get gymPassUsePicture => 'ছবিটা সেভ করো';

  @override
  String get gymPassChangePicture => 'ছবিটা বদলাও';

  @override
  String get cropTitle => 'কোডটা কাটো';

  @override
  String get cropHint => 'কোণগুলো টানো যাতে ভেতরে শুধু কোড থাকে';

  @override
  String get rotatePhoto => 'ঘোরাও';

  @override
  String get cardioNoSets => 'কার্ডিও প্রতি পেশির সাপ্তাহিক সেটে যোগ হয় না';

  @override
  String get countsAsWater => 'পানি হিসেবে গোনা হয়';

  @override
  String get countsAsWaterHint => 'পানিতে বানানো শেকের জন্য: লিখলে তোমার পানিতেও যোগ হয়';

  @override
  String get waterPerServing => 'প্রতি পরিবেশনে পানি';

  @override
  String get estOneRm => 'আনু. 1RM';

  @override
  String get newInWorkout => 'এই ওয়ার্কআউটে নতুন';

  @override
  String newInWorkoutHint(String routine) {
    return 'এইমাত্র করা সেটসহ এটা $routine-এ যোগ করো। রুটিনের বাকিটা যেমন আছে তেমনই থাকবে।';
  }

  @override
  String get addedToRoutine => 'যোগ হয়েছে';

  @override
  String get addShort => 'যোগ করো';

  @override
  String get allTimeLifted => 'তোলা';

  @override
  String get pctBodyweight => '% শরীরের ওজন';

  @override
  String get ofBodyweight => 'তোমার শরীরের ওজনের';

  @override
  String get recoveryStateMid => 'রিকভার হচ্ছে';

  @override
  String get recoveryStateReady => 'তৈরি';

  @override
  String recoveringIn(String time) {
    return '$time-এ রিকভার';
  }

  @override
  String readyIn(String time) {
    return '$time-এ তৈরি';
  }

  @override
  String get recoveryReadyNow => 'আবার ট্রেন করার জন্য তৈরি';

  @override
  String get restAfterThisSet => 'এই সেটের পরে বিশ্রাম';

  @override
  String restUsual(String time) {
    return 'সাধারণত: $time';
  }

  @override
  String get restJustToday => 'শুধু এই সেটের জন্য, আজ';

  @override
  String get restUseUsual => 'সাধারণ বিশ্রামে ফেরো';

  @override
  String get restChange => 'বদলাও';

  @override
  String get noRestTimer => 'টাইমার নেই';

  @override
  String get sessionMuscles => 'এই ওয়ার্কআউটের পেশি';

  @override
  String get sessionMusclesHint =>
      'হালকা মানে এখনও বাকি, উজ্জ্বল মানে শেষ। প্রতি পেশির সেট, সহায়কগুলো অর্ধেক গোনা হয়।';

  @override
  String get miniBodySetting => 'রুটিনে ছোট শরীরের মানচিত্র';

  @override
  String get miniBodySettingHint => 'প্রতিটা রুটিন কোন পেশিতে কাজ করে';

  @override
  String get balanceTitle => 'শক্তির ভারসাম্য';

  @override
  String get balanceWhy => 'কীভাবে কাজ করে';

  @override
  String get balanceGood => 'তোমার প্রধান লিফটগুলো ভারসাম্যে আছে';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift পিছিয়ে: সমান হতে প্রায় $gap';
  }

  @override
  String get balanceHint =>
      'শেষ 4 মাসের তোমার আনুমানিক 1RM ক্লাসিক অনুপাতের সাথে তুলনা করে: স্কোয়াট 100%, ডেডলিফট 120%, বেঞ্চ 75%, রো 52%, ওভারহেড প্রেস 45%। যে লিফট বাকিগুলোর চেয়ে অনেক নিচে, সেটা সাধারণত দুর্বল জায়গা যেখানে আরও কাজ দরকার।';

  @override
  String get balanceEven => 'ভারসাম্যে';

  @override
  String get balanceBehindShort => 'পিছিয়ে';

  @override
  String get balanceAheadShort => 'এগিয়ে';

  @override
  String get holdProgress => 'সময় দিয়ে অগ্রগতি';

  @override
  String get holdProgressHint => 'প্রতিটা সেট ধরে রাখতে পারলে সেকেন্ড যোগ করে';

  @override
  String holdProgressOn(int s) {
    return 'প্রতিটা সেট ধরে রাখলে প্রতিবার +$s সে';
  }

  @override
  String get paceTitle => 'সাপ্তাহিক হার';

  @override
  String get paceOn => 'হার ঠিক আছে';

  @override
  String get paceTooFast => 'তোমার ঠিক করা পরিসরের চেয়ে দ্রুত';

  @override
  String get paceTooSlow => 'তোমার ঠিক করা পরিসরের চেয়ে ধীর';

  @override
  String get paceWrongWay => 'উল্টো দিকে যাচ্ছে';

  @override
  String get paceDrifting => 'ধরে রাখার সীমার চেয়ে বেশি বদলাচ্ছে';

  @override
  String get paceSetAim => 'তোমার লক্ষ্য ঠিক করতে ট্যাপ করো';

  @override
  String get paceBasis => 'শেষ 3 সপ্তাহের ওজনের প্রবণতা, তাই এক রাতের নোনতা খাবার একে বোকা বানাতে পারে না।';

  @override
  String get paceAimTitle => 'তোমার লক্ষ্য কী?';

  @override
  String get paceAimHint => 'কার্ড বলে দেয় তোমার সাপ্তাহিক হার এর সাথে মেলে কি না';

  @override
  String get paceLose => 'কমানো';

  @override
  String get paceHold => 'ধরে রাখা';

  @override
  String get paceGain => 'বাড়ানো';

  @override
  String get paceAuto => 'স্বয়ংক্রিয়';

  @override
  String get paceLoseRange => 'সপ্তাহে ওজনের 0.5 থেকে 1%';

  @override
  String get paceHoldRange => 'সপ্তাহে 0.25%-এর মধ্যে';

  @override
  String get paceGainRange => 'সপ্তাহে ওজনের 0.25 থেকে 0.5%';

  @override
  String get paceAutoHint => 'তোমার লক্ষ্য ওজন থেকে';

  @override
  String get weekShort => 'সপ্তাহ';

  @override
  String get weightStack => 'ওজনের স্ট্যাক';

  @override
  String get weightStackHint =>
      'এই মেশিনে সত্যিই যে ওজনগুলো আছে। + আর − বোতাম, প্রোগ্রেশন আর ডিলোড শুধু এগুলোতেই পড়ে।';

  @override
  String get weightStackOff => 'বন্ধ: সাধারণ ওজনের ধাপ';

  @override
  String get stackFrom => 'থেকে';

  @override
  String get stackTo => 'পর্যন্ত';

  @override
  String get stackEvery => 'প্রতি';

  @override
  String get stackFill => 'স্ট্যাক ভরো';

  @override
  String get stackTapToFix => 'কোনো অদ্ভুত ওজন ঠিক করতে বা সরাতে তাতে ট্যাপ করো।';

  @override
  String get stackAddWeight => 'ওজন যোগ করো';

  @override
  String get stackEditWeight => 'পিনের ওজন';

  @override
  String get stackClear => 'স্ট্যাক সরাও';

  @override
  String stackCount(int n) {
    return '$nটি ওজন';
  }

  @override
  String get healthLinksTitle => 'তোমার ওয়ার্কআউটের সাথে';

  @override
  String get healthLinkHeart => 'ঘড়ি থেকে হৃৎস্পন্দন';

  @override
  String get healthLinkHeartHint => 'প্রতিটা ওয়ার্কআউটের গড় আর সর্বোচ্চ হৃৎস্পন্দন, যে ঘড়িই রেকর্ড করুক';

  @override
  String get healthLinkWorkouts => 'Workouts from your watch';

  @override
  String get healthLinkWorkoutsHint =>
      'Runs, rides, swims and sports from the last 30 days. Never doubles one you logged here.';

  @override
  String get healthLinkWeight => 'অন্য অ্যাপ থেকে ওজন';

  @override
  String get healthLinkWeightHint => 'শেষ 30 দিনের তোমার স্কেলের ওজন। তোমার টাইপ করা কখনো বদলায় না।';

  @override
  String get healthLinkDenied => 'Health Connect অনুমতি দেয়নি';

  @override
  String get healthOpenSettings => 'খোলো';

  @override
  String hrMaxShort(int bpm) {
    return 'সর্বোচ্চ $bpm';
  }

  @override
  String get setNote => 'এই সেটের নোট';

  @override
  String get setNoteHint => 'গ্রিপ, ব্যথা, কাজে লাগা কোনো টিপ…';

  @override
  String setNoteLast(String note) {
    return 'গতবার: $note';
  }

  @override
  String get lastTimeNotes => 'গতবার';

  @override
  String setNoteLine(int n, String note) {
    return 'সেট $n · $note';
  }

  @override
  String get newMeasure => 'নতুন মাপ';

  @override
  String get newMeasureHint => 'যা অনুসরণ করতে চাও: কব্জি, বিশ্রামের নাড়ি, শরীরের পানি…';

  @override
  String get measureKindLength => 'দৈর্ঘ্য';

  @override
  String get measureKindLengthHint => 'সেমি বা ইঞ্চিতে, বাকিগুলোর মতো';

  @override
  String get measureKindOther => 'অন্যান্য';

  @override
  String get measureKindOtherHint => 'নিজের এককে';

  @override
  String get measureUnit => 'একক';

  @override
  String get measureUnitHint => 'মিমি, bpm, কেজি…';

  @override
  String get measureNameHint => 'কব্জি, বিশ্রামের নাড়ি…';

  @override
  String get measureRename => 'নাম বদলাও';

  @override
  String measureDeleteTitle(String name) {
    return '$name মুছবে?';
  }

  @override
  String get measureDeleteBody => 'এর জন্য লেখা প্রতিটা মানও চলে যাবে।';

  @override
  String get measureDelete => 'এই মাপ মুছে ফেলো';

  @override
  String get measureEvery => 'মাপার কথা মনে করিয়ে দাও';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n দিন পরে',
      one: 'আগামীকাল',
      zero: 'আজ',
    );
    return '$_temp0';
  }

  @override
  String get measureDueNow => 'মাপার সময়';

  @override
  String get notifMeasureChannel => 'শরীরের মাপ';

  @override
  String get notifMeasureChannelWhy => 'আবার মাপার সময় হলে মনে করিয়ে দেয়।';

  @override
  String get notifMeasureTitle => 'মাপার সময়';

  @override
  String notifMeasureBody(int n) {
    return 'গতবারের পর $n দিন। একই জায়গা, দিনের একই সময়।';
  }

  @override
  String get healthLinkWrite => 'তোমার ওয়ার্কআউট সেভ করো';

  @override
  String get healthLinkWriteHint =>
      'প্রতিটা শেষ করা ওয়ার্কআউট তার সময় আর ধরনসহ Health Connect-এ যায়, যাতে অন্য অ্যাপও গোনে। শেষ 30 দিনও পাঠায়।';

  @override
  String get healthWorkoutTitle => 'ওয়ার্কআউট';

  @override
  String get circuits => 'সময় ধরা সার্কিট';

  @override
  String get circuitsHint => 'ঘড়ি ধরে কাজ আর বিশ্রাম, রাউন্ডের পর রাউন্ড';

  @override
  String get newCircuit => 'নতুন সার্কিট';

  @override
  String get editCircuit => 'সার্কিট বদলাও';

  @override
  String get circuitDefaultName => 'সার্কিট';

  @override
  String get circuitNameHint => 'নাম, যেমন কোর ফিনিশার';

  @override
  String get circuitRounds => 'রাউন্ড';

  @override
  String get circuitRoundRest => 'রাউন্ডের মাঝে বিশ্রাম';

  @override
  String get circuitWork => 'কাজ';

  @override
  String get circuitRest => 'বিশ্রাম';

  @override
  String get circuitAdd => 'ব্যায়াম যোগ করো';

  @override
  String get circuitEmpty =>
      'যে ক্রমে করবে সেই ক্রমে ব্যায়াম যোগ করো। একটা দুবারও রাখতে পারো, যেমন প্রতি পাশের জন্য সাইড প্ল্যাঙ্ক।';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$stepsটি ব্যায়াম',
      one: '1টি ব্যায়াম',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds রাউন্ড',
      one: '1 রাউন্ড',
    );
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => 'শুরু';

  @override
  String get circuitGetReady => 'তৈরি হও';

  @override
  String circuitRoundOf(int n, int total) {
    return 'রাউন্ড $n / $total';
  }

  @override
  String circuitNext(String name) {
    return 'এরপর: $name';
  }

  @override
  String get circuitFinishLine => 'এটাই শেষ, তারপর শেষ';

  @override
  String get circuitDone => 'সার্কিট শেষ';

  @override
  String circuitDoneBody(String time) {
    return '$time · তোমার ইতিহাসে সেভ হয়েছে';
  }

  @override
  String get circuitStopTitle => 'সার্কিট থামাবে?';

  @override
  String get circuitStopBody => 'এখন পর্যন্ত যা করেছ তা তোমার ইতিহাসে সেভ হবে।';

  @override
  String get circuitStop => 'থামাও';

  @override
  String get circuitKeepGoing => 'চালিয়ে যাও';

  @override
  String circuitDeleteTitle(String name) {
    return '$name মুছবে?';
  }

  @override
  String get circuitDeleteBody => 'এটা দিয়ে করা ওয়ার্কআউটগুলো তোমার ইতিহাসে থেকে যাবে।';

  @override
  String get circuitPickExercise => 'একটা ব্যায়াম বেছে নাও';

  @override
  String get circuitNoSteps => 'অন্তত একটা ব্যায়াম যোগ করো';

  @override
  String get circuitPrevious => 'আগের';

  @override
  String get circuitUpNext => 'এরপর';

  @override
  String get foodGroupNew => 'নতুন বিভাগ';

  @override
  String get foodGroupHint => 'তৈরি খাবার, হিমায়িত…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি খাবার',
      one: '1টি খাবার',
      zero: 'এখনও কোনো খাবার নেই',
    );
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return '$name মুছবে?';
  }

  @override
  String get foodGroupDeleteBody => 'তোমার খাবারগুলো থাকবে, শুধু এই বিভাগ ছাড়া।';

  @override
  String onbHello(String name) {
    return 'হাই, $name';
  }

  @override
  String get onbPlaceHero => 'যে ব্যায়ামগুলো করতে পারো';

  @override
  String get settingsRests => 'বিশ্রাম';

  @override
  String get settingsDuring => 'ট্রেনিংয়ের সময়';

  @override
  String get settingsLook => 'দেখতে কেমন';

  @override
  String get importCardTitle => 'তোমার ওয়ার্কআউট এখানে আনো';

  @override
  String get importCardBody => 'Hevy, Strong, FitNotes আর আরও থেকে';

  @override
  String get checkInTitle => 'আজ কেমন ছিলে?';

  @override
  String get checkInSleep => 'ঘুম';

  @override
  String get checkInEnergy => 'শক্তি';

  @override
  String get checkInSkip => 'ঐচ্ছিক';

  @override
  String get checkInLevel1 => 'খুব খারাপ';

  @override
  String get checkInLevel2 => 'খারাপ';

  @override
  String get checkInLevel3 => 'চলনসই';

  @override
  String get checkInLevel4 => 'ভালো';

  @override
  String get checkInLevel5 => 'দারুণ';

  @override
  String get checkInSetting => 'ঘুম আর শক্তি';

  @override
  String get checkInSettingHint => 'ওয়ার্কআউট শেষ করলে জিজ্ঞেস করে';

  @override
  String get readinessTitle => 'ঘুম আর শক্তি';

  @override
  String get readinessWaiting => 'তোমার ওয়ার্কআউটগুলো রেট করতে থাকো';

  @override
  String get readinessWaitingHint => 'কয়েকটা ভালো আর খারাপ দিনের পর দেখবে এগুলো তোমার লিফট কীভাবে বদলায়।';

  @override
  String readinessSleepLess(int n) {
    return 'কম ঘুমের দিনে তুমি $n% কম তোলো';
  }

  @override
  String readinessSleepMore(int n) {
    return 'মজার ব্যাপার: কম ঘুমের দিনে তুমি $n% বেশি তোলো';
  }

  @override
  String get readinessSleepNone => 'ঘুমে তোমার লিফট প্রায় বদলায় না';

  @override
  String readinessEnergyLess(int n) {
    return 'কম শক্তির দিনে তুমি $n% কম তোলো';
  }

  @override
  String readinessEnergyMore(int n) {
    return 'কম শক্তির দিনেও তুমি $n% বেশি তোলো';
  }

  @override
  String get readinessEnergyNone => 'তোমার শক্তিতে লিফট প্রায় বদলায় না';

  @override
  String get readinessHint => 'প্রতিটা আনুমানিক 1RM আগের 90 দিনের তোমার সেরার সাথে তুলনা করে।';

  @override
  String get readinessLast30 => 'শেষ 30 দিনের গড়';

  @override
  String get kindSport => 'খেলা';

  @override
  String get clearWorkouts => 'শুধু ওয়ার্কআউট মুছে ফেলো';

  @override
  String get clearWorkoutsNone => 'মোছার মতো কোনো ওয়ার্কআউট নেই';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি ওয়ার্কআউট মুছবে?',
      one: '1টি ওয়ার্কআউট মুছবে?',
    );
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      'তোমার ইতিহাস, রেকর্ড আর মেডেল চলে যাবে। রুটিন, ব্যায়াম, ছবি, মাপ, পুষ্টি আর সেটিংস থাকবে। পরে ফেরত চাইতে পারো মনে হলে আগে একটা ব্যাকআপ এক্সপোর্ট করো।';

  @override
  String get clearWorkoutsConfirm => 'ওয়ার্কআউট মুছে ফেলো';

  @override
  String get clearWorkoutsDone => 'ওয়ার্কআউট মুছে ফেলা হয়েছে';

  @override
  String get reportTitle => 'রিপোর্ট';

  @override
  String get reportHint => 'তারিখ বেছে নাও আর PDF বা CSV হিসেবে শেয়ার করো';

  @override
  String get reportCustom => 'অন্যান্য';

  @override
  String get reportPickRange => 'তারিখ বেছে নাও';

  @override
  String get reportEmpty => 'এই তারিখগুলোর মধ্যে কিছু লেখা নেই।';

  @override
  String get reportKicker => 'ট্রেনিং রিপোর্ট';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n দিন', one: '1 দিন');
    return '$_temp0';
  }

  @override
  String get reportWorkouts => 'ওয়ার্কআউট';

  @override
  String get reportPerWeek => 'প্রতি সপ্তাহে';

  @override
  String get reportHours => 'ঘণ্টা';

  @override
  String get reportVsPrev => 'শতাংশের তুলনা ঠিক আগের সমান সংখ্যক দিনের সাথে।';

  @override
  String get reportRecords => 'নতুন রেকর্ড';

  @override
  String get reportLifts => 'ব্যায়াম';

  @override
  String get reportSessionsCol => 'দিন';

  @override
  String get reportBestCol => 'সেরা 1RM';

  @override
  String get reportChangeCol => 'পরিবর্তন';

  @override
  String get reportBestHint =>
      'সেরা 1RM তোমার সেট থেকে অনুমান করা। পরিবর্তন এই রিপোর্টে ব্যায়ামের প্রথম আর শেষ দিনের তুলনা করে।';

  @override
  String get reportMuscles => 'প্রতি পেশির সেট';

  @override
  String get reportBody => 'শরীর আর রিকভারি';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'পুষ্টি · $n দিনের গড়',
      one: 'পুষ্টি · 1 দিনের গড়',
    );
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি নতুন রেকর্ড',
      one: '1টি নতুন রেকর্ড',
    );
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$nটি ব্যায়াম', one: '1টি ব্যায়াম');
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return 'দিনে $kcal আর $protein গ্রা প্রোটিন · $days দিন লেখা';
  }

  @override
  String get reportSharePdf => 'PDF শেয়ার করো';

  @override
  String get reportShareCsv => 'CSV এক্সপোর্ট করো';

  @override
  String get reportChooseCsv => 'কোন CSV ফাইলগুলো শেয়ার করবে বেছে নাও।';

  @override
  String get reportWeighIns => 'ওজনের রেকর্ড';

  @override
  String get reportSessionDetails => 'সেশনের বিবরণ';

  @override
  String get reportShareCsvBoth => 'CSV এক্সপোর্ট করো (ওয়ার্কআউট আর পুষ্টি)';

  @override
  String fastMinutes(int n) {
    return '$n মিনিট';
  }

  @override
  String fastHours(int n) {
    return '$n ঘ';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h ঘ $m মিনিট';
  }

  @override
  String get fastTracker => 'ইন্টারমিটেন্ট ফাস্টিং';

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
    return 'ফাস্টিং $fast:$eat';
  }

  @override
  String get fastOptions => 'ফাস্টিংয়ের বিকল্প';

  @override
  String get fastWindowOpen => 'খাওয়ার সময় খোলা';

  @override
  String get fastLeft => 'বাকি';

  @override
  String get fastDoneLabel => 'লক্ষ্য পূরণ';

  @override
  String get fastIdle => 'শেষ খাবারের পরে শুরু করো';

  @override
  String fastLast(String time) {
    return 'শেষ ফাস্টিং: $time';
  }

  @override
  String fastStreak(int n) {
    return 'টানা $n';
  }

  @override
  String fastReached(String time) {
    return 'লক্ষ্যের চেয়ে $time বেশি';
  }

  @override
  String fastEndsAt(String time) {
    return '$time-এ শেষ';
  }

  @override
  String fastSince(String time) {
    return '$time থেকে';
  }

  @override
  String get fastStartedAt => 'কখন ফাস্টিং শুরু করেছ?';

  @override
  String get fastStart => 'ফাস্টিং শুরু করো';

  @override
  String fastFromMeal(String time) {
    return '$time থেকে';
  }

  @override
  String get fastEnd => 'ফাস্টিং শেষ করো';

  @override
  String get fastCancel => 'এই ফাস্টিং বাতিল করো';

  @override
  String get fastPlan => 'ফাস্টিং প্ল্যান';

  @override
  String get fastPlanHint => 'ফাস্টিংয়ের ঘণ্টা : খাওয়ার ঘণ্টা';

  @override
  String get fastThisWeek => 'শেষ 7 দিন';

  @override
  String get fastCount => 'ফাস্টিং';

  @override
  String get fastReachedCount => 'পূরণ';

  @override
  String get fastAverage => 'গড়';

  @override
  String get fastHistory => 'সাম্প্রতিক ফাস্টিং';

  @override
  String get notifFastLiveChannel => 'ফাস্টিং চলছে';

  @override
  String get notifFastLiveChannelWhy => 'ফাস্টিংয়ের সময় একটা শান্ত কাউন্টডাউন।';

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
  String get notifFastChannel => 'ফাস্টিং';

  @override
  String get notifFastChannelWhy => 'ফাস্টিং শেষ হলে জানায়।';

  @override
  String get notifFastLiveTitle => 'ফাস্টিং';

  @override
  String notifFastLiveBody(String time) {
    return 'খাওয়ার সময় খুলবে $time-এ';
  }

  @override
  String get notifFastDoneTitle => 'ফাস্টিং শেষ';

  @override
  String notifFastDoneBody(int n) {
    return '$n ঘণ্টা। খাওয়ার সময় খোলা।';
  }

  @override
  String get newExerciseHint => 'শুধু নাম দরকার। বাকিটা সাহায্য করে, তবে পরে যোগ করতে পারো।';

  @override
  String get supportThanksTitle => 'এখানে থাকার জন্য ধন্যবাদ 🤍';

  @override
  String get supportThanksBody =>
      'StrideLift বিনামূল্যে আর সবসময় তাই থাকবে, বিজ্ঞাপন ছাড়া আর কিছু লুকানো ছাড়া।\n\nএটা যদি তোমার ট্রেনিংয়ে কাজে লাগে, আমাকে একটা কফি খাওয়ালে আমার দিনটা ভালো হয়ে যাবে ☕\nআর না পারলে চিন্তা নেই: GitHub-এ একটা স্টারও অনেক ⭐';

  @override
  String get perfSetting => 'পারফরম্যান্স';

  @override
  String get perfSheetHint => 'StrideLift তোমার ফোনের কতটা ব্যবহার করবে। নিচে প্রতিটা অংশ বদলাতে পারো।';

  @override
  String get perfLite => 'সাশ্রয়ী';

  @override
  String get perfLiteHint => 'ব্লার নেই আর শান্ত নড়াচড়া। যে ফোনগুলো হিমশিম খায় তাদের জন্য।';

  @override
  String get perfBalanced => 'ভারসাম্য';

  @override
  String get perfBalancedHint => 'ব্যাটারি না ফুরিয়ে ব্লার আর অ্যানিমেশন।';

  @override
  String get perfMax => 'সর্বোচ্চ';

  @override
  String perfMaxHint(int hz) {
    return 'আরও সূক্ষ্ম ব্লার আর $hz Hz স্ক্রিন। হাই-এন্ড ফোনের জন্য।';
  }

  @override
  String get perfMaxHintNoHz => 'সব জায়গায় আরও সূক্ষ্ম ব্লার। হাই-এন্ড ফোনের জন্য।';

  @override
  String get perfCustom => 'কাস্টম';

  @override
  String get perfTweak => 'সূক্ষ্ম সমন্বয়';

  @override
  String get perfFine => 'সূক্ষ্ম ব্লার';

  @override
  String get perfFineHint => 'প্যানেলের পেছনে নরম কিনারা আর আরও স্পষ্ট ব্যাকগ্রাউন্ড';

  @override
  String perfHz(int hz) {
    return '$hz Hz স্ক্রিন';
  }

  @override
  String get perfHzHint => 'সবকিছু আরও মসৃণ স্ক্রল হয়, একটু বেশি ব্যাটারিতে';

  @override
  String get lowEndLiteBody =>
      'সাশ্রয়ী মোড (ব্লার নেই, শান্ত নড়াচড়া) এতে আরও মসৃণ চলবে। সেটিংস → সাধারণ → পারফরম্যান্স-এ বদলাতে পারো।';

  @override
  String get lowEndLiteOn => 'সাশ্রয়ী চালু করো';

  @override
  String get dayOffHint => 'তোমার স্ট্রিক আর রিমাইন্ডার এই দিনটা ছুঁয়েও দেখবে না';

  @override
  String get dayOffTrained => 'ট্রেনিং করেছি, শুধু লেখা হয়নি';

  @override
  String get dayOffSick => 'অসুস্থতা';

  @override
  String get dayOffTravel => 'ভ্রমণ';

  @override
  String get dayOffInjury => 'চোট';

  @override
  String get dayOffRest => 'বিশ্রাম';

  @override
  String get altsTitle => 'বিকল্প';

  @override
  String get altsHint => 'যদি মেশিনটা ব্যস্ত থাকে';

  @override
  String altsPickHint(int count) {
    return '$countটি পর্যন্ত বেছে নাও। মেশিন ব্যস্ত থাকলে এক ট্যাপে বদলাও।';
  }

  @override
  String get placeDumbbells => 'ডাম্বেল';

  @override
  String get dumbbellsHint => 'একটা ডাম্বেলের ওজন। এখানে প্রোগ্রেশন আর + ও − বোতাম শুধু এগুলোতেই পড়বে।';

  @override
  String get dumbbellOther => 'অন্য ওজন';

  @override
  String get tuneTitle => 'আজকের ভলিউম';

  @override
  String get tuneHint => 'বলো প্রতিটা পেশি কেমন লাগল, পরেরবারের সেট সেই অনুযায়ী ঠিক হয়ে যাবে।';

  @override
  String get tuneLess => 'খুব কম';

  @override
  String get tuneRight => 'ঠিক';

  @override
  String get tuneMore => 'খুব বেশি';

  @override
  String tuneNext(String sets, String name) {
    return 'পরেরবার: $name-এর $sets';
  }

  @override
  String get tuneSame => 'পরেরবারও একই থাকবে';

  @override
  String get tuneSetting => 'প্রতি পেশিতে সেট ঠিক করো';

  @override
  String get tuneSettingHint => 'রুটিনের পরে প্রতিটা পেশিকে রেট করো, সেট নিজে থেকে মানিয়ে নেবে';

  @override
  String insightLoad(int pct) {
    return 'তোমার সাধারণ সপ্তাহের চেয়ে $pct % বেশি সেট। রিকভারির দিকে খেয়াল রাখো।';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle: $days দিন ছোঁয়া হয়নি।';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return 'তুমি টানার চেয়ে বেশি ঠেলো: চার সপ্তাহে $a সেট বনাম $b।';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return 'তুমি ঠেলার চেয়ে বেশি টানো: চার সপ্তাহে $a সেট বনাম $b।';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name: গত মাসের চেয়ে $pct % বেশি শক্তিশালী।';
  }

  @override
  String recapPull(String month) {
    return 'তোমার $month দেখতে টানতে থাকো';
  }

  @override
  String get recapRelease => 'ছেড়ে দাও';

  @override
  String recapHi(String name) {
    return 'হাই, $name';
  }

  @override
  String recapReady(String month) {
    return '$month-এ তুমি কী করেছ দেখবে?';
  }

  @override
  String get recapGo => 'চলো';

  @override
  String recapEmpty(String month) {
    return '$month-এ এখনও কোনো ওয়ার্কআউট নেই। তোমার প্রথমটাই এটা খুলবে।';
  }

  @override
  String get recapClose => 'বন্ধ করো';

  @override
  String get recapShare => 'শেয়ার করো';

  @override
  String get recapWorkoutsKicker => 'এই মাসে তুমি ট্রেন করেছ';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'ওয়ার্কআউট', one: 'ওয়ার্কআউট');
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$nটি আলাদা দিনে', one: 'এক দিনে');
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => 'বারের নিচে সময়';

  @override
  String recapLongest(String time, String date) {
    return 'সবচেয়ে লম্বা সেশন: $time, $date-এ';
  }

  @override
  String get recapVolumeKicker => 'তুমি সরিয়েছ';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$countটা গাড়ি তোলার মতো',
      one: 'একটা গাড়ি তোলার মতো',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return 'সবচেয়ে বেশি: $name, $volume';
  }

  @override
  String get recapMuscleKicker => 'মাসের পেশি';

  @override
  String get recapRecordsKicker => 'নতুন রেকর্ড';

  @override
  String recapNoRecords(int n) {
    return 'এবার কোনো রেকর্ড নেই, তবে $nটি সেট জমা হয়েছে।';
  }

  @override
  String get recapHabitKicker => 'তোমার সময়';

  @override
  String recapHabitStart(String time) {
    return 'তুমি সাধারণত $time-এ শুরু করো';
  }

  @override
  String get recapShareKicker => 'তোমার মাস, শেয়ারের জন্য তৈরি';

  @override
  String get recapTickWorkouts => 'ওয়ার্কআউট';

  @override
  String get recapTickTime => 'সময়';

  @override
  String get recapTickVolume => 'ভার';

  @override
  String get recapTickRecords => 'রেকর্ড';

  @override
  String recapAvg(int n) {
    return 'প্রতি ওয়ার্কআউটে গড়ে $n মিনিট';
  }

  @override
  String get recapLiftKicker => 'মাসের ব্যায়াম';

  @override
  String get recapBest => 'সেরা';

  @override
  String get recapTimes => 'দিন';

  @override
  String get recapDaysLabel => 'দিন';

  @override
  String get recapAvgLabel => 'গড়';

  @override
  String recapCalendarLine(int workouts, int days) {
    return '$days দিনে $workoutsটি ওয়ার্কআউট';
  }

  @override
  String get recapFavLabel => 'তোমার দিন';

  @override
  String get recapWatermark => 'ফ্রি জিম লগ';

  @override
  String get recapTickSteps => 'পদক্ষেপ';

  @override
  String get recapTickFood => 'খাবার';

  @override
  String get recapCardioKicker => 'কার্ডিও';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি ওয়ার্কআউটে',
      one: 'একটা ওয়ার্কআউটে',
    );
    return '$_temp0 $minutes মিনিট';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি কার্ডিও ওয়ার্কআউট',
      one: 'একটা কার্ডিও ওয়ার্কআউট',
    );
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return 'তোমার প্রিয়: $name';
  }

  @override
  String get recapStepsKicker => 'তুমি হেঁটেছ';

  @override
  String get recapStepsWord => 'পদক্ষেপ';

  @override
  String recapStepsAvg(String value) {
    return 'দিনে গড়ে $value';
  }

  @override
  String recapStepsBest(String value, String date) {
    return 'সেরা দিন: $value, $date';
  }

  @override
  String get recapFoodKicker => 'তোমার প্লেটে';

  @override
  String get recapLiftRest => 'ঠিক পেছনে';

  @override
  String recapSameAs(String month) {
    return '$month-এর মতোই';
  }

  @override
  String recapMoreThan(String value, String month) {
    return '$month-এর চেয়ে $value বেশি';
  }

  @override
  String recapLessThan(String value, String month) {
    return '$month-এর চেয়ে $value কম';
  }

  @override
  String get recapTickMedals => 'মেডেল';

  @override
  String get recapTickSleep => 'ঘুম';

  @override
  String get recapMedalsKicker => 'তোমার জেতা মেডেল';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'আর $nটি', one: 'আর একটা');
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => 'তুমি ঘুমিয়েছ';

  @override
  String get recapSleepAvg => 'রাতে গড়ে';

  @override
  String recapSleepBest(String value, String date) {
    return 'সেরা রাত: $value, $date';
  }

  @override
  String get recapCardSummary => 'সারসংক্ষেপ';

  @override
  String get recapCardCalendar => 'ক্যালেন্ডার';

  @override
  String get recapCardLift => 'ব্যায়াম';

  @override
  String get recapPeakKicker => 'তোমার সবচেয়ে কঠিন সেশন';

  @override
  String get recapTickPeak => 'সেশন';

  @override
  String get recapFreshKicker => 'এই মাসে প্রথমবার';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'নতুন ব্যায়াম',
      one: 'নতুন ব্যায়াম',
    );
    return '$_temp0';
  }

  @override
  String get recapTickFresh => 'নতুন';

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
    return 'টানা $n দিন, তোমার সবচেয়ে লম্বা স্ট্রিক';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি ওয়ার্কআউট',
      one: '1টি ওয়ার্কআউট',
    );
    return 'এক বছর আগে: $_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return 'এই মাসে বাদ পড়েছে: $muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return 'দিনে প্রোটিন · লক্ষ্য $goal গ্রা';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n দিন তোমার প্লেটে',
      one: '1 দিন তোমার প্লেটে',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => 'প্রোটিন · গ্রা/দিন';

  @override
  String get recapFoodGoalDays => 'লক্ষ্য পূরণ';

  @override
  String get recapFoodWaterLabel => 'পানি/দিন';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n দিন', one: '1 দিন');
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => 'মাসের তোমার খাবার';

  @override
  String get onbSpeedTitle => 'মসৃণ করে চালাও';

  @override
  String get onbSpeedWhy =>
      'তোমার ফোন মনে হচ্ছে বেশ খাটছে। এগুলো বন্ধ করলে সবকিছু আরও ভালো চলবে: চেষ্টা করো আর প্রিভিউ দেখো।';

  @override
  String get onbSpeedMotion => 'অ্যানিমেশন';

  @override
  String get onbSpeedBlurHint => 'শিট আর বারের পেছনে ঘষা কাচ';

  @override
  String get onbSpeedMotionHint => 'স্লাইড করে আসা স্ক্রিন আর শিট';

  @override
  String get onbSpeedLater => 'যেকোনো সময় সেটিংস › সাধারণ › পারফরম্যান্স-এ বদলাতে পারো।';

  @override
  String get notifSoundSetting => 'নোটিফিকেশনের শব্দ';

  @override
  String get notifSoundRowHint => 'প্রতিটা ধরনের রিমাইন্ডার কেমন শোনায়';

  @override
  String get notifSoundHint =>
      'প্রতিটা ধরনের রিমাইন্ডারের জন্য একটা শব্দ বেছে নাও। ফোন থেকে তোমার ফোনের শব্দগুলো খোলে, আর বেশিরভাগ ফোনে সেখানে নিজের গানও যোগ করতে পারো।';

  @override
  String get notifSoundTrain => 'ওয়ার্কআউট';

  @override
  String get notifSoundFood => 'খাবার, সাপ্লিমেন্ট আর ফাস্টিং';

  @override
  String get notifSoundFoodOnly => 'Food';

  @override
  String get notifSoundOther => 'ছবি আর মাপ';

  @override
  String get notifSoundNormal => 'সাধারণ';

  @override
  String get notifSoundPhone => 'ফোন থেকে';

  @override
  String get notifSoundSilent => 'নীরব';

  @override
  String get notifSoundPhoneHint => 'শুনতে একটায় ট্যাপ করো। সঙ্গে সঙ্গে সেভ হয়।';

  @override
  String get notifSoundMore => 'অন্য ফাইল…';

  @override
  String get notifSoundChange => 'বদলাও';

  @override
  String get workoutNoteAdd => 'পিন করা নোট: সিট, গ্রিপ, মেশিন…';

  @override
  String get autoProgressSetting => 'স্বয়ংক্রিয় প্রোগ্রেশন';

  @override
  String get autoProgressRowHint => 'পরেরবারের জন্য কী প্রস্তাব করে';

  @override
  String get autoProgressOff => 'বন্ধ';

  @override
  String get autoProgressWeight => 'ওজন যোগ করো';

  @override
  String get autoProgressReps => 'রেপ যোগ করো';

  @override
  String get autoProgressHint =>
      'ওয়ার্কআউট শুরু করলে StrideLift প্রতিটা ব্যায়ামের পরের ধাপ ভরে দেয়। রেপ যোগ করো দিয়ে প্রতি সেটে এক রেপ করে 12 পর্যন্ত বাড়াও, তারপর ওজন বাড়ে আর আবার 8 থেকে শুরু করো। প্রতিটা ব্যায়াম তার পেজে আলাদা করেও ঠিক করতে পারো।';

  @override
  String get noteFolders => 'ফোল্ডার';

  @override
  String get noteFolderNew => 'নতুন ফোল্ডার';

  @override
  String get noteFolderEdit => 'ফোল্ডার বদলাও';

  @override
  String get noteFolderName => 'ফোল্ডারের নাম';

  @override
  String get noteFolderLabel => 'ফোল্ডার';

  @override
  String get noteFolderNone => 'ফোল্ডার নেই';

  @override
  String get noteFolderDelete => 'ফোল্ডার মুছবে?';

  @override
  String get noteFolderDeleteBody => 'নোটগুলো থাকবে: শুধু ফোল্ডার থেকে বেরিয়ে যাবে।';

  @override
  String get foodArchivedToast => 'খাবার আর্কাইভ করা হয়েছে';

  @override
  String get planArchivedToast => 'প্ল্যান আর্কাইভ করা হয়েছে';

  @override
  String get suppArchivedToast => 'সাপ্লিমেন্ট আর্কাইভ করা হয়েছে';

  @override
  String get voiceSetting => 'ওয়ার্কআউটের কণ্ঠ';

  @override
  String get voiceSettingHint => 'ফোনের কণ্ঠে তোমার পরের সেট বলে আর বিশ্রামের শেষটা গুনে দেয়';

  @override
  String get voiceHello => 'কণ্ঠ চালু';

  @override
  String voiceRest(String time) {
    return 'বিশ্রাম $time।';
  }

  @override
  String voiceNext(String name, String load) {
    return 'এরপর: $name, $load।';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$weight-এ $reps রেপ';
  }

  @override
  String voiceReps(int reps) {
    return '$reps রেপ';
  }

  @override
  String get voiceGo => 'চলো শুরু করি!';

  @override
  String get deloadSetting => 'ডিলোড সপ্তাহ';

  @override
  String get deloadOff => 'কখনো না';

  @override
  String deloadEvery(int weeks) {
    return 'প্রতি $weeks সপ্তাহে';
  }

  @override
  String get deloadHint =>
      'কয়েক সপ্তাহ পরপর রিকভারির জন্য একটা হালকা সপ্তাহ: অর্ধেক সেট আর 10 % কম ওজন। সেই সপ্তাহ প্রোগ্রেশনে গোনা হয় না।';

  @override
  String get deloadRowHint => 'কয়েক সপ্তাহ পরপর একটা হালকা সপ্তাহ';

  @override
  String get deloadNow => 'ডিলোড সপ্তাহ';

  @override
  String get deloadNowHint => 'আজ, অর্ধেক সেট আর 10 % কম ওজন';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks সপ্তাহ পরে',
      one: 'আগামী সপ্তাহে',
      zero: 'এই সপ্তাহে',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => 'সাধারণভাবে ট্রেন করো';

  @override
  String get voiceSheetTitle => 'কণ্ঠ কীভাবে কাজ করে';

  @override
  String get voicePointRest => 'একটা সেট টিক দিলে বিশ্রামের সময় আর এরপর কী আছে তা বলে।';

  @override
  String get voicePointCount => 'বিশ্রামের শেষে 3, 2, 1 গুনে তোমাকে ডেকে আনে।';

  @override
  String get voicePointPhone => 'তোমার ফোনের কণ্ঠ ব্যবহার করে আর তোমার গানের ওপর দিয়ে বাজে।';

  @override
  String get voiceTry => 'কণ্ঠ চেষ্টা করো';

  @override
  String get voiceNoEngine => 'তোমার ফোনে কোনো ভয়েস ইঞ্জিন চালু নেই।';

  @override
  String get voiceNoLang => 'তোমার ভাষার কণ্ঠ নেই। ফোনের ভয়েস সেটিংসে ডাউনলোড করো।';

  @override
  String get voiceOpenSettings => 'ভয়েস সেটিংস';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count মিনিট', one: '1 মিনিট');
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সেকেন্ড',
      one: '1 সেকেন্ড',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnd => 'এবং';

  @override
  String get repRecordsTitle => 'রেপ অনুযায়ী সেরা ওজন';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'ক্যাপসুল', one: 'ক্যাপসুল');
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'বড়ি', one: 'বড়ি');
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'স্কুপ', one: 'স্কুপ');
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'ফোঁটা', one: 'ফোঁটা');
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'সার্ভিং', one: 'সার্ভিং');
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'IU';

  @override
  String get suppLeft => 'বাকি';

  @override
  String get suppLeftHint => 'ঐচ্ছিক';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n দিনের জন্য বাকি',
      one: '1 দিনের জন্য বাকি',
    );
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n দিন', one: '1 দিন');
    return '$_temp0';
  }

  @override
  String get suppRanOut => 'ফুরিয়ে গেছে';

  @override
  String get lightSession => 'হালকা সেশন';

  @override
  String get lightSessionHint => 'তোমার ইতিহাস আর পরিসংখ্যানে সেভ হয়, তবে তোমার পরের লক্ষ্য বদলাবে না।';

  @override
  String get lightSessionNote => 'প্রোগ্রেশনে গোনা হয় না';

  @override
  String get lightSessionOff => 'বন্ধ করো';

  @override
  String get eachSideRepsHint => 'বাম আর ডান রেপ আলাদা করে লেখো। প্রোগ্রেশন দুর্বল পাশ অনুসরণ করে।';

  @override
  String get repsLeftCol => 'রেপ বা';

  @override
  String get repsRightCol => 'রেপ ডা';

  @override
  String get repsLeftTitle => 'বাম রেপ';

  @override
  String get repsRightTitle => 'ডান রেপ';

  @override
  String sidesReps(int l, int r) {
    return 'বা$l ডা$r';
  }

  @override
  String get progSchemeTitle => 'ওজনের প্রোগ্রেশন';

  @override
  String get groupMoveUp => 'গ্রুপ ওপরে নাও';

  @override
  String get groupMoveDown => 'গ্রুপ নিচে নাও';

  @override
  String get mealAiRow => 'AI-কে জিজ্ঞেস করো';

  @override
  String get mealAiRowHint => 'একটা অনুরোধ কপি করো, উত্তর পেস্ট করো';

  @override
  String get mealAiTitle => 'AI দিয়ে খাবার';

  @override
  String get mealAiSubtitle => 'Works with any chatbot. The app itself never contacts one.';

  @override
  String get mealAiStepAsk => 'জিজ্ঞেস করো';

  @override
  String get mealAiStepPaste => 'পেস্ট করো';

  @override
  String get mealAiWholeDay => 'পুরো দিন';

  @override
  String get mealAiTarget => 'লক্ষ্য';

  @override
  String mealAiLeft(String kcal, int protein) {
    return 'আজ তোমার $kcal আর $protein গ্রা প্রোটিন বাকি';
  }

  @override
  String get mealAiStyle => 'তোমার রুচি';

  @override
  String get mealAiTagProtein => 'উচ্চ প্রোটিন';

  @override
  String get mealAiTagVeggie => 'নিরামিষ';

  @override
  String get mealAiTagVegan => 'ভেগান';

  @override
  String get mealAiTagNoGluten => 'গ্লুটেন ছাড়া';

  @override
  String get mealAiTagNoLactose => 'ল্যাকটোজ ছাড়া';

  @override
  String get mealAiTagQuick => 'দ্রুত';

  @override
  String get mealAiTagNoCook => 'রান্না ছাড়া';

  @override
  String get mealAiTagCheap => 'কম খরচে';

  @override
  String get mealAiNotesHint => 'বাড়িতে আছে… পছন্দ করি না… অ্যালার্জি…';

  @override
  String get mealAiOptions => 'বিকল্প';

  @override
  String get mealAiCopy => 'অনুরোধ কপি করো';

  @override
  String get mealAiCopied => 'অনুরোধ কপি হয়েছে';

  @override
  String get mealAiCopiedHint => 'তোমার AI-তে পেস্ট করো আর উত্তর নিয়ে এখানে ফিরে এসো';

  @override
  String get mealAiShowText => 'অনুরোধ দেখো';

  @override
  String get mealAiHideText => 'অনুরোধ লুকাও';

  @override
  String get mealAiPasteHint => 'AI-এর উত্তর এখানে পেস্ট করো';

  @override
  String get mealAiReview => 'উত্তর দেখো';

  @override
  String get mealAiUnreadable => 'ওই লেখায় কোনো খাবার খুঁজে পাইনি';

  @override
  String get mealAiUnreadableHint => 'AI-কে বলো শুধু JSON পাঠাতে, একটা কোড ব্লকে, অনুরোধের ফরম্যাটে।';

  @override
  String get mealAiCopyFix => 'ওই বাক্যটা কপি করো';

  @override
  String mealAiOption(int n) {
    return 'বিকল্প $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return '$meal-এ যোগ করো';
  }

  @override
  String get mealAiAddDay => 'আজকে যোগ করো';

  @override
  String get mealAiAddPick => 'যোগ করো';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি খাবার যোগ হয়েছে',
      one: '1টি খাবার যোগ হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => 'রেসিপি হিসেবে সেভ করো';

  @override
  String get mealAiSavePlan => 'প্ল্যান হিসেবে সেভ করো';

  @override
  String get mealAiRecipeSaved => 'রেসিপি সেভ হয়েছে';

  @override
  String get mealAiPlanSaved => 'প্ল্যান সেভ হয়েছে';

  @override
  String get mealAiFlagEstimated => 'AI-এর অনুমান';

  @override
  String get mealAiFlagAdjusted => 'ম্যাক্রোর সাথে মেলাতে ক্যালোরি ঠিক করা হয়েছে';

  @override
  String get mealAiFlagDoubtful => 'হিসাব মিলছে না, দেখে নাও';

  @override
  String get mealAiFlagNoValues => 'পুষ্টিমান নেই';

  @override
  String get mealAiFlagNoAmount => 'পরিমাণ দেওয়া নেই';

  @override
  String get mealAiTruncated => 'উত্তরটা কাটা মনে হচ্ছে। সম্পূর্ণ খাবারগুলো রেখেছি।';

  @override
  String get mealAiAmount => 'পরিমাণ';

  @override
  String mealAiTargetLine(String kcal) {
    return 'লক্ষ্য $kcal';
  }

  @override
  String get mealAiNothingChosen => 'অন্তত একটা খাবার চালু করো';

  @override
  String get cholesterolLabel => 'কোলেস্টেরল';

  @override
  String get mealAiFlagMatched => 'তোমার সেভ করা একটা খাবারের মতোই';

  @override
  String get mealAiNotSame => 'একই নয়';

  @override
  String get homeOrderRow => 'অংশগুলোর ক্রম';

  @override
  String get homeOrderHint => 'হোমের ক্রম বদলাতে ধরে রেখে টেনে আনো।';

  @override
  String get homeOrderFolders => 'শর্টকাট';

  @override
  String get equipNew => 'নতুন';

  @override
  String get equipNewTitle => 'নতুন সরঞ্জাম';

  @override
  String get equipNewHint => 'যেমন ওয়েট বেল্ট';

  @override
  String get homeOrderWeekdays => 'সপ্তাহের টিক';

  @override
  String get repsMaxTitle => 'রেপ পর্যন্ত';

  @override
  String get repsRangeHint => '8-12-এর মতো পরিসর দিতে রেপে লং প্রেস করো।';

  @override
  String get repsRangeClear => 'পরিসর সরাও';

  @override
  String get noteLinksLabel => 'লিংক';

  @override
  String get noteLinkAdd => 'লিংক যোগ করো';

  @override
  String get noteLinkEdit => 'লিংক বদলাও';

  @override
  String get noteLinkNameHint => 'নাম';

  @override
  String get noteLinkUrlHint => 'ওয়েব ঠিকানা';

  @override
  String get noteLinkInvalid => 'ঠিকানাটা ঠিক মনে হচ্ছে না';

  @override
  String get changeRest => 'ব্যায়ামের মাঝে বিশ্রাম';

  @override
  String get changeRestHint => 'শেষ সেটের পরে, পরের ব্যায়ামের আগে';

  @override
  String get notifSuppTake => 'নেওয়া হয়েছে';

  @override
  String get sideRest => 'দুই পাশের মাঝে বিশ্রাম';

  @override
  String get sideRestHint => 'প্রতি পাশের ব্যায়াম: প্রথম ✓ একটা পাশ শেষ করে';

  @override
  String get gfxCompat => 'সামঞ্জস্যপূর্ণ গ্রাফিক্স';

  @override
  String get gfxCompatHint => 'যে ফোনে অক্ষর ভাঙা দেখায় তাদের জন্য। ব্লার থাকে, কয়েকটা ইফেক্ট সরল হয়';

  @override
  String get gfxRestartTitle => 'StrideLift রিস্টার্ট করবে?';

  @override
  String get gfxRestartBody =>
      'স্ক্রিন আঁকার ধরন বদলাতে এটা বন্ধ হয়ে আবার খোলে। তোমার সেভ করা কিছুই হারাবে না।';

  @override
  String get gfxRestart => 'রিস্টার্ট';

  @override
  String get webSynced => 'অন্য ডিভাইসের পরিবর্তন দিয়ে আপডেট হয়েছে';

  @override
  String get webSyncedPhone => 'তোমার ফোনের পরিবর্তন এসে গেছে';

  @override
  String get webWelcomeBlurb =>
      'সবকিছু তোমার নিজের সার্ভারেই থাকে। কোনো অ্যাকাউন্ট নেই, ক্লাউড নেই, কিছু দিতে হয় না।';

  @override
  String get webOwnServer => 'তোমার সার্ভার, তোমার নিয়ম';

  @override
  String get webOwnServerWhy =>
      'কোনো অ্যাকাউন্ট নেই আর অন্য কারো ক্লাউড নেই। তুমি যেখানে চালাও তোমার ডেটা সেখানেই থাকে।';

  @override
  String get webServerSaved => 'তোমার সার্ভারে সেভ হয়েছে';

  @override
  String get webServerOffline => 'তোমার সার্ভারে পৌঁছানো যাচ্ছে না';

  @override
  String get webServerLocal => 'এই ব্রাউজারে সেভ হয়েছে';

  @override
  String get webServerTitle => 'তোমার সার্ভার';

  @override
  String webPhoneLast(String date) {
    return 'তোমার ফোন থেকে শেষ কপি: $date';
  }

  @override
  String get webPhoneNone => 'এখনও তোমার ফোন থেকে কোনো কপি নেই';

  @override
  String get webPhoneScan => 'ফোন থেকে আনো';

  @override
  String get webPhoneExport => 'ফোনে পাঠাও';

  @override
  String get webPhoneExportDone => 'শেয়ার করা ফোল্ডারে রাখা হয়েছে। সিঙ্ক হলে তোমার ফোন এটা নিয়ে নেবে';

  @override
  String get webPhoneImported => 'তোমার ফোনের পরিবর্তন এসে গেছে';

  @override
  String get webPhoneNothing => 'তোমার ফোন থেকে নতুন কিছু নেই';

  @override
  String get webPhoneHow =>
      'তোমার ফোনে স্বয়ংক্রিয় ব্যাকআপ চালু করো এমন একটা ফোল্ডারে যা Syncthing দিয়ে সিঙ্ক করো। সার্ভার আর ফোন নিজে থেকেই একে অপরের পরিবর্তন নিয়ে আসে, আর মেলানোর সময় কিছুই মোছে না।';

  @override
  String get webPhoneGuide => 'কীভাবে সেট আপ করবে';

  @override
  String get webSignOut => 'সাইন আউট';

  @override
  String get wearSyncTitle => 'ফোন';

  @override
  String get wearSyncNever => 'এখনও সিঙ্ক হয়নি';

  @override
  String wearSyncLast(String when) {
    return '$when সিঙ্ক হয়েছে';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি ওয়ার্কআউট ফোনে যাওয়ার অপেক্ষায়',
      one: '১টি ওয়ার্কআউট ফোনে যাওয়ার অপেক্ষায়',
    );
    return '$_temp0';
  }

  @override
  String get wearSyncNow => 'এখনই সিঙ্ক করুন';

  @override
  String get wearSyncHow => 'ফোনে সেটিংস › Wear OS ঘড়ি চালু করুন এবং দুটোতেই StrideLift খুলুন।';

  @override
  String get routinesOrder => 'রুটিনের ক্রম বদলান';

  @override
  String get routinesOrderHint => 'দেখানোর ক্রম বদলাতে টেনে আনুন।';

  @override
  String get webPhoneOff => 'এই সার্ভারে ফোন সিঙ্ক বন্ধ';

  @override
  String get toolGroupBody => 'শরীর';

  @override
  String get toolNameProtein => 'প্রোটিন';

  @override
  String get toolTitleProtein => 'দৈনিক প্রোটিন';

  @override
  String get toolDescProtein => 'দিনে কতটা প্রোটিন';

  @override
  String get toolHintProtein => 'দিনে গ্রাম, তোমার খাবারগুলোতে ভাগ করে';

  @override
  String get proteinGoalLabel => 'লক্ষ্য';

  @override
  String get proteinExplain =>
      'যারা ট্রেন করে তাদের জন্য বেশিরভাগ গবেষণা যে পরিসরে একমত তার ওপর ভিত্তি করে: ওজন কমানোর সময় বেশি, যাতে পেশি থাকে। এর বেশি খাওয়া নিরাপদ, শুধু তেমন কিছু যোগ করে না।';

  @override
  String protToolWhy(String g) {
    return '$g g for each kg of body weight, the same rule as My plan. More when you lose weight or train for muscle. Extra body fat counts only in part.';
  }

  @override
  String get bmiGrowing =>
      'The usual BMI groups are for adults from 18. Under 18, BMI is read by age and with a parent. A nurse or doctor can help you with it.';

  @override
  String get toolNameWater => 'পানি';

  @override
  String get toolTitleWater => 'দৈনিক পানি';

  @override
  String get toolDescWater => 'দিনে কতটা পানি খাবে';

  @override
  String get toolHintWater => 'দিনে লিটার, খাবারসহ';

  @override
  String get waterTrainingLabel => 'দিনে ট্রেনিং';

  @override
  String get waterExplain =>
      'শরীরের ওজনের প্রতি কেজিতে প্রায় 35 মিলি, আর ট্রেনিংয়ের প্রতি মিনিটে একটু বেশি। গরমের দিনে বেশি খাও।';

  @override
  String get autoBackupSync => 'এখন সিঙ্ক করো';

  @override
  String get autoBackupMerged => 'তোমার অন্য ডিভাইসের পরিবর্তন এসে গেছে';

  @override
  String get autoBackupShareHint =>
      'Share this folder with Syncthing and each device brings in what the others leave here.';

  @override
  String get autoBackupKeepSync => 'Keep devices in sync';

  @override
  String get autoBackupKeepSyncHint => 'Saves after each change and checks the folder every few minutes';

  @override
  String get webPhoneFolder => 'শেয়ার করা ফোল্ডার';

  @override
  String get webPhoneFolderHow =>
      'সার্ভার ইনস্টল করার সময় বেছে নেওয়া হয়। বদলাতে সার্ভারের .env ফাইলে GYMMANE_SYNC দাও আর রিস্টার্ট করো।';

  @override
  String get webPhoneOffHow => 'চালু করতে সার্ভারের .env ফাইল থেকে GYMMANE_SYNC=off সরাও আর রিস্টার্ট করো।';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি ফোন সিঙ্ক হয়েছে',
      one: '1টি ফোন সিঙ্ক হয়েছে',
      zero: 'এখনও কোনো ফোন সিঙ্ক হয়নি',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return 'ফোল্ডার পড়া গেল না: $error';
  }

  @override
  String get duplicateExercise => 'ডুপ্লিকেট';

  @override
  String exerciseCopyName(String name) {
    return '$name (কপি)';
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
  String get keepCounting => 'গোনা চালিয়ে যান';

  @override
  String get keepCountingHint => 'আপনার সময়ে বাজে এবং থামানো পর্যন্ত চলতে থাকে';

  @override
  String get holdOvertime => 'অতিরিক্ত সময়';

  @override
  String get pairSetting => 'এক জোড়া ডাম্বেল';

  @override
  String get pairSettingHint => 'একটির ওজন লিখুন। ভলিউম দুটোই গোনে।';

  @override
  String get helpCommon => 'সাধারণ প্রশ্ন';

  @override
  String get helpQuestions => 'প্রশ্ন';

  @override
  String get helpNoResults => 'কিছু মেলেনি। অন্য শব্দ চেষ্টা করুন';

  @override
  String get helpLbQ => 'শুধু একটি ব্যায়ামে কি lb ব্যবহার করা যায়?';

  @override
  String helpLbA(String option) {
    return 'হ্যাঁ। ওয়ার্কআউটের সময় ব্যায়ামের ⋯ মেনু খুলে “$option” বেছে নিন।';
  }

  @override
  String get helpSupersetQ => 'সুপারসেট কীভাবে বানাব?';

  @override
  String get helpSupersetA => 'রুটিন এডিটরে দুটি ব্যায়ামের মাঝের লিঙ্কে ট্যাপ করে সেগুলো জুড়ুন।';

  @override
  String get helpRangeQ => '৮-১২ এর মতো রেপ রেঞ্জ কীভাবে সেট করব?';

  @override
  String get helpRangeA => 'রুটিন এডিটরে রেপে দীর্ঘক্ষণ চাপুন।';

  @override
  String get helpRestQ => 'প্রতিটি ব্যায়ামের কি নিজস্ব বিশ্রাম থাকতে পারে?';

  @override
  String helpRestA(String settings, String rest, String section) {
    return 'হ্যাঁ: ব্যায়াম খুলুন › $settings › $rest। আপনার ডিফল্ট বিশ্রাম সেটিংস › $section-এ আছে।';
  }

  @override
  String get helpSidesQ => 'বাম আর ডান আলাদা করে কীভাবে লিখব?';

  @override
  String helpSidesA(String settings, String sides) {
    return 'ব্যায়াম খুলুন › $settings › $sides।';
  }

  @override
  String get helpPairQ => 'ডাম্বেল: একটা লিখব নাকি দুটো?';

  @override
  String helpPairA(String pair) {
    return 'একটা। ব্যায়ামের সেটিংসে “$pair” চালু করুন, ভলিউম দুটোই গুনবে।';
  }

  @override
  String get helpKeepQ => 'সময়ভিত্তিক সেট কি সময় পেরিয়ে চলতে পারে?';

  @override
  String helpKeepA(String keep) {
    return 'হ্যাঁ: ব্যায়ামের সেটিংসে “$keep” চালু করুন। আপনার সময়ে বাজে এবং থামানো পর্যন্ত গুনতে থাকে।';
  }

  @override
  String get helpDayOffQ => 'বিশ্রাম, অসুস্থতা বা ভ্রমণের দিন কীভাবে চিহ্নিত করব?';

  @override
  String get helpDayOffA =>
      'হোমে আপনার সপ্তাহের সেই দিনে দীর্ঘক্ষণ চাপুন। স্ট্রিক আর রিমাইন্ডার সেটি ছুঁয়ে দেখে না।';

  @override
  String get helpImportQ => 'Hevy, Strong বা অন্য অ্যাপ থেকে কি ওয়ার্কআউট আনা যায়?';

  @override
  String helpImportA(String section, String row) {
    return 'হ্যাঁ: সেটিংস › $section › $row। এটি FitNotes, Fitbod, JEFIT, StrongLifts, Liftosaur ও Lyfta-ও পড়ে।';
  }

  @override
  String get helpPhoneQ => 'নতুন ফোনে ডেটা কীভাবে নেব?';

  @override
  String helpPhoneA(String section, String import) {
    return 'সেটিংস › $section-এ একটি কপি এক্সপোর্ট করুন এবং নতুন ফোনে “$import” দিয়ে খুলুন।';
  }

  @override
  String get helpSlowQ => 'আমার ফোনে অ্যাপ ধীর লাগছে';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return 'সেটিংস › $section › $perf › $lite। এটি ব্লার বন্ধ করে, যা সবচেয়ে ভারী অংশ।';
  }

  @override
  String get helpStreakQ => 'Why did my streak break?';

  @override
  String helpStreakA(String section, String row) {
    return 'With a weekly plan, a planned day without a workout breaks it. Mark the day off with a long press on Home, or set Settings › $section › $row to weeks or your weekly goal.';
  }

  @override
  String get helpPlatesQ => 'বারে কয়টা প্লেট লাগবে?';

  @override
  String helpPlatesA(String tool, String places) {
    return 'টুলসে “$tool” ব্যবহার করুন। আপনার জিমের প্লেট আর বার “$places”-এ সেট হয়।';
  }

  @override
  String get helpRaceQ => 'শেষ ওয়ার্কআউটের সাথে কীভাবে তুলনা করব?';

  @override
  String helpRaceA(String race) {
    return 'ওয়ার্কআউটের সময় উপরের পিলে ট্যাপ করুন: “$race”।';
  }

  @override
  String get helpFastQ => 'রোজা শেষ করতে ভুলে গেছি';

  @override
  String helpFastA(String adjust) {
    return 'এটি শেষ করে নোটিশে “$adjust” ট্যাপ করুন, অথবা সময় বদলাতে রোজার শিটে সেই রোজায় ট্যাপ করুন।';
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
  String get helpGo => 'দেখান';

  @override
  String get helpHomeOrderQ => 'হোমের ক্রম কি বদলানো যায়?';

  @override
  String helpHomeOrderA(String section, String row) {
    return 'হ্যাঁ: সেটিংস › $section › “$row”। অংশগুলো ধরে টেনে আনুন, অথবা যেগুলো ব্যবহার করেন না সেগুলো বন্ধ করুন।';
  }

  @override
  String get helpCustomQ => 'নিজের ব্যায়াম কি বানানো যায়?';

  @override
  String helpCustomA(String button) {
    return 'হ্যাঁ: ব্যায়ামে “$button” ট্যাপ করুন। নাম, পেশি আর সরঞ্জাম বাছুন, আর এটি অন্য সবগুলোর মতোই কাজ করে।';
  }

  @override
  String get helpWarmupQ => 'অ্যাপ কি আমার জন্য ওয়ার্ম-আপ সেট যোগ করতে পারে?';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return 'হ্যাঁ: ব্যায়াম খুলুন › $settings › “$warm”। হাতে হিসাব করতে টুলসে “$tool” ব্যবহার করুন।';
  }

  @override
  String get helpPassQ => 'জিম কার্ড কি অ্যাপে রাখা যায়?';

  @override
  String helpPassA(String row, String section) {
    return 'হ্যাঁ: সেটিংস › $section-এ “$row”। এটি দরজায় স্ক্যান করার বারকোড বা QR কোড দেখায়।';
  }

  @override
  String get helpStepsQ => 'আমার পদক্ষেপ দেখাচ্ছে না কেন?';

  @override
  String helpStepsA(String row, String section) {
    return 'পদক্ষেপ Health Connect থেকে পড়া হয়, যা Android 14 ও পরের সংস্করণে থাকে। পুরোনো ফোনে এটি নেই। আপনার থাকলে সেটিংস › $section-এ “$row” চালু করুন।';
  }

  @override
  String get helpNfcQ => 'ফোন ছুঁইয়ে কি ওয়ার্কআউট শুরু করা যায়?';

  @override
  String helpNfcA(String row, String section) {
    return 'হ্যাঁ, NFC স্টিকার দিয়ে: সেটিংস › $section-এ “$row”। জিমে লাগিয়ে রাখুন, ছোঁয়ালেই আজকের ওয়ার্কআউট খুলবে।';
  }

  @override
  String get helpCleanQ => 'পুষ্টির স্ক্রিন কীভাবে পরিচ্ছন্ন করব?';

  @override
  String helpCleanA(String button) {
    return 'পুষ্টিতে উপরের স্লাইডার বোতামে (“$button”) ট্যাপ করুন এবং যা ট্র্যাক করেন না তা বন্ধ করুন।';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return '$muscles-ও কাজ করে';
  }

  @override
  String get wearSyncAllow => 'ব্লুটুথের অনুমতি দিন';

  @override
  String get wearSyncSearching => 'ফোন খোঁজা হচ্ছে…';

  @override
  String get wearSyncNotFound => 'ফোন পাওয়া যায়নি';

  @override
  String get wearSyncBluetoothOff => 'ব্লুটুথ বন্ধ';

  @override
  String get watchRow => 'Wear OS ঘড়ি';

  @override
  String get watchTitle => 'Wear OS ঘড়ি';

  @override
  String get watchSubtitle => 'রুটিন কবজিতে, ওয়ার্কআউট আবার ফোনে';

  @override
  String get watchPoint1 => 'ঘড়িতে StrideLift ইনস্টল করুন';

  @override
  String get watchPoint1Body => 'এটি ফোনের মতোই একই অ্যাপ। ইনস্টল গাইড দেখতে ট্যাপ করুন।';

  @override
  String get watchPoint2 => 'দুটোতেই StrideLift খুলুন';

  @override
  String get watchPoint2Body =>
      'ফোন আর ঘড়িকে আগে থেকেই যুক্ত রাখা ব্লুটুথ দিয়ে এরা নিজে থেকেই সিঙ্ক হয়। ইন্টারনেট ছাড়া।';

  @override
  String get watchPoint3 => 'ঘড়ি দিয়ে ব্যায়াম করুন';

  @override
  String get watchPoint3Body => 'ঘড়িতে যা করবেন তা পরের বার দুটো খোলা থাকলে ফোনে পৌঁছে যাবে।';

  @override
  String get watchUse => 'ঘড়ির সাথে সিঙ্ক করুন';

  @override
  String get watchUseHint => 'শুধু ঘড়ি থাকলে। ব্লুটুথের অনুমতি চায়';

  @override
  String get watchTurnOnBluetooth => 'ব্লুটুথ চালু করুন';

  @override
  String get watchSyncNow => 'এখনই সিঙ্ক করুন';

  @override
  String get watchSearching => 'ঘড়ি খোঁজা হচ্ছে…';

  @override
  String get watchSearchingHint => 'এখনও না খুলে থাকলে ঘড়িতে StrideLift খুলুন।';

  @override
  String get watchBluetoothOff => 'ব্লুটুথ বন্ধ।';

  @override
  String get watchNotFound => 'ঘড়ি পাওয়া যায়নি। এতে StrideLift খুলে আবার চেষ্টা করুন।';

  @override
  String get watchNever => 'এখনও সিঙ্ক হয়নি।';

  @override
  String watchLast(String when) {
    return '$when সিঙ্ক হয়েছে।';
  }

  @override
  String watchLastWith(String name, String when) {
    return '$name-এর সাথে $when সিঙ্ক হয়েছে।';
  }

  @override
  String get watchTip => 'বেটা: এখনও সব ঘড়িতে পরীক্ষা হয়নি। কাজ না করলে GitHub-এ জানান।';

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
  String get qsRow => 'কুইক সেটিংস টাইল';

  @override
  String get qsRowHint => 'আজকের ওয়ার্কআউট বা জিম পাস, ওপরের প্যানেল থেকে';

  @override
  String get qsTitle => 'কুইক সেটিংস টাইল';

  @override
  String get qsSubtitle => 'কুইক সেটিংস নিচে টানুন আর অ্যাপ না খুঁজেই এক ট্যাপে পৌঁছে যান';

  @override
  String get qsToday => 'আজকের ওয়ার্কআউট';

  @override
  String get qsTodayHint => 'NFC স্টিকারের মতো: আজ যা ঠিক করা আছে তা খোলে';

  @override
  String get qsPass => 'জিম পাস';

  @override
  String qsPassHint(String name) {
    return 'দরজায় স্ক্যান করতে $name খোলে';
  }

  @override
  String get qsPassNone => 'আগে আপনার জিম পাস যোগ করুন';

  @override
  String get qsRest => 'বিশ্রামের দিন';

  @override
  String get qsAdd => 'যোগ করুন';

  @override
  String get qsAdded => 'যোগ হয়েছে';

  @override
  String get qsManual =>
      'কুইক সেটিংস নিচে টানুন, পেনসিলে ট্যাপ করুন আর StrideLift-এর টাইল আপনার টাইলগুলোর মধ্যে টেনে আনুন।';

  @override
  String get qsPassUse => 'কুইক সেটিংস থেকে খুলুন';

  @override
  String get qsPassUseHint => 'কুইক সেটিংসের টাইল এই পাস খোলে';

  @override
  String get measureAbdomen => 'পেট';

  @override
  String get bfNeckBelow => 'ঘাড় (কণ্ঠার নিচে)';

  @override
  String get bfAbdomen => 'পেট (নাভির উচ্চতায়)';

  @override
  String get bfWaistNarrow => 'কোমর (সবচেয়ে সরু জায়গা)';

  @override
  String get bfHipWide => 'নিতম্ব (সবচেয়ে চওড়া জায়গা)';

  @override
  String get measureBp => 'রক্তচাপ';

  @override
  String get measureLeft => 'বাঁ';

  @override
  String get measureRight => 'ডান';

  @override
  String get measureLeftShort => 'বাঁ';

  @override
  String get measureRightShort => 'ডা';

  @override
  String get measureOneValue => 'একটি মান';

  @override
  String get measureNoteHint => 'নোট (ঐচ্ছিক)';

  @override
  String get bpHigh => 'সিস্টোলিক';

  @override
  String get bpLow => 'ডায়াস্টোলিক';

  @override
  String get bpPulse => 'পালস';

  @override
  String get bpPulseAdd => '+ পালস';

  @override
  String get autoHold => 'সময়ের সেট জুড়ে দিন';

  @override
  String get autoHoldHint => 'বিশ্রামের পর পরের সময়ের সেট নিজেই শুরু হয়';

  @override
  String get recoveryTitle => 'রিকভারি';

  @override
  String get recoverySettingHint => 'সনা, ঠান্ডা আর শ্বাস, ওজন অনুশীলন থেকে আলাদা';

  @override
  String get recoveryKindSauna => 'সনা';

  @override
  String get recoveryKindCold => 'ঠান্ডা স্নান';

  @override
  String get recoveryKindContrast => 'গরম-ঠান্ডা';

  @override
  String get recoveryKindBreath => 'শ্বাস';

  @override
  String get recoveryDescSauna => 'সময়, তাপ আর রাউন্ড';

  @override
  String get recoveryDescCold => 'বরফ স্নান বা ঠান্ডা শাওয়ার';

  @override
  String get recoveryDescContrast => 'গরম আর ঠান্ডা, রাউন্ডের পর রাউন্ড';

  @override
  String get recoveryDescBreath => 'নির্দেশনাসহ, সবকিছু ধীর করতে';

  @override
  String get recoveryThisWeek => 'এই সপ্তাহে';

  @override
  String get recoveryHeat => 'তাপ';

  @override
  String get recoveryCold => 'ঠান্ডা';

  @override
  String get recoveryLog => 'লিখুন';

  @override
  String get recoveryRecent => 'সাম্প্রতিক';

  @override
  String get recoveryEmpty =>
      'এখনও কিছু নেই। একটি সনা, ঠান্ডা স্নান বা কয়েক মিনিটের শ্বাস লিখে রাখুন: এটি আপনার ওয়ার্কআউট থেকে আলাদা থাকে।';

  @override
  String get recoveryMinutes => 'মিনিট';

  @override
  String get recoveryTemp => 'তাপমাত্রা';

  @override
  String get recoveryRounds => 'রাউন্ড';

  @override
  String get recoveryAdd => 'যোগ করুন';

  @override
  String get recoveryNoteHint => 'কেমন লাগল? (ঐচ্ছিক)';

  @override
  String get recoveryTimer => 'সময় মাপুন';

  @override
  String get recoveryTimerStop => 'থামান';

  @override
  String get recoveryDeleteTitle => 'এই এন্ট্রি মুছবেন?';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n রাউন্ড', one: '1 রাউন্ড');
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return 'এই সপ্তাহে $min মিনিট';
  }

  @override
  String get breathIn => 'শ্বাস নিন';

  @override
  String get breathHold => 'ধরে রাখুন';

  @override
  String get breathOut => 'শ্বাস ছাড়ুন';

  @override
  String get breathRest => 'বিরতি';

  @override
  String get breathBox => 'বক্স';

  @override
  String get breathRelax => 'শিথিল';

  @override
  String get breathEven => 'সমান';

  @override
  String get breathStart => 'শুরু';

  @override
  String get breathAgain => 'আবার';

  @override
  String get breathDone => 'হয়েছে';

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
  String get recoveryGoal => 'লক্ষ্য';

  @override
  String get recoveryRest => 'বিশ্রাম';

  @override
  String get recoveryStart => 'টাইমার চালু করুন';

  @override
  String get recoveryJustLog => 'টাইমার ছাড়া লিখুন';

  @override
  String get recoveryWhen => 'When';

  @override
  String get recoveryWhenHelp => 'When was the session?';

  @override
  String get recoveryErrFuture => 'That time hasn\'t come yet';

  @override
  String recoveryRoundOf(int n, int total) {
    return 'রাউন্ড $n / $total';
  }

  @override
  String get recoveryPause => 'বিরতি';

  @override
  String get recoveryResume => 'আবার চালু';

  @override
  String get recoveryNext => 'পরের';

  @override
  String get recoveryFinish => 'শেষ করুন';

  @override
  String get recoveryOvertime => 'অতিরিক্ত';

  @override
  String get recoveryFeel => 'কেমন লাগল?';

  @override
  String get recoveryFeelLow => 'খারাপ';

  @override
  String get recoveryFeelHigh => 'ভালো';

  @override
  String get recoveryGoalHeat => 'তাপের লক্ষ্য (সপ্তাহে মিনিট)';

  @override
  String get recoveryGoalCold => 'ঠান্ডার লক্ষ্য (সপ্তাহে মিনিট)';

  @override
  String recoveryOfGoal(int min) {
    return 'এই সপ্তাহে $min মিনিটের মধ্যে';
  }

  @override
  String recoveryBestCold(String time) {
    return 'সবচেয়ে দীর্ঘ ঠান্ডা: $time';
  }

  @override
  String recoveryBestHold(String time) {
    return 'সবচেয়ে দীর্ঘ ধরে রাখা: $time';
  }

  @override
  String get recoveryMobility => 'মোবিলিটি ও স্ট্রেচিং';

  @override
  String get recoveryMobilityHint => 'লাইব্রেরিতে স্ট্রেচগুলো খুলুন';

  @override
  String get recoveryTipTitle => 'শুরু করার আগে';

  @override
  String get recoveryTipBody =>
      'পানি পান করুন, মাথা ঘুরলে বেরিয়ে আসুন আর তীব্র ঠান্ডা কখনও একা করবেন না। হৃদ্‌রোগ বা রক্তচাপের সমস্যা থাকলে আগে ডাক্তারকে জিজ্ঞেস করুন।';

  @override
  String get recoveryMinor => 'Under 18? Talk with a parent and your doctor first, and never do this alone.';

  @override
  String get recoveryTipOk => 'বুঝেছি';

  @override
  String get breathRetention => 'শ্বাস ধরে রাখা';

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
    return '$breathsটি গভীর শ্বাস, তারপর শ্বাস ছেড়ে যতক্ষণ আরামদায়ক ধরে রাখুন। $rounds রাউন্ড।';
  }

  @override
  String get breathRetentionSafe => 'বসে বা শুয়ে, কখনও পানিতে বা গাড়ি চালানোর সময় নয়।';

  @override
  String get breathFast => 'গভীর শ্বাস নিন';

  @override
  String get breathHoldOut => 'শ্বাস ছেড়ে ধরে রাখুন';

  @override
  String get breathRelease => 'শ্বাস নিন';

  @override
  String get breathRecover => 'শ্বাস নিয়ে ধরে রাখুন';

  @override
  String get bodyLoadSetting => 'শরীরের ওজন গুনুন';

  @override
  String get bodyLoadSettingHint =>
      'ভলিউম সেদিনের আপনার ওজন আর যোগ করা ওজন ব্যবহার করে (সহায়তাপ্রাপ্ত ব্যায়ামে সাহায্য বাদ দিয়ে)। রেকর্ড এখনও যোগ করা ওজনই ধরে।';

  @override
  String get lengthUnitsLabel => 'শরীরের মাপ';

  @override
  String get workoutFullView => 'পূর্ণ দৃশ্য';

  @override
  String routineRepeatTag(int n, int total) {
    return 'ব্লক $n / $total';
  }

  @override
  String get routineAddAgain => 'আবার যোগ করুন';

  @override
  String get routineAddAgainHint => 'এই ওয়ার্কআউটে পরে আবার করুন, নিজের সেটসহ';

  @override
  String get routineAddedAgain => 'শেষে আবার যোগ হয়েছে';

  @override
  String get routineAddedAgainHint => 'যেখানে করেন সেখানে টেনে নিন';

  @override
  String get restGlowSetting => 'বিশ্রামের শেষে আলো';

  @override
  String get restGlowHint => 'বিশ্রাম শেষ হলে স্ক্রিনের কিনারা জ্বলে ওঠে, যাতে বিপ না শুনলেও বুঝতে পারেন';

  @override
  String bodyweightRatio(String x) {
    return 'আপনার আনুমানিক 1RM আপনার ওজনের $x×';
  }

  @override
  String get healthAddReading => 'রিডিং যোগ করুন';

  @override
  String get healthFromYours => 'Health Connect আর আপনার নিজের রিডিং থেকে · গত 30 দিন';

  @override
  String get reportKindSummary => 'সারাংশ';

  @override
  String get reportKindSummaryHint => 'এক নজরে সময়কাল: মোট, রেকর্ড আর গড়';

  @override
  String get reportKindTraining => 'ট্রেনিং';

  @override
  String get reportKindTrainingHint => 'আপনার কোচের জন্য: প্রতিটি ওয়ার্কআউট সেট, RPE আর নোটসহ';

  @override
  String get reportKindNutrition => 'পুষ্টি';

  @override
  String get reportKindNutritionHint => 'আপনার পুষ্টিবিদের জন্য: লক্ষ্য, দৈনিক মোট আর প্রতিটি খাবার';

  @override
  String get reportKindFull => 'সবকিছু';

  @override
  String get reportKindFullHint => 'ট্রেনিং, পুষ্টি, শরীর আর স্বাস্থ্য, দিনে দিনে';

  @override
  String get reportKindFullNoFoodHint => 'ট্রেনিং, শরীর আর স্বাস্থ্য, দিনে দিনে';

  @override
  String get reportKickerTraining => 'বিস্তারিত ট্রেনিং রিপোর্ট';

  @override
  String get reportKickerNutrition => 'পুষ্টি রিপোর্ট';

  @override
  String get reportKickerFull => 'সম্পূর্ণ রিপোর্ট';

  @override
  String get reportWorkoutLog => 'ওয়ার্কআউট লগ';

  @override
  String get reportFoodLog => 'খাবারের লগ';

  @override
  String get reportDayByDay => 'দিনে দিনে';

  @override
  String get reportGoalsLabel => 'দৈনিক লক্ষ্য';

  @override
  String get reportGoalsRest => 'বিশ্রামের দিনের লক্ষ্য';

  @override
  String get reportKcalOnTarget => 'ক্যালরি লক্ষ্যের 10 %-এর মধ্যে থাকা দিন';

  @override
  String get reportProteinMet => 'প্রোটিন লক্ষ্য পূরণের দিন';

  @override
  String get reportDailyTotals => 'দৈনিক মোট';

  @override
  String get reportDateCol => 'তারিখ';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$nটি রিডিং', one: '1টি রিডিং');
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => 'স্বাস্থ্য · দৈনিক গড়';

  @override
  String get reportBodyHealth => 'শরীর আর স্বাস্থ্য';

  @override
  String get reportCopyMarkdown => 'Markdown হিসেবে কপি করুন';

  @override
  String reportDetailCap(int n) {
    return 'বিস্তারিত রিপোর্ট সর্বোচ্চ $n দিন জুড়ে থাকে, আপনার বেছে নেওয়া শেষ দিনে শেষ হয়।';
  }

  @override
  String get nutritionCopyDay => 'দিন কপি করুন';

  @override
  String get nutritionCopyFood => 'শুধু খাবার';

  @override
  String get nutritionCopyFoodHint => 'খাবার, খাদ্য, ক্যালরি আর ম্যাক্রো';

  @override
  String get nutritionCopyAll => 'পুরো দিন';

  @override
  String get nutritionCopyAllHint => 'আপনার ওয়ার্কআউট, ওজন আর স্বাস্থ্যের তথ্যও';

  @override
  String get routineGroupHint => 'গ্রুপ হলো আপনার রুটিন সাজানোর ফোল্ডার। ব্যায়ামগুলো রুটিনেই থাকে।';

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
  String get trendFullView => 'পূর্ণ দৃশ্য';

  @override
  String get trendTop => 'সবচেয়ে ভারী সেট';

  @override
  String get trendTopAssisted => 'সবচেয়ে কম সাহায্য';

  @override
  String get trendReps => 'সবচেয়ে বেশি রেপ';

  @override
  String get trendVolume => 'ভলিউম';

  @override
  String get trendTotalReps => 'মোট রেপ';

  @override
  String get trendSlope => 'প্রবণতা';

  @override
  String get trendFlat => 'স্থির';

  @override
  String trendUpMonth(String v) {
    return 'প্রতি মাসে প্রায় $v বৃদ্ধি';
  }

  @override
  String trendDownMonth(String v) {
    return 'প্রতি মাসে প্রায় $v হ্রাস';
  }

  @override
  String trendUpWeek(String v) {
    return 'প্রতি সপ্তাহে প্রায় $v বৃদ্ধি';
  }

  @override
  String trendDownWeek(String v) {
    return 'প্রতি সপ্তাহে প্রায় $v হ্রাস';
  }

  @override
  String get trendFlatLine => 'এই সময়ে স্থির';

  @override
  String trendPerMonth(String v) {
    return '$v/মাস';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/সপ্তাহ';
  }

  @override
  String get trendLineHint => 'ড্যাশ লাইনটি আপনার প্রবণতা। প্রতিটি দিন দেখতে চার্টে আঙুল টানুন।';

  @override
  String get trendNeedMore => 'প্রবণতা দেখতে এই সময়ে আরও কয়েকবার লিখুন।';

  @override
  String get muscleGoalsHint =>
      'প্রতিটি পেশির জন্য কতগুলো কঠিন সেট চান। সবার জন্য একটি স্তর বেছে নিন, তারপর যেকোনো পেশি আলাদা করে ঠিক করুন।';

  @override
  String get muscleGoalsAll => 'সব পেশি';

  @override
  String get muscleLevelKeep => 'বজায় রাখা';

  @override
  String get muscleLevelLight => 'হালকা';

  @override
  String get muscleLevelStandard => 'মানক';

  @override
  String get muscleLevelHigh => 'বেশি';

  @override
  String get muscleLevelMax => 'খুব বেশি';

  @override
  String get muscleGoalsWeek => 'প্রতি সপ্তাহে';

  @override
  String get muscleGoalsMonth => 'প্রতি মাসে';

  @override
  String get muscleGoalOff => 'এটার ট্রেনিং করি না';

  @override
  String get muscleGoalReset => 'সবার মতো';

  @override
  String get muscleGoalsEdit => 'লক্ষ্য';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$goal-এর মধ্যে $done';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$totalটির মধ্যে $nটি পেশি লক্ষ্যে';
  }

  @override
  String get addMusclesWidget => 'পেশি প্রতি সেটের উইজেট যোগ করুন';

  @override
  String get widgetHintMuscles => 'এই সপ্তাহে প্রতিটি পেশির আপনার সেট, তালিকা আকারে';

  @override
  String get bodyShareSetting => 'শরীরের ওজনের অংশ';

  @override
  String get bodyShareHint => 'আপনার ওজনের কতটা আপনি সরান। পুশ-আপ প্রায় 65 %, পুল-আপ আর স্কোয়াট 100 %।';

  @override
  String bodyShareCustom(int percent) {
    return 'আপনার নিজের মান · $percent %-এ ফিরতে ট্যাপ করুন';
  }

  @override
  String get recoveryAdjust => 'সমন্বয়';

  @override
  String get recoverySpeedTitle => 'আপনার রিকভারি';

  @override
  String get recoverySpeedHint => 'মানচিত্র যদি বলে পেশি তৈরি অথচ এখনও ব্যথা থাকে, তাহলে ধীর বেছে নিন।';

  @override
  String get recoverySpeedLabel => 'আপনি কত দ্রুত রিকভার করেন';

  @override
  String get recoverySpeedFast => 'দ্রুত';

  @override
  String get recoverySpeedNormal => 'স্বাভাবিক';

  @override
  String get recoverySpeedSlow => 'ধীর';

  @override
  String get recoveryHowItWorks =>
      'এটি প্রতিটি সেট গোনে তার রেপ, আপনার জন্য সেটি কতটা ভারী ছিল (ওই ব্যায়ামে আপনার সেরার তুলনায়) আর আপনার লেখা প্রচেষ্টা দিয়ে: ফেইলিওর পর্যন্ত সেট 3 রেপ বাকি রাখা সেটের চেয়ে বেশি ক্লান্ত করে, আর লম্বা সেশন কাটতে বেশি সময় নেয়।';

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
  String get trendChange => 'এই সময়ে পরিবর্তন';

  @override
  String get trendCount => 'এন্ট্রি';

  @override
  String get trendLow => 'সর্বনিম্ন';

  @override
  String get dayTapHint => 'ঠিক করতে কোনো ব্যায়াম বা সময়ে ট্যাপ করুন।';

  @override
  String get forgotEndTitle => 'শেষ করতে ভুলে গেছেন?';

  @override
  String forgotEndBody(String time) {
    return 'আপনার শেষ সেট ছিল $time-এ। যদি সেখানেই থেমে থাকেন, সময়কাল ঠিক রাখতে ওয়ার্কআউট ওই সময়েই শেষ করুন।';
  }

  @override
  String forgotEndAction(String time) {
    return '$time-এ শেষ করুন';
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
