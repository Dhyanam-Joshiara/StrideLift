// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get languageName => 'हिन्दी';

  @override
  String vsLastMonthLabel(String pct) {
    return 'पिछले महीने से $pct%';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return 'लेवल $level · $streak';
  }

  @override
  String get save => 'सेव करें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get cancelCaps => 'रद्द करें';

  @override
  String get deleteCaps => 'हटाएँ';

  @override
  String get done => 'हो गया';

  @override
  String get set => 'सेट';

  @override
  String get home => 'होम';

  @override
  String get progress => 'प्रगति';

  @override
  String get exercises => 'एक्सरसाइज़';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get today => 'आज';

  @override
  String get thisWeek => 'इस हफ़्ते';

  @override
  String get recommended => 'सुझाए गए';

  @override
  String get goal => 'लक्ष्य';

  @override
  String get volume => 'वॉल्यूम';

  @override
  String get setsToday => 'आज के सेट';

  @override
  String get prs => 'PR';

  @override
  String get todaysFocus => 'आज का फ़ोकस';

  @override
  String get todaysRoutine => 'आज का रूटीन';

  @override
  String get startWorkout => 'वर्कआउट शुरू करें';

  @override
  String get routines => 'रूटीन';

  @override
  String get tools => 'टूल्स';

  @override
  String get firstSessionHint => 'अपनी मांसपेशियाँ चुनें और पहला सेशन दर्ज करें';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n एक्सरसाइज़',
      one: '$n एक्सरसाइज़',
    );
    return '$_temp0';
  }

  @override
  String get pushDay => 'छाती-बाँह का दिन';

  @override
  String get pullDay => 'पीठ-बाँह का दिन';

  @override
  String get legDay => 'लेग डे';

  @override
  String get pushFocus => 'छाती · कंधे · ट्राइसेप्स';

  @override
  String get pullFocus => 'पीठ · बाइसेप्स · ऊपरी पीठ';

  @override
  String get legFocus => 'क्वाड्स · हैमस्ट्रिंग · ग्लूट्स';

  @override
  String get train => 'ट्रेनिंग';

  @override
  String get step1 => 'चरण 1 / 2';

  @override
  String get step2 => 'चरण 2 / 2';

  @override
  String get chooseFocus => 'अपना फ़ोकस चुनें';

  @override
  String get buildSession => 'अपना सेशन बनाएँ';

  @override
  String get tapMuscles => 'जिन मांसपेशियों को ट्रेन करना है उन पर टैप करें, आगे और पीछे।';

  @override
  String get continueBtn => 'आगे बढ़ें';

  @override
  String get nothingForFocus => 'इस फ़ोकस के लिए अभी कुछ नहीं';

  @override
  String get goBackPick => 'वापस जाएँ और ऐसी मांसपेशी चुनें जिसकी एक्सरसाइज़ आपकी लाइब्रेरी में हों।';

  @override
  String pickedHint(int n) {
    return 'हमने आपके लिए एक सेशन चुना है। $n में से किसी को जोड़ने या हटाने के लिए टैप करें।';
  }

  @override
  String get pickAnExercise => 'एक एक्सरसाइज़ चुनें';

  @override
  String get searchAllExercises => 'कोई भी एक्सरसाइज़ खोजें…';

  @override
  String get noExercisesMatch => 'कोई एक्सरसाइज़ मेल नहीं खाती';

  @override
  String get createItInstead => 'इसे अपनी एक्सरसाइज़ के रूप में बनाएँ';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n एक्सरसाइज़',
      one: '$n एक्सरसाइज़',
    );
    return 'शुरू करें · $_temp0';
  }

  @override
  String get inProgress => 'जारी है';

  @override
  String get paused => 'रुका हुआ';

  @override
  String get last => 'पिछला';

  @override
  String get rest => 'आराम';

  @override
  String get skip => 'छोड़ें';

  @override
  String get addSet => '+ सेट जोड़ें';

  @override
  String get finishSession => 'सेशन ख़त्म करें';

  @override
  String get setDone => 'सेट पूरा';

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
  String get nextExercise => 'अगली एक्सरसाइज़';

  @override
  String get dropExerciseAction => 'एक्सरसाइज़ हटाएँ';

  @override
  String get restOff => 'बंद';

  @override
  String get miniRest => 'रेस्ट-पॉज़ और क्लस्टर आराम';

  @override
  String get miniRestHint => 'रेस्ट-पॉज़ या क्लस्टर सेट से पहले';

  @override
  String get gymPass => 'जिम पास';

  @override
  String get gymPassEmpty => 'अपने जिम का कोड यहाँ रखें और बिना कार्ड के अंदर जाएँ';

  @override
  String get gymPassAdd => 'पास जोड़ें';

  @override
  String get gymPassScan => 'कोड की फ़ोटो लें';

  @override
  String get gymPassScanHint => 'फ़ोन के कैमरे से';

  @override
  String get gymPassPhoto => 'फ़ोटो या स्क्रीनशॉट से';

  @override
  String get gymPassPhotoHint => 'जैसे, आपके जिम ऐप का स्क्रीनशॉट';

  @override
  String get gymPassType => 'नंबर टाइप करें';

  @override
  String get gymPassTypeHint => 'बारकोड के लिए: उसके नीचे छपा नंबर';

  @override
  String get gymPassNotFound => 'उस तस्वीर में कोई QR कोड नहीं है। साफ़ तस्वीर आज़माएँ या नंबर टाइप करें।';

  @override
  String get gymPassName => 'जिम का नाम';

  @override
  String get gymPassDefaultName => 'मेरा जिम';

  @override
  String get gymPassCode => 'कोड';

  @override
  String get gymPassFormat => 'कोड का प्रकार';

  @override
  String get gymPassInvalid => 'वह नंबर इस कोड प्रकार से मेल नहीं खाता';

  @override
  String get gymPassShowHint => 'इसे रीडर के पास रखें। ब्राइटनेस अपने-आप बढ़ जाती है।';

  @override
  String get gymPassDeleted => 'पास हटाया गया';

  @override
  String get gymPassEdit => 'पास बदलें';

  @override
  String get gymPassShow => 'दरवाज़े पर दिखाएँ';

  @override
  String get gymPassPrivate => 'आपके फ़ोन पर रहता है, और बैकअप चालू करें तो आपके अपने Google Drive में।';

  @override
  String get gymPassColor => 'रंग';

  @override
  String get gymPassRescan => 'कोड फिर से पढ़ें';

  @override
  String get gymPassReading => 'कोड पढ़ा जा रहा है…';

  @override
  String get gymPassSettingHint => 'प्रोफ़ाइल में आपका जिम कार्ड';

  @override
  String get gymPassMember => 'सदस्य';

  @override
  String get widgetHintActivity => 'आपके ट्रेनिंग वाले दिनों का नक्शा';

  @override
  String get widgetHintStats => 'इस हफ़्ते की स्ट्रीक, वॉल्यूम और सेशन';

  @override
  String get widgetHintBody => 'जिन मांसपेशियों पर काम किया';

  @override
  String get widgetHintToday => 'एक नज़र में: आज ट्रेनिंग हुई?';

  @override
  String get widgetHintWeek => 'आपके हफ़्ते का प्लान, दिन-ब-दिन';

  @override
  String get supportHintBug => 'GitHub पर बताएँ क्या टूटा';

  @override
  String get supportHintFeature => 'ऐप के लिए कोई आइडिया सुझाएँ';

  @override
  String get supportHintStar => 'इससे और लोग इसे ढूँढ पाते हैं';

  @override
  String get supportHintCoffee => 'डेवलपमेंट में मदद करता है। मुफ़्त और बिना विज्ञापन';

  @override
  String get bodyweightNoteHint => 'नोट जोड़ें: कैसा महसूस हो रहा है, क्या आज़मा रहे हैं… (वैकल्पिक)';

  @override
  String exerciseUnitSwitch(String unit) {
    return 'इस एक्सरसाइज़ के लिए $unit इस्तेमाल करें';
  }

  @override
  String get setCol => '#';

  @override
  String get repsCol => 'रेप्स';

  @override
  String weightCol(String unit) {
    return 'वज़न ($unit)';
  }

  @override
  String get repsTitle => 'रेप्स';

  @override
  String weightTitle(String unit) {
    return 'वज़न ($unit)';
  }

  @override
  String get sessionComplete => 'वर्कआउट दर्ज हुआ';

  @override
  String get finishHeadlinePr => 'नया पर्सनल रिकॉर्ड';

  @override
  String get finishHeadlineGoal => 'हफ़्ते का लक्ष्य पूरा';

  @override
  String get finishHeadlineStreak => 'स्ट्रीक जारी है';

  @override
  String get finishHeadlineDefault => 'एक और खाते में';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs एक्सरसाइज़',
      one: 'एक एक्सरसाइज़',
    );
    return 'आपने $_temp0 में अब तक का सबसे ज़्यादा उठाया। अब यह आपके रिकॉर्ड में है।';
  }

  @override
  String get finishBodyGoal => 'इस हफ़्ते जितने सेशन तय किए थे, सब पूरे किए।';

  @override
  String finishBodyStreak(int streak) {
    return 'लगातार $streak दिन। मुश्किल हिस्सा रुकना नहीं है।';
  }

  @override
  String get finishBodyDefault => 'दर्ज हुआ और गिना गया। निरंतरता ही आँकड़े बढ़ाती है।';

  @override
  String get vsLastTime => 'पिछली बार से';

  @override
  String get firstTime => 'पहली बार दर्ज';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n नए रिकॉर्ड',
      one: '$n नया रिकॉर्ड',
    );
    return '$_temp0';
  }

  @override
  String get duration => 'अवधि';

  @override
  String get setsCaps => 'सेट';

  @override
  String exerciseXofY(int i, int n) {
    return 'एक्सरसाइज़ $i / $n';
  }

  @override
  String get decrease => 'घटाएँ';

  @override
  String get increase => 'बढ़ाएँ';

  @override
  String markSet(int n) {
    return 'सेट $n को पूरा चिह्नित करें';
  }

  @override
  String get pauseWorkout => 'वर्कआउट रोकें';

  @override
  String get resumeWorkout => 'वर्कआउट फिर शुरू करें';

  @override
  String get discardTitle => 'वर्कआउट छोड़ दें?';

  @override
  String get discardBody => 'इस सेशन के आपके सेट खो जाएँगे।';

  @override
  String get keepTraining => 'ट्रेनिंग जारी रखें';

  @override
  String get prevExercise => 'पिछली एक्सरसाइज़';

  @override
  String get finishAskTitle => 'सभी सेट पूरे मानकर सेव करें?';

  @override
  String finishAskSome(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n सेट में आँकड़े हैं पर टिक नहीं।',
      one: '$n सेट में आँकड़े हैं पर टिक नहीं।',
    );
    return '$_temp0';
  }

  @override
  String get finishAskNone => 'अभी कुछ टिक नहीं हुआ, इसलिए कुछ सेव नहीं होगा।';

  @override
  String get finishAskAll => 'सब पूरे मानकर सेव करें';

  @override
  String get finishAskTicked => 'सिर्फ़ टिक वाले';

  @override
  String get finishAskLeave => 'बिना सेव किए निकलें';

  @override
  String get finishShort => 'ख़त्म करें';

  @override
  String get allSetsDone => 'सभी सेट पूरे';

  @override
  String get nothingSavedTag => 'सेव नहीं हुआ';

  @override
  String get nothingSavedTitle => 'कुछ टिक नहीं, कुछ सेव नहीं';

  @override
  String get nothingSavedBody => 'वापस जाएँ, जो सेट किए उन पर टिक लगाएँ और दोबारा ख़त्म करें।';

  @override
  String get keepsRunning => 'आपका वर्कआउट चल रहा है';

  @override
  String get keepsPlace => 'आपका वर्कआउट आपका इंतज़ार कर रहा है';

  @override
  String get keepsRunningSub => 'लौटने के लिए नीचे की पट्टी पर टैप करें।';

  @override
  String get workoutMenu => 'वर्कआउट मेन्यू';

  @override
  String get discardWorkout => 'वर्कआउट हटाएँ';

  @override
  String get howToDoIt => 'कैसे करें';

  @override
  String get firstTimeLight =>
      'पहली बार कर रहे हैं? हल्के से शुरू करें। आख़िरी 2 रेप में मेहनत लगे, जूझना न पड़े।';

  @override
  String get firstTimeBar => 'यह खाली बार है। हल्की बार या डम्बल भी ठीक हैं।';

  @override
  String barAlready(String weight) {
    return 'The empty bar already weighs $weight. A lighter bar or dumbbells are fine too.';
  }

  @override
  String liftedSoFar(String w) {
    return 'अब तक $w';
  }

  @override
  String get totalLifted => 'कुल उठाया';

  @override
  String get setMoreKinds => 'और प्रकार';

  @override
  String setNumber(int n) {
    return 'सेट $n';
  }

  @override
  String get setCopy => 'सेट कॉपी करें';

  @override
  String get trainedTitle => 'क्या आपने पहले वज़न के साथ ट्रेनिंग की है?';

  @override
  String get trainedSub => 'आपके लिए सही शुरुआत चुनने को, सिर्फ़ एक बार पूछते हैं।';

  @override
  String get trainedNever => 'कभी नहीं';

  @override
  String get trainedNeverSub => 'कुछ आसान एक्सरसाइज़ से शुरू करें';

  @override
  String get trainedBit => 'थोड़ा-बहुत';

  @override
  String get trainedBitSub => 'कुछ एक्सरसाइज़ आती हैं';

  @override
  String get trainedRegular => 'नियमित';

  @override
  String get trainedRegularSub => 'जिम से अच्छी तरह वाक़िफ़ हूँ';

  @override
  String get firstPlanTitle => 'आपके पहले वर्कआउट';

  @override
  String firstPlanBody(int n) {
    return 'पूरे शरीर की $n आसान एक्सरसाइज़। कोई सामान नहीं चाहिए। धीरे करें और जितना चाहें आराम करें।';
  }

  @override
  String firstPlanDone(int n) {
    return 'शुरुआत के 3 में से वर्कआउट $n';
  }

  @override
  String get firstPlanNormal => 'आम सुझाव दिखाएँ';

  @override
  String get medalToast => 'नया मेडल';

  @override
  String medalToastMany(int n) {
    return '$n नए मेडल';
  }

  @override
  String get medalToastSee => 'देखें';

  @override
  String get bestLiftWhat =>
      'आप एक बार में लगभग जितना ज़्यादा उठा सकते हैं (इसे 1RM भी कहते हैं), आपके सेट से निकाला गया।';

  @override
  String get discard => 'छोड़ दें';

  @override
  String get notifRestChannel => 'आराम टाइमर';

  @override
  String get notifRestChannelWhy => 'बताता है कि सेट के बीच का आराम कब ख़त्म हुआ';

  @override
  String get notifAlertChannel => 'आराम टाइमर (अलर्ट)';

  @override
  String get notifAlertChannelWhy => 'आराम ख़त्म होते ही बैनर दिखाता है';

  @override
  String get restOverTitle => 'आराम ख़त्म';

  @override
  String get restOverBody => 'चलिए, अगला सेट इंतज़ार कर रहा है।';

  @override
  String get allTimeSessions => 'सेशन';

  @override
  String get allTimeTime => 'समय';

  @override
  String get allTimeSets => 'सेट';

  @override
  String get consistency => 'निरंतरता';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n सेशन दर्ज', one: '$n सेशन दर्ज');
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    return '$n दिन की स्ट्रीक';
  }

  @override
  String get bodyweight => 'शरीर का वज़न';

  @override
  String get logBodyweight => 'वज़न दर्ज करें';

  @override
  String get trackWeight => 'समय के साथ अपना वज़न देखें';

  @override
  String get muscleMap => 'मसल मैप';

  @override
  String get bodyMap => 'शरीर का नक्शा';

  @override
  String get days7 => '7 दिन';

  @override
  String get days30 => '30 दिन';

  @override
  String get days90 => '90 दिन';

  @override
  String get days365 => '1 साल';

  @override
  String get daysAll => 'सब';

  @override
  String get weeklyAvgTitle => 'साप्ताहिक औसत';

  @override
  String weekOfDate(String date) {
    return '$date का हफ़्ता';
  }

  @override
  String weightChangeRange(String change) {
    return 'इस अवधि में $change';
  }

  @override
  String get heatLow => 'अछूता';

  @override
  String get heatHigh => 'पूरा वॉल्यूम';

  @override
  String get muscleMapEmpty => 'एक सेशन दर्ज करें और आपका शरीर यहाँ चमकने लगेगा।';

  @override
  String get muscleSeeExercises => 'एक्सरसाइज़';

  @override
  String get muscleMapHint => 'मांसपेशी पर टैप करके देखें उसे क्या मिला।';

  @override
  String muscleMapBehind(String names) {
    return 'अगला आइडिया: $names के कुछ सेट';
  }

  @override
  String ofTarget(int pct) {
    return 'लक्ष्य का $pct%';
  }

  @override
  String get muscleSplit => 'मसल स्प्लिट';

  @override
  String get personalRecords => 'पर्सनल रिकॉर्ड';

  @override
  String get strength1rm => 'सबसे भारी सिंगल लिफ़्ट (अनुमान)';

  @override
  String get strengthEmpty => 'किसी एक्सरसाइज़ को दो बार दर्ज करें और उसकी ताक़त का ग्राफ़ यहाँ दिखेगा।';

  @override
  String oneRmEst(String w) {
    return 'सबसे भारी सिंगल लिफ़्ट (अनुमान) $w';
  }

  @override
  String get restDayShort => 'आराम का दिन';

  @override
  String get restDay => 'आराम का दिन, कुछ दर्ज नहीं।';

  @override
  String get delete => 'हटाएँ';

  @override
  String get deleteEntry => 'यह एंट्री हटाएँ?';

  @override
  String deleteEntryBody(String name) {
    return '\"$name\" इस दिन से, और आपके रिकॉर्ड व ग्राफ़ से हट जाएगा।';
  }

  @override
  String get bodyweightHistory => 'इतिहास';

  @override
  String get exercisesCaps => 'एक्सरसाइज़';

  @override
  String get timeCaps => 'समय';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'लाइब्रेरी में $n एक्सरसाइज़',
      one: 'लाइब्रेरी में $n एक्सरसाइज़',
    );
    return '$_temp0';
  }

  @override
  String get searchExercises => 'एक्सरसाइज़ खोजें';

  @override
  String get muscleFilter => 'मांसपेशी';

  @override
  String get levelFilter => 'स्तर';

  @override
  String get kindLabel => 'प्रकार';

  @override
  String get kindStrength => 'स्ट्रेंथ';

  @override
  String get kindCalisthenics => 'कैलिस्थेनिक्स';

  @override
  String get kindCardio => 'कार्डियो';

  @override
  String get kindStretch => 'स्ट्रेचिंग';

  @override
  String get newExercise => 'नई एक्सरसाइज़';

  @override
  String get exerciseName => 'एक्सरसाइज़ का नाम';

  @override
  String get equipmentLabel => 'उपकरण';

  @override
  String get addExercise => 'एक्सरसाइज़ जोड़ें';

  @override
  String get advanced => 'एडवांस्ड';

  @override
  String get demoMedia => 'डेमो';

  @override
  String get addMedia => 'मीडिया जोड़ें';

  @override
  String get mediaHint => 'इमेज, GIF या वीडियो';

  @override
  String get changeMedia => 'बदलें';

  @override
  String get videoSelected => 'वीडियो चुना गया';

  @override
  String get favouritesOnly => 'पसंदीदा';

  @override
  String get noFavouritesYet => 'अभी कोई पसंदीदा नहीं';

  @override
  String get noFavouritesHint => 'किसी एक्सरसाइज़ के स्टार पर टैप करके उसे यहाँ रखें।';

  @override
  String get clearFilters => 'फ़िल्टर हटाएँ';

  @override
  String get quickAddAmount => 'आपने कितना खाया';

  @override
  String get homeCardsTitle => 'होम कार्ड';

  @override
  String get homeCardsHint => 'जो चालू करेंगे वह होम पर दिखेगा';

  @override
  String get homeCardFocus => 'आज';

  @override
  String get homeCardSteps => 'क़दम';

  @override
  String get homeCardWeek => 'इस हफ़्ते';

  @override
  String get homeCardRoutines => 'रूटीन';

  @override
  String get homeCardRecommended => 'सुझाव';

  @override
  String get textSizeSetting => 'टेक्स्ट का आकार';

  @override
  String get textSizeSmall => 'छोटा';

  @override
  String get textSizeNormal => 'सामान्य';

  @override
  String get textSizeLarge => 'बड़ा';

  @override
  String get textSizeHint => 'फ़ोन के टेक्स्ट आकार के ऊपर';

  @override
  String get calmMotionSetting => 'मोशन कम करें';

  @override
  String get calmMotionHint => 'स्क्रीन बिना स्लाइड हुए दिखती हैं';

  @override
  String get dishArchive => 'आर्काइव करें';

  @override
  String get dishUnarchive => 'वापस लाएँ';

  @override
  String get dishArchivedToast => 'डिश आर्काइव की गई';

  @override
  String get filterShowLabel => 'दिखाएँ';

  @override
  String get noExercisesFound => 'कोई एक्सरसाइज़ नहीं मिली';

  @override
  String get noExercisesHint => 'कुछ और खोजें या फ़िल्टर हटाएँ।';

  @override
  String get personalRecord => 'पर्सनल रिकॉर्ड';

  @override
  String get history => 'इतिहास';

  @override
  String get noHistory => 'अभी कोई सेशन दर्ज नहीं। इतिहास बनाने के लिए यह एक्सरसाइज़ करें।';

  @override
  String get notes => 'नोट्स';

  @override
  String get notePlaceholder => 'टिप्स, सेटअप, कैसा लगा…';

  @override
  String notHere(String gear, String place) {
    return '$place में $gear नहीं है';
  }

  @override
  String get notHereWhy => 'इसे किसी ऐसी चीज़ से बदलें जो आज सच में कर सकें।';

  @override
  String get altHere => 'यहाँ आप क्या कर सकते हैं';

  @override
  String get places => 'मेरी जगहें';

  @override
  String get placesHint =>
      'बताएँ हर जगह आपके पास क्या है, और लाइब्रेरी सिर्फ़ वही दिखाएगी जो आप वहाँ सच में कर सकते हैं।';

  @override
  String get placeAll => 'कहीं भी';

  @override
  String get placeNew => 'नई जगह';

  @override
  String get placeNamePlaceholder => 'घर, जिम, पार्क…';

  @override
  String get placeGearLabel => 'वहाँ क्या है';

  @override
  String placeExercises(int n) {
    return 'यहाँ $n एक्सरसाइज़';
  }

  @override
  String get placeEmptyTitle => 'जहाँ भी हों, वहीं ट्रेनिंग करें';

  @override
  String get placeEmptyBody =>
      'जगह यानी वहाँ मौजूद सामान की सूची। शुरू करने के लिए एक चुनें और बाद में बदलें।';

  @override
  String get placeDeleteTitle => 'जगह हटाएँ';

  @override
  String get placeDeleteBody => 'सिर्फ़ जगह हटेगी। आपकी एक्सरसाइज़ और सेशन बने रहेंगे।';

  @override
  String get placeGym => 'जिम';

  @override
  String get placeHome => 'घर';

  @override
  String get placeOutdoors => 'बाहर';

  @override
  String get placeFilterLabel => 'जगह';

  @override
  String get noGearOnly => 'बिना सामान';

  @override
  String placeActive(String name) {
    return '$name में ट्रेनिंग';
  }

  @override
  String get journal => 'डायरी';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n नोट',
      one: '$n नोट',
      zero: 'कोई नोट नहीं',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => 'नोट';

  @override
  String get noteKindPlan => 'प्लान';

  @override
  String get noteKindDone => 'जीत';

  @override
  String get noteKindPain => 'तकलीफ़';

  @override
  String get noteFilterAll => 'सब';

  @override
  String get newNote => 'नया नोट';

  @override
  String get editNote => 'नोट बदलें';

  @override
  String get addNote => 'नोट जोड़ें';

  @override
  String get noteEmptyTitle => 'अभी कुछ लिखा नहीं';

  @override
  String get noteEmptyBody => 'टिप्स, अगली बार के प्लान, सेशन कैसा लगा। चाहें तो फ़ोटो या वीडियो के साथ।';

  @override
  String get noteNoneForExercise => 'इस एक्सरसाइज़ पर अभी कोई नोट नहीं।';

  @override
  String get noteKindLabel => 'प्रकार';

  @override
  String get noteTextLabel => 'नोट';

  @override
  String get noteDateLabel => 'तारीख़';

  @override
  String get noteExerciseLabel => 'एक्सरसाइज़';

  @override
  String get noteMediaLabel => 'फ़ोटो और वीडियो';

  @override
  String get noteGeneral => 'कोई एक्सरसाइज़ नहीं';

  @override
  String get noteAttach => 'जोड़ें';

  @override
  String get noteRemoveMedia => 'अटैचमेंट हटाएँ';

  @override
  String get deleteNoteTitle => 'नोट हटाएँ';

  @override
  String get deleteNoteBody => 'नोट और उससे जुड़ी हर चीज़ हमेशा के लिए चली जाएगी।';

  @override
  String get noteToday => 'आज';

  @override
  String get noteYesterday => 'कल';

  @override
  String get noteAllNotes => 'सभी नोट';

  @override
  String get noteCalendar => 'कैलेंडर';

  @override
  String get noteNoneOnDay => 'इस दिन कुछ नहीं लिखा';

  @override
  String get noteAddOnDay => 'इस दिन का नोट';

  @override
  String get notePrevMonth => 'पिछला महीना';

  @override
  String get noteNextMonth => 'अगला महीना';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'इस महीने $n नोट',
      one: 'इस महीने $n नोट',
      zero: 'इस महीने कोई नोट नहीं',
    );
    return '$_temp0';
  }

  @override
  String get measures => 'माप';

  @override
  String get measuresHint => 'गर्दन से पिंडली तक: सिर्फ़ बार नहीं, शरीर बदलते देखें।';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n माप',
      one: '$n माप',
      zero: 'कुछ दर्ज नहीं',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => 'अभी दर्ज नहीं';

  @override
  String get measureHistory => 'इतिहास';

  @override
  String get measureNeck => 'गर्दन';

  @override
  String get measureShoulders => 'कंधे';

  @override
  String get measureChest => 'छाती';

  @override
  String get measureArm => 'बाँह';

  @override
  String get measureForearm => 'अग्रबाहु';

  @override
  String get measureWaist => 'कमर';

  @override
  String get measureHips => 'कूल्हे';

  @override
  String get measureThigh => 'जांघ';

  @override
  String get measureCalf => 'पिंडली';

  @override
  String get measureBodyfat => 'बॉडी फ़ैट';

  @override
  String get timeline => 'टाइमलाइन';

  @override
  String get hidePhotos => 'फ़ोटो छुपाएँ';

  @override
  String get showPhotos => 'फ़ोटो दिखाएँ';

  @override
  String get timelineHint => 'वही पोज़, वही जगह, वही रोशनी। एक साल बाद आपको यक़ीन नहीं होगा।';

  @override
  String get timelineEmptyTitle => 'आपकी पहली फ़ोटो से गिनती शुरू होती है';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n फ़ोटो',
      one: '$n फ़ोटो',
      zero: 'कोई फ़ोटो नहीं',
    );
    return '$_temp0';
  }

  @override
  String get poseFront => 'सामने';

  @override
  String get poseSide => 'बगल';

  @override
  String get poseBack => 'पीछे';

  @override
  String get photoEvery => 'याद दिलाएँ';

  @override
  String photoEveryDays(int n) {
    return 'हर $n दिन';
  }

  @override
  String get photoEveryOff => 'कभी नहीं';

  @override
  String get timelineEvery => 'हर इतने में समूह';

  @override
  String get custom => 'कस्टम';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'अगली फ़ोटो $n दिन में',
      one: 'अगली फ़ोटो कल',
    );
    return '$_temp0';
  }

  @override
  String get photoDueNow => 'फ़ोटो का समय: आज ले लें';

  @override
  String get addTodayPhotos => 'आज की फ़ोटो जोड़ें';

  @override
  String posePhoto(String pose) {
    return '$pose फ़ोटो';
  }

  @override
  String get compare => 'तुलना';

  @override
  String get compareNeedTwo => 'आपकी अगली फ़ोटो यहाँ पहले और बाद दिखाएगी।';

  @override
  String dayNumber(int n) {
    return 'दिन $n';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन का अंतर',
      one: '$n दिन का अंतर',
      zero: 'एक ही दिन',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => 'यह दिन हटाएँ';

  @override
  String get deleteDayBody => 'इसकी फ़ोटो भी हमेशा के लिए चली जाएँगी।';

  @override
  String get timelinePhotos => 'फ़ोटो';

  @override
  String get timelineBody => 'मसल मैप';

  @override
  String get timelineBodyEmpty => 'एक सेशन दर्ज करें और आपका मसल मैप यहाँ भरने लगेगा, फ़ोटो की ज़रूरत नहीं।';

  @override
  String get timelineBodyHint => 'आपके अपने सेट से बना, कुछ अपलोड नहीं होता।';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n सेशन',
      one: '$n सेशन',
      zero: 'कोई सेशन नहीं',
    );
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => 'प्रगति फ़ोटो';

  @override
  String get notifPhotoChannelWhy => 'अगली प्रगति फ़ोटो का समय होने पर याद दिलाता है।';

  @override
  String get notifPhotoTitle => 'प्रगति फ़ोटो का समय';

  @override
  String notifPhotoBody(int n) {
    return 'पिछली के बाद $n दिन हो गए। वही पोज़, वही रोशनी।';
  }

  @override
  String get share => 'शेयर करें';

  @override
  String get sharePick => 'क्या दिखाना चाहते हैं?';

  @override
  String get shareStreak => 'स्ट्रीक और निरंतरता';

  @override
  String get shareBody => 'जिन मांसपेशियों पर काम हुआ';

  @override
  String get shareCompare => 'पहले और बाद';

  @override
  String get shareHint => 'कार्ड आपके फ़ोन पर बनता है। जब तक आप जगह न चुनें, कुछ बाहर नहीं जाता।';

  @override
  String get shareFailed => 'कार्ड नहीं बन पाया';

  @override
  String get shareWeekOf => 'पिछले 7 दिन';

  @override
  String get shareStreakLabel => 'दिन की स्ट्रीक';

  @override
  String get shareSessionsLabel => 'सेशन';

  @override
  String get shareVolumeLabel => 'वॉल्यूम';

  @override
  String get restForExercise => 'इस एक्सरसाइज़ का आराम';

  @override
  String get restUsingDefault => 'आपका डिफ़ॉल्ट';

  @override
  String get restCustom => 'सिर्फ़ इसके लिए';

  @override
  String get setType => 'सेट का प्रकार';

  @override
  String get setTypeNormal => 'सामान्य सेट';

  @override
  String get setTypeWarmup => 'वार्म-अप';

  @override
  String get setTypeDrop => 'ड्रॉप सेट';

  @override
  String get setTypeFailure => 'फ़ेलियर तक';

  @override
  String get addWarmup => 'वार्म-अप';

  @override
  String platesPerSide(String plates) {
    return 'हर तरफ़: $plates';
  }

  @override
  String get howTo => 'कैसे करें';

  @override
  String get similar => 'मिलती-जुलती';

  @override
  String get primaryLabel => 'मुख्य';

  @override
  String get secondaryLabel => 'सहायक';

  @override
  String get none => 'कोई नहीं';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n सेट', one: '$n सेट');
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return '$v उठाया';
  }

  @override
  String get weeklyPlan => 'मेरा हफ़्ता';

  @override
  String get yourRoutines => 'आपके रूटीन';

  @override
  String get noRoutines => 'अभी कोई रूटीन नहीं। एक बनाएँ और अपनी एक्सरसाइज़ जोड़ें।';

  @override
  String get newRoutine => 'नया रूटीन';

  @override
  String get routineName => 'रूटीन का नाम';

  @override
  String get schedule => 'शेड्यूल';

  @override
  String get addFromList => 'नीचे की सूची से एक्सरसाइज़ जोड़ें।';

  @override
  String get addExercises => 'एक्सरसाइज़ जोड़ें';

  @override
  String get deleteRoutine => 'यह रूटीन हटाएँ?';

  @override
  String exercisesWithCount(int n) {
    return 'एक्सरसाइज़ · $n';
  }

  @override
  String setDay(String day) {
    return '$day तय करें';
  }

  @override
  String get newRoutineName => 'नया रूटीन';

  @override
  String get dragToReorder => 'क्रम बदलने के लिए डॉट वाले हैंडल को खींचें, इसी क्रम में आप ट्रेनिंग करेंगे।';

  @override
  String reorderHandle(String name) {
    return '$name का क्रम बदलें';
  }

  @override
  String get removeFromRoutine => 'रूटीन से हटाएँ';

  @override
  String get dropExercise => 'यह एक्सरसाइज़ हटाएँ?';

  @override
  String dropExerciseBody(String name) {
    return '\"$name\" इस वर्कआउट से हट जाएगी। जो दर्ज है वह नहीं खोएगा।';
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
  String get drop => 'हटाएँ';

  @override
  String get resetData => 'मेरा सारा डेटा हटाएँ';

  @override
  String get resetTitle => 'सब कुछ हटाएँ?';

  @override
  String get resetBody =>
      'सेशन, रिकॉर्ड, रूटीन, नोट्स और प्रोफ़ाइल। यह वापस नहीं होगा: अगर बाद में चाहिए हो सकता है तो पहले बैकअप एक्सपोर्ट कर लें।';

  @override
  String get resetConfirm => 'सब हटाएँ';

  @override
  String get resetDone => 'सारा डेटा हटा दिया गया';

  @override
  String get support => 'सपोर्ट';

  @override
  String get reportBug => 'बग की रिपोर्ट करें';

  @override
  String get requestFeature => 'फ़ीचर माँगें';

  @override
  String get starOnGithub => 'GitHub पर स्टार दें';

  @override
  String get buyCoffee => 'मुझे कॉफ़ी पिलाएँ';

  @override
  String get cantOpenLink => 'लिंक नहीं खुल पाया';

  @override
  String get theme => 'थीम';

  @override
  String get darkTheme => 'डार्क';

  @override
  String get lightTheme => 'लाइट';

  @override
  String get amoledTheme => 'AMOLED ब्लैक';

  @override
  String get editDuration => 'वर्कआउट की अवधि';

  @override
  String get sessionName => 'वर्कआउट का नाम';

  @override
  String get nameWorkout => 'नाम दें';

  @override
  String get sessionNameHint => 'जैसे लेग्स, पुश, फ़ुल बॉडी';

  @override
  String get secondaryPickHint => 'उन बाकी मांसपेशियों पर टैप करें जिन पर यह एक्सरसाइज़ काम करती है।';

  @override
  String get languageLabel => 'भाषा';

  @override
  String get unitsLabel => 'इकाइयाँ';

  @override
  String get restTimer => 'आराम टाइमर';

  @override
  String get alarmBlockedTitle => 'नोटिफ़िकेशन बंद हैं';

  @override
  String get alarmBlockedBody => 'स्क्रीन लॉक होने पर आराम का अलार्म नहीं बजेगा';

  @override
  String get alarmBlockedAction => 'चालू करें';

  @override
  String get alarmSound => 'अलार्म की आवाज़';

  @override
  String get alarmDefaultName => 'डिफ़ॉल्ट';

  @override
  String get alarmSoundHint => 'अपनी आवाज़ लगाएँ, 15 सेकंड तक';

  @override
  String get alarmChoose => 'आवाज़ चुनें…';

  @override
  String get alarmPreview => 'मौजूदा आवाज़ चलाएँ';

  @override
  String get alarmReset => 'डिफ़ॉल्ट पर लौटें';

  @override
  String get alarmTooLong => 'वह आवाज़ 15 सेकंड से लंबी है';

  @override
  String get alarmInvalid => 'वह ऑडियो फ़ाइल नहीं पढ़ी जा सकी';

  @override
  String alarmChanged(String name) {
    return 'अलार्म की आवाज़ \"$name\" पर सेट';
  }

  @override
  String get alarmChangedDefault => 'डिफ़ॉल्ट आवाज़ पर वापस';

  @override
  String get addActivityWidget => 'एक्टिविटी विजेट जोड़ें';

  @override
  String get addStatsWidget => 'आँकड़ों का विजेट जोड़ें';

  @override
  String get pinUnsupported => 'इसे अपने लॉन्चर के विजेट मेन्यू से जोड़ें';

  @override
  String get background => 'बैकग्राउंड';

  @override
  String get bgNone => 'कोई नहीं';

  @override
  String get bgDots => 'बिंदु';

  @override
  String get bgGrid => 'ग्रिड';

  @override
  String get exportCsv => 'वर्कआउट एक्सपोर्ट करें (CSV)';

  @override
  String get exportBackup => 'बैकअप एक्सपोर्ट करें (ZIP)';

  @override
  String get importBackup => 'बैकअप इंपोर्ट करें';

  @override
  String get importHint =>
      'StrideLift से एक्सपोर्ट किया गया .zip (या पुराना .json) बैकअप चुनें। इससे आपका मौजूदा डेटा, मीडिया समेत, बदल जाएगा।';

  @override
  String get import => 'इंपोर्ट करें';

  @override
  String get chooseFile => 'फ़ाइल चुनें';

  @override
  String get importFromApp => 'दूसरे ऐप से इंपोर्ट करें';

  @override
  String get importUnknownFormat => 'उस फ़ाइल में तारीख़, एक्सरसाइज़, रेप्स और वज़न के कॉलम चाहिए';

  @override
  String get importZipNoWeights => 'उस zip में वज़न की कोई फ़ाइल नहीं है';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n वज़न इंपोर्ट हुए',
      one: '$n वज़न इंपोर्ट हुआ',
    );
    return '$_temp0';
  }

  @override
  String get importReadFailed => 'वह फ़ाइल नहीं पढ़ी जा सकी';

  @override
  String get importUnitTitle => 'उस फ़ाइल में कौन-सी इकाई है?';

  @override
  String get importUnitBody => 'यह एक्सपोर्ट नहीं बताता कि वज़न किस इकाई में हैं।';

  @override
  String get importNothing => 'इंपोर्ट करने को कुछ नया नहीं';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n सेशन इंपोर्ट हुए',
      one: '$n सेशन इंपोर्ट हुआ',
    );
    return '$_temp0';
  }

  @override
  String get aboutGymmane => 'StrideLift के बारे में';

  @override
  String get yourProfile => 'आपकी प्रोफ़ाइल';

  @override
  String get autofills => 'कैलकुलेटर अपने-आप भरता है';

  @override
  String get onbUnitsWhy => 'वज़न, माप और दूरी के लिए। सेटिंग्स में कभी भी बदल सकते हैं।';

  @override
  String get nameLabel => 'नाम';

  @override
  String get sexLabel => 'लिंग';

  @override
  String get macroProtein => 'प्रोटीन';

  @override
  String get macroCarbs => 'कार्ब्स';

  @override
  String get macroFat => 'फ़ैट';

  @override
  String get male => 'पुरुष';

  @override
  String get female => 'महिला';

  @override
  String get ageLabel => 'उम्र';

  @override
  String get birthDate => 'जन्म तारीख़';

  @override
  String get heightLabel => 'लंबाई';

  @override
  String get weightLabel => 'वज़न';

  @override
  String get weeklyGoal => 'साप्ताहिक लक्ष्य';

  @override
  String get activityLabel => 'एक्टिविटी';

  @override
  String get addPhoto => 'फ़ोटो जोड़ें';

  @override
  String get removePhoto => 'फ़ोटो हटाएँ';

  @override
  String get takePhoto => 'फ़ोटो लें';

  @override
  String get chooseGallery => 'गैलरी से चुनें';

  @override
  String get backupImported => 'बैकअप इंपोर्ट हुआ';

  @override
  String get backupFailed => 'वह बैकअप नहीं पढ़ा जा सका';

  @override
  String get nothingToExport => 'अभी एक्सपोर्ट करने को कुछ नहीं: पहले एक सेशन दर्ज करें';

  @override
  String calculatorsCount(int n) {
    return 'आपकी ट्रेनिंग के लिए $n कैलकुलेटर';
  }

  @override
  String get result => 'नतीजा';

  @override
  String get weightLifted => 'उठाया गया वज़न';

  @override
  String get repsPerformed => 'किए गए रेप्स';

  @override
  String get neck => 'गर्दन';

  @override
  String get waist => 'कमर';

  @override
  String get hip => 'कूल्हा (महिलाओं के लिए)';

  @override
  String get targetWeight => 'लक्ष्य वज़न';

  @override
  String get workingWeight => 'वर्किंग वज़न';

  @override
  String get activityLevel => 'एक्टिविटी स्तर';

  @override
  String get barWeight => 'बार का वज़न';

  @override
  String get perSide => 'हर तरफ़';

  @override
  String get justTheBar => 'सिर्फ़ बार।';

  @override
  String perSideCount(int n) {
    return '× $n हर तरफ़';
  }

  @override
  String get toolNameRm => '1RM';

  @override
  String get toolNameBmi => 'BMI';

  @override
  String get toolNameCal => 'कैलोरी';

  @override
  String get toolNameBf => 'बॉडी फ़ैट';

  @override
  String get toolNamePlate => 'प्लेट्स';

  @override
  String get toolNameWarmup => 'वार्म-अप';

  @override
  String get toolTitleRm => '1RM कैलकुलेटर';

  @override
  String get toolTitleBmi => 'BMI कैलकुलेटर';

  @override
  String get toolTitleCal => 'कैलोरी और मैक्रोज़';

  @override
  String get toolTitleBf => 'बॉडी फ़ैट %';

  @override
  String get toolTitlePlate => 'प्लेट कैलकुलेटर';

  @override
  String get toolTitleWarmup => 'वार्म-अप सेट';

  @override
  String get toolHintRm => 'अनुमानित 1-रेप मैक्स (Epley फ़ॉर्मूला)';

  @override
  String get toolHintCal => 'अनुमानित रोज़ का मेंटेनेंस';

  @override
  String get toolHintBf => 'US Navy तरीक़े से अनुमान';

  @override
  String get toolHintPlate => 'बारबेल का कुल वज़न';

  @override
  String get toolHintWarmup => 'वर्किंग वज़न का लक्ष्य';

  @override
  String get toolDescRm => 'अनुमानित वन-रेप मैक्स';

  @override
  String get toolDescBmi => 'बॉडी मास इंडेक्स';

  @override
  String get toolDescCal => 'कैलोरी और मैक्रोज़';

  @override
  String get toolDescBf => 'बॉडी फ़ैट प्रतिशत';

  @override
  String get toolDescPlate => 'बारबेल प्लेट कैलकुलेटर';

  @override
  String get toolDescWarmup => 'धीरे-धीरे बढ़ते सेट';

  @override
  String get bmiUnderweight => 'कम वज़न';

  @override
  String get bmiNormal => 'सामान्य';

  @override
  String get bmiOverweight => 'ज़्यादा वज़न';

  @override
  String get bmiObese => 'मोटापा';

  @override
  String get actSedentary => 'बैठे रहने वाला';

  @override
  String get actLight => 'हल्का';

  @override
  String get actActive => 'सक्रिय';

  @override
  String get actModerate => 'मध्यम';

  @override
  String get actSedentaryHint => 'बैठकर काम और ट्रेनिंग बहुत कम या बिल्कुल नहीं';

  @override
  String get actLightHint => 'आप हफ़्ते में 1 या 2 दिन ट्रेनिंग करते हैं';

  @override
  String get actModerateHint => 'आप हफ़्ते में 3 से 5 दिन ट्रेनिंग करते हैं';

  @override
  String get actActiveHint => 'आप हफ़्ते में 6 या 7 दिन ट्रेनिंग करते हैं या मेहनत वाला काम करते हैं';

  @override
  String activityFromWorkouts(String level) {
    return 'आपके वर्कआउट के हिसाब से: $level';
  }

  @override
  String get activityUse => 'चुनें';

  @override
  String get muscleChest => 'छाती';

  @override
  String get muscleBack => 'पीठ';

  @override
  String get muscleLowerBack => 'निचली पीठ';

  @override
  String get muscleShoulders => 'कंधे';

  @override
  String get muscleBiceps => 'बाइसेप्स';

  @override
  String get muscleTriceps => 'ट्राइसेप्स';

  @override
  String get muscleForearm => 'अग्रबाहु';

  @override
  String get muscleTrapezius => 'ऊपरी पीठ';

  @override
  String get muscleAbdomen => 'एब्स';

  @override
  String get muscleObliques => 'साइड एब्स';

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
  String get muscleQuads => 'क्वाड्स';

  @override
  String get muscleHamstrings => 'हैमस्ट्रिंग';

  @override
  String get muscleGlutes => 'ग्लूट्स';

  @override
  String get muscleCalves => 'पिंडलियाँ';

  @override
  String get mgChest => 'छाती';

  @override
  String get mgBack => 'पीठ';

  @override
  String get mgLegs => 'पैर';

  @override
  String get mgShoulders => 'कंधे';

  @override
  String get mgArms => 'बाँहें';

  @override
  String get mgCore => 'कोर';

  @override
  String get equipBarbell => 'बारबेल';

  @override
  String get equipDumbbell => 'डम्बल';

  @override
  String get equipCable => 'केबल';

  @override
  String get equipMachine => 'मशीन';

  @override
  String get equipBodyweight => 'बॉडीवेट';

  @override
  String get equipWeighted => 'वज़न के साथ';

  @override
  String get equipBand => 'बैंड';

  @override
  String get equipKettlebell => 'केटलबेल';

  @override
  String get equipRings => 'रिंग्स';

  @override
  String get equipOther => 'अन्य';

  @override
  String get diffBeginner => 'शुरुआती';

  @override
  String get diffAdvanced => 'एडवांस्ड';

  @override
  String get diffIntermediate => 'मध्यम';

  @override
  String get about => 'बारे में';

  @override
  String version(String v) {
    return 'वर्ज़न $v';
  }

  @override
  String get freeForever => 'हमेशा मुफ़्त';

  @override
  String get freeForeverWhy => 'न सब्सक्रिप्शन, न विज्ञापन, कुछ भी पेवॉल के पीछे बंद नहीं।';

  @override
  String get fullyOffline => 'शुरू से प्राइवेट';

  @override
  String get fullyOfflineWhy =>
      'न कोई अकाउंट, न हमारा कोई सर्वर। अपने Google Drive पर बैकअप चालू न करें तो आपका डेटा इसी फ़ोन पर रहता है।';

  @override
  String get yoursToTake => 'आपका डेटा आपका है';

  @override
  String get yoursToTakeWhy => 'जब चाहें CSV में एक्सपोर्ट करें, और एक टैप में सब हटा दें।';

  @override
  String get whatsInside => 'अंदर क्या है';

  @override
  String exercisesInside(int n) {
    return '$n एक्सरसाइज़';
  }

  @override
  String get exercisesInsideWhy => 'हर एक के साथ एनिमेशन और क़दम-दर-क़दम निर्देश।';

  @override
  String get calculatorsInside => '10 कैलकुलेटर';

  @override
  String get calculatorsInsideWhy =>
      '1RM, प्लेट्स, BMI, कैलोरी, बॉडी फ़ैट, FFMI, वार्म-अप, RPE लोड, और DOTS व Wilks स्ट्रेंथ स्कोर, सब प्रकाशित फ़ॉर्मूलों के साथ।';

  @override
  String get mathInside => 'ईमानदार हिसाब';

  @override
  String get mathInsideWhy =>
      'वॉल्यूम, रिकॉर्ड और स्ट्रीक आपके अपने सेट से आते हैं। यहाँ कुछ भी सिर्फ़ सजावट नहीं।';

  @override
  String get aboutToolsTitle => 'कैलकुलेटर';

  @override
  String get aboutToolsWhy => '1RM, प्लेट, कैलोरी और भी बहुत कुछ, हर एक अपने फ़ॉर्मूले के साथ।';

  @override
  String get aboutContact => 'संपर्क और मदद';

  @override
  String get writeToMe => 'मुझे लिखें';

  @override
  String get streakCaps => 'स्ट्रीक';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'दिन', one: 'दिन');
    return '$_temp0';
  }

  @override
  String get reset => 'रीसेट';

  @override
  String get welcomeKicker => 'स्वागत है';

  @override
  String get welcomeBlurb =>
      'वेट ट्रेनिंग, दौड़, खाना, नींद और मूड, सब एक जगह। आपका डेटा आपके फ़ोन पर रहता है, और कोई पैसा नहीं लगता।';

  @override
  String get welcomeStart => 'शुरू करें';

  @override
  String onbStep(int i, int n) {
    return 'चरण $i / $n';
  }

  @override
  String get onbNameTitle => 'आपको क्या कहकर बुलाएँ?';

  @override
  String get onbNameHint => 'आपका नाम';

  @override
  String get onbPhotoAdd => 'फ़ोटो जोड़ें';

  @override
  String get onbPhotoChange => 'फ़ोटो बदलें';

  @override
  String get onbPhotoTitle => 'अपनी प्रोफ़ाइल को चेहरा दें';

  @override
  String get onbPhotoWhy =>
      'ज़रूरी नहीं। यह आपके फ़ोन और आपके अपने बैकअप में रहती है। प्रोफ़ाइल से कभी भी बदल सकते हैं।';

  @override
  String get onbPhotoLater => 'बाद में';

  @override
  String get onbNameWhy => 'सिर्फ़ आपको नमस्ते कहने के लिए। यह आपके फ़ोन और आपके अपने बैकअप में रहता है।';

  @override
  String get onbBodyTitle => 'कुछ आँकड़े';

  @override
  String get onbBodyWhy => 'ये कैलकुलेटर में काम आते हैं। सेटिंग्स में कभी भी बदल सकते हैं।';

  @override
  String get onbGoalTitle => 'कितनी बार ट्रेनिंग करते हैं?';

  @override
  String get onbGoalWhy => 'आपके साप्ताहिक लक्ष्य की रिंग तय करता है। ईमानदार रहें, महत्वाकांक्षी नहीं।';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'हफ़्ते में $n सेशन',
      one: 'हफ़्ते में $n सेशन',
    );
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => 'किलो या पाउंड?';

  @override
  String get next => 'आगे';

  @override
  String get back => 'वापस';

  @override
  String get skip2 => 'छोड़ें';

  @override
  String get madeWithLoveBy => 'प्यार से बनाया';

  @override
  String get sourceCode => 'सोर्स कोड';

  @override
  String get suggested => 'सुझाए गए';

  @override
  String get results => 'नतीजे';

  @override
  String get noMatches => 'इस खोज से कोई एक्सरसाइज़ मेल नहीं खाती।';

  @override
  String get tapToEdit => 'एंट्री ठीक करने के लिए पेंसिल पर, हटाने के लिए डिब्बे पर टैप करें।';

  @override
  String get editEntry => 'बदलें';

  @override
  String get editEntryHint => 'किसी भी सेट के रेप्स या वज़न ठीक करें।';

  @override
  String get removeSet => 'सेट हटाएँ';

  @override
  String get continueWorkout => 'जारी रखें';

  @override
  String get continueWorkoutBody =>
      'वर्कआउट फिर से जारी हो जाएगा, पहले से टिक किए सेट के साथ। दोबारा ख़त्म करने पर यह अपने मूल दिन पर सेव होगा।';

  @override
  String get addBodyWidget => 'मसल मैप विजेट जोड़ें';

  @override
  String get repsOnly => 'सिर्फ़ रेप्स';

  @override
  String get repsOnlyHint => 'इस एक्सरसाइज़ को बिना वज़न दर्ज करें।';

  @override
  String get eachSide => 'हर तरफ़';

  @override
  String get eachSideHint => 'टाइमर हर तरफ़ एक बार चलता है और दोनों के बाद आराम शुरू होता है।';

  @override
  String get useDefaultArt => 'डिफ़ॉल्ट चित्र पर लौटें';

  @override
  String daysShort(int n) {
    return '$nदि';
  }

  @override
  String get focusCard => 'आज का फ़ोकस';

  @override
  String get autoAdvance => 'अपने-आप आगे बढ़ें';

  @override
  String get keepScreenOn => 'ट्रेनिंग के दौरान स्क्रीन चालू रखें';

  @override
  String get hrStrapSetting => 'हार्ट रेट मॉनिटर';

  @override
  String get hrStrapHint => 'ऐसा स्ट्रैप या घड़ी जो Bluetooth से आपका हार्ट रेट भेजती है';

  @override
  String get hrStrapConnect => 'जोड़ें';

  @override
  String get hrStrapForgetTitle => 'यह मॉनिटर भूल जाएँ?';

  @override
  String get hrStrapForgetBody => 'StrideLift वर्कआउट के दौरान इसका हार्ट रेट पढ़ना बंद कर देगा।';

  @override
  String get hrStrapForget => 'भूल जाएँ';

  @override
  String get lockWorkout => 'स्क्रीन लॉक करें';

  @override
  String get unlockWorkout => 'अनलॉक करें';

  @override
  String get holdToUnlock => 'अनलॉक करने के लिए दबाकर रखें';

  @override
  String get liveChannel => 'चल रहा वर्कआउट';

  @override
  String get liveChannelWhy => 'ट्रेनिंग के दौरान मौजूदा एक्सरसाइज़, सेट और आराम टाइमर दिखाता है';

  @override
  String liveSet(int n, int total) {
    return 'सेट $n / $total';
  }

  @override
  String get liveResting => 'आराम';

  @override
  String get liveAllDone => 'सभी सेट पूरे';

  @override
  String get autoAdvanceHint => 'आख़िरी सेट के बाद आगे बढ़ता है';

  @override
  String get placePlates => 'प्लेट्स और बार';

  @override
  String get platesAll => 'सब उपलब्ध';

  @override
  String platesOwned(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n साइज़', one: '$n साइज़');
    return '$_temp0';
  }

  @override
  String get platePairs => 'जोड़ी';

  @override
  String plateAchievable(String w) {
    return 'सबसे क़रीब जो लगा सकते हैं: $w';
  }

  @override
  String get autoWarmup => 'वार्म-अप सेट से शुरू करें';

  @override
  String get autoWarmupHint => 'वर्कआउट खुलते ही बढ़ते सेट जोड़ देता है।';

  @override
  String get trainReminder => 'ट्रेनिंग रिमाइंडर';

  @override
  String get trainReminderHint => 'इस समय एक याद, सिर्फ़ उन दिनों जब आपका रूटीन तय है।';

  @override
  String get reminderExactTime => 'सटीक समय';

  @override
  String get toastSoundSetting => 'सूचना की आवाज़';

  @override
  String get toastSoundHint => 'हर सूचना के साथ एक हल्की घंटी';

  @override
  String get notifTrainChannel => 'ट्रेनिंग रिमाइंडर';

  @override
  String get notifTrainChannelWhy => 'तय किए दिनों पर ट्रेनिंग की याद।';

  @override
  String get notifTrainTitle => 'ट्रेनिंग का समय';

  @override
  String get notifTrainBody => 'आपका रूटीन इंतज़ार कर रहा है।';

  @override
  String get planIntro => 'सिर्फ़ इस सूची की एक्सरसाइज़ से मेरे लिए एक ट्रेनिंग रूटीन बनाएँ।';

  @override
  String get planFormat => 'सिर्फ़ JSON में जवाब दें, इस रूप में:';

  @override
  String get planNothing => 'उस फ़ाइल की कोई एक्सरसाइज़ आपकी लाइब्रेरी से मेल नहीं खाती';

  @override
  String get planFailed => 'वह फ़ाइल ऐसा रूटीन नहीं जिसे हम पढ़ सकें';

  @override
  String get routineGroup => 'समूह';

  @override
  String get newGroup => 'नया समूह';

  @override
  String get noGroup => 'कोई समूह नहीं';

  @override
  String get groupNameHint => 'पुश / पुल / लेग्स, 5×5…';

  @override
  String get filters => 'फ़िल्टर';

  @override
  String get setsPlannedHint => 'हर एक के कितने सेट चाहिए, चुनें। वर्कआउट उन्हें तैयार रखकर खुलेगा।';

  @override
  String get nextTime => 'अगली बार';

  @override
  String get nextHold => 'वही वज़न जब तक हर रेप पूरा न हो';

  @override
  String get bgPhoto => 'आपकी फ़ोटो';

  @override
  String get bgPhotoPick => 'फ़ोटो चुनें';

  @override
  String get bgPhotoChange => 'फ़ोटो बदलें';

  @override
  String get bgPhotoRemove => 'फ़ोटो हटाएँ';

  @override
  String get bgDim => 'कितना गहरा';

  @override
  String get dimSoft => 'हल्का';

  @override
  String get dimMedium => 'मध्यम';

  @override
  String get dimStrong => 'गहरा';

  @override
  String get bgPhotoHint => 'यह सबके पीछे रहती है, धुंधली ताकि ऐप पढ़ने लायक़ रहे।';

  @override
  String get reminderSmart => 'स्मार्ट';

  @override
  String get reminderFixed => 'तय समय';

  @override
  String get reminderSmartHint =>
      'उन दिनों और समय का इस्तेमाल करता है जब आप सच में ट्रेनिंग करते हैं, और जिस दिन ट्रेनिंग हो चुकी हो उस दिन चुप रहता है।';

  @override
  String get reminderSmartEmpty => 'कुछ और सेशन दर्ज करें और यह आपके दिन सीख लेगा।';

  @override
  String habitFocus(String day) {
    return 'जो आप आमतौर पर $day को ट्रेन करते हैं';
  }

  @override
  String get duplicateRoutine => 'रूटीन की कॉपी बनाएँ';

  @override
  String copySuffix(String name) {
    return '$name (कॉपी)';
  }

  @override
  String get saveAsRoutine => 'रूटीन के रूप में सेव करें';

  @override
  String get savedAsRoutine => 'रूटीन के रूप में सेव हुआ';

  @override
  String get templates => 'तैयार प्लान';

  @override
  String get templatesHint => 'क्लासिक प्रोग्राम, आपकी अपनी लाइब्रेरी से बने। बाद में कुछ भी बदल सकते हैं।';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रूटीन जोड़े गए',
      one: '$n रूटीन जोड़ा गया',
    );
    return '$_temp0';
  }

  @override
  String get tplFullbody => 'हफ़्ते में तीन फ़ुल-बॉडी दिन। शुरुआत के लिए यही।';

  @override
  String get tplPpl => 'पुश, पुल और लेग्स। हफ़्ते में तीन या छह दिन।';

  @override
  String get tplArnold => 'छाती और पीठ, कंधे और बाँहें, पैर। क्लासिक छह दिन का स्प्लिट।';

  @override
  String get tplUpperlower => 'ऊपरी और निचला शरीर, हफ़्ते में चार दिन।';

  @override
  String get tplStronglifts => 'दो वर्कआउट, पाँच के पाँच सेट, बारी-बारी से।';

  @override
  String get tplStartingstrength => 'हर सेशन में स्क्वाट, दो वर्कआउट बारी-बारी से।';

  @override
  String get tplHome => 'सिर्फ़ लटकने के लिए एक बार और फ़र्श।';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n दिन', one: '$n दिन');
    return '$_temp0';
  }

  @override
  String get logRpe => 'मेहनत दर्ज करें (RPE)';

  @override
  String get rpeHint => '10 यानी कुछ बाक़ी नहीं, 8 यानी दो रेप बचे थे।';

  @override
  String get superset => 'सुपरसेट';

  @override
  String get supersetLink => 'अगली के साथ सुपरसेट';

  @override
  String get supersetUnlink => 'सुपरसेट हटाएँ';

  @override
  String get supersetHint => 'जुड़ी एक्सरसाइज़ के बीच आराम नहीं, सीधे अगली पर।';

  @override
  String get jumpSet => 'जंप सेट';

  @override
  String get jumpSetHint => 'हर जुड़ी हुई एक्सरसाइज़ के बाद भी आराम करें, फिर अगली पर जाएँ।';

  @override
  String get jumpSetLink => 'जंप सेट बनाएँ';

  @override
  String get aiRoutine => 'AI के साथ रूटीन';

  @override
  String get aiIntro =>
      'StrideLift कभी किसी AI से बात नहीं करता। आप अपनी एक्सरसाइज़ सूची बाहर ले जाते हैं, जो असिस्टेंट आप पहले से इस्तेमाल करते हैं उसमें पेस्ट करते हैं, और उसका जवाब वापस लाते हैं।';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n नाम आपकी लाइब्रेरी में नहीं थे',
      one: '$n नाम आपकी लाइब्रेरी में नहीं था',
    );
    return '$_temp0';
  }

  @override
  String get importApps => 'यह किन ऐप्स को पढ़ता है';

  @override
  String get importOtherCsv => 'तारीख़, एक्सरसाइज़, रेप्स और वज़न वाली कोई भी CSV';

  @override
  String get importAppsHint =>
      'आपके वर्कआउट पहले से मौजूद डेटा में जुड़ते हैं। कुछ बदला नहीं जाता, और पहले इंपोर्ट हो चुके वर्कआउट छोड़ दिए जाते हैं।';

  @override
  String get importAskApp => 'कोई और ऐप चाहिए? माँग लें';

  @override
  String get awardFirstStepName => 'पहला क़दम';

  @override
  String get awardFirstStepLine => 'StrideLift में स्वागत है। यह हमारी तरफ़ से।';

  @override
  String get awardFirstWorkoutName => 'पहला वर्कआउट';

  @override
  String get awardFirstWorkoutLine => 'पहला दर्ज हो गया। वही सबसे मुश्किल होता है।';

  @override
  String get awardFirstRoutineName => 'पहला रूटीन';

  @override
  String get awardFirstRoutineLine => 'अब आपके पास लौटने के लिए एक प्लान है।';

  @override
  String get awardFirstRecordName => 'पहला रिकॉर्ड';

  @override
  String get awardFirstRecordLine => 'आपने किसी एक्सरसाइज़ में अपना सबसे अच्छा लिफ़्ट तोड़ा।';

  @override
  String get awardStreak3Name => 'लगातार तीन';

  @override
  String get awardStreak3Line => 'लगातार तीन दिन। ऐसे ही शुरुआत होती है।';

  @override
  String get awardTonne1Name => 'एक टन';

  @override
  String get awardTonne1Line => 'आपके सेट में मिलाकर एक हज़ार किलो उठाया।';

  @override
  String get awardSets100Name => 'सौ सेट';

  @override
  String get awardSets100Line => 'सौ सेट पूरे, एक-एक करके।';

  @override
  String get awardHours10Name => 'दस घंटे';

  @override
  String get awardHours10Line => 'घड़ी पर दस घंटे की ट्रेनिंग।';

  @override
  String get awardWorkouts50Name => 'पचास वर्कआउट';

  @override
  String get awardWorkouts50Line => 'पचास सेशन पीछे छोड़ दिए।';

  @override
  String get awardHours50Name => 'पचास घंटे';

  @override
  String get awardHours50Line => 'जिम के अंदर पचास घंटे।';

  @override
  String get awardsTitle => 'मेडल';

  @override
  String get yearTitle => 'आपका साल';

  @override
  String get yearBestMonth => 'सबसे अच्छा महीना';

  @override
  String get yearMonths => 'महीने';

  @override
  String get awardSpinHint => 'मेडल घुमाने के लिए खींचें';

  @override
  String get awardUnlocked => 'नई उपलब्धि मिली';

  @override
  String get medalNotYet => 'Not yet';

  @override
  String medalNotYetOf(String name) {
    return '$name, not yet';
  }

  @override
  String get awardNice => 'शानदार!';

  @override
  String get awardSaveImage => 'इमेज सेव करें';

  @override
  String get awardSaved => 'गैलरी में सेव हुआ';

  @override
  String get awardStreak7Name => 'सात दिन';

  @override
  String get awardStreak7Line => 'एक भी दिन छोड़े बिना पूरा हफ़्ता।';

  @override
  String get awardStreak30Name => 'तीस दिन';

  @override
  String get awardStreak30Line => 'लगातार एक महीना। अब यह आदत है।';

  @override
  String get awardWorkouts100Name => 'सौ वर्कआउट';

  @override
  String get awardWorkouts100Line => 'सौ सेशन दर्ज, शुरू से आख़िर तक।';

  @override
  String get awardTonnes100Name => 'सौ टन';

  @override
  String get awardTonnes100Line => 'आपने जो कुछ उठाया, सब मिलाकर 1,00,000 किलो।';

  @override
  String get awardSets1000Name => 'हज़ार सेट';

  @override
  String get awardSets1000Line => 'एक-एक सेट करके, पूरे हज़ार।';

  @override
  String get profile => 'प्रोफ़ाइल';

  @override
  String get editProfile => 'प्रोफ़ाइल बदलें';

  @override
  String get pickBadge => 'बैज';

  @override
  String get statWorkouts => 'वर्कआउट';

  @override
  String get statTrained => 'ट्रेनिंग';

  @override
  String get statSets => 'सेट';

  @override
  String get statLifted => 'उठाया';

  @override
  String get statStreak => 'स्ट्रीक';

  @override
  String get statDays => 'दिन';

  @override
  String get unitHours => 'घं';

  @override
  String get unitTonnes => 'tonnes';

  @override
  String get unitDays => 'दिन';

  @override
  String get snapshots => 'फ़ोटो';

  @override
  String get snapNow => 'एक लें';

  @override
  String get addCover => 'कवर जोड़ें';

  @override
  String get addTodayWidget => 'आज हुआ या नहीं';

  @override
  String get photosCard => 'आपकी फ़ोटो';

  @override
  String get handleLabel => 'यूज़रनेम';

  @override
  String get setupTitle => 'ये भरें और बाक़ी पेज अपने-आप भर जाएगा';

  @override
  String get setupHint => 'यहाँ का हर आँकड़ा आपकी दर्ज की गई चीज़ों से आता है। कुछ भी कहीं नहीं भेजा जाता।';

  @override
  String get setupWorkout => 'अपना पहला वर्कआउट दर्ज करें';

  @override
  String get setupWeight => 'अपना वज़न लिखें';

  @override
  String get setupMeasures => 'अपने माप लें';

  @override
  String get setupPhoto => 'अपनी पहली प्रगति फ़ोटो लें';

  @override
  String get progressTitle => 'प्रगति';

  @override
  String get tileVolume30 => 'उठाया · 30 दिन';

  @override
  String get tileAddWeight => 'अपना जोड़ें';

  @override
  String get heatToneTitle => 'हीट का रंग';

  @override
  String get heatToneHint => 'सिर्फ़ ग्रिड और शरीर का रंग बदलता है।';

  @override
  String get thisWeekTitle => 'इस हफ़्ते';

  @override
  String get momentsEmptyTitle => 'अभी यहाँ कुछ नहीं';

  @override
  String get deletePhotoTitle => 'यह फ़ोटो हटाएँ?';

  @override
  String get deletePhotoBody => 'यह हमेशा के लिए चली जाएगी।';

  @override
  String get awardsEarned => 'मिले';

  @override
  String get awardsLocked => 'बंद';

  @override
  String get awardStreak100Name => 'सौ दिन';

  @override
  String get awardWorkouts10Name => 'दस वर्कआउट';

  @override
  String get awardWorkouts10Line => 'पहले दस ही तय करते हैं।';

  @override
  String get awardWorkouts365Name => 'तीन सौ पैंसठ';

  @override
  String get awardWorkouts365Line => 'साल के हर दिन के बराबर एक वर्कआउट, एक-एक करके दर्ज।';

  @override
  String get awardFood1Name => 'पहला निवाला';

  @override
  String get awardFood1Line => 'आपका पहला भोजन दर्ज हुआ।';

  @override
  String get awardFood7Name => 'थाली पर एक हफ़्ता';

  @override
  String get awardFood7Line => 'सात अलग दिन खाना दर्ज किया।';

  @override
  String get awardWater30Name => 'भरपूर पानी';

  @override
  String get awardWater30Line => 'तीस अलग दिन पानी दर्ज किया।';

  @override
  String get awardFood30Name => 'रसोई की आदत';

  @override
  String get awardFood30Line => 'तीस अलग दिन खाना दर्ज किया।';

  @override
  String get awardFood100Name => 'खान-पान के रखवाले';

  @override
  String get awardFood100Line => 'सौ दिन का भोजन दर्ज।';

  @override
  String get awardKm5Name => 'पहला 5K';

  @override
  String get awardKm5Line => 'कुल पाँच किलोमीटर कार्डियो।';

  @override
  String get awardKm21Name => 'हाफ़ मैराथन';

  @override
  String get awardKm21Line => 'कुल इक्कीस किलोमीटर पूरे।';

  @override
  String get awardKm42Name => 'मैराथन';

  @override
  String get awardKm42Line => 'थोड़ा-थोड़ा करके पूरी मैराथन जितनी दूरी।';

  @override
  String get awardKm100Name => 'पूरे सौ';

  @override
  String get awardKm100Line => 'सौ किलोमीटर पीछे छूट गए।';

  @override
  String get awardKm250Name => 'लंबा सफ़र';

  @override
  String get awardKm250Line => 'दो सौ पचास किलोमीटर पूरे।';

  @override
  String get awardStreak365Name => 'पूरा एक साल';

  @override
  String get awardStreak365Line => '365 दिन की स्ट्रीक। यहाँ कम ही लोग पहुँचते हैं।';

  @override
  String get awardWorkouts500Name => 'पाँच सौ';

  @override
  String get awardWorkouts500Line => 'पाँच सौ वर्कआउट दर्ज।';

  @override
  String get awardWorkouts1000Name => 'हज़ार का आँकड़ा';

  @override
  String get awardWorkouts1000Line => 'एक हज़ार वर्कआउट। ट्रेनिंग से भरी ज़िंदगी।';

  @override
  String get awardTonnes1000Name => 'एक हज़ार टन';

  @override
  String get awardTonnes1000Line => 'आपके सेट में कुल दस लाख किलो उठाया।';

  @override
  String get awardHours500Name => 'पाँच सौ घंटे';

  @override
  String get awardHours500Line => 'घड़ी पर पाँच सौ घंटे की ट्रेनिंग।';

  @override
  String get awardRecords100Name => 'रिकॉर्ड के शिकारी';

  @override
  String get awardRecords100Line => 'सौ पर्सनल रिकॉर्ड टूटे।';

  @override
  String get awardHeavyDayName => 'भारी दिन';

  @override
  String get awardHeavyDayLine => 'एक ही वर्कआउट में दस टन उठाया।';

  @override
  String get awardEarlyBirdName => 'सवेरे के पंछी';

  @override
  String get awardEarlyBirdLine => 'पच्चीस वर्कआउट सुबह 7 बजे से पहले शुरू किए।';

  @override
  String get awardExercises75Name => 'खोजी';

  @override
  String get awardExercises75Line => 'पचहत्तर अलग एक्सरसाइज़ कीं।';

  @override
  String get awardSets10000Name => 'दस हज़ार';

  @override
  String get awardSets10000Line => 'दस हज़ार सेट पूरे, एक-एक करके।';

  @override
  String get awardWinterName => 'सर्दी स्पेशल';

  @override
  String get awardWinterLine => '20 दिसंबर से 6 जनवरी के बीच पाँच वर्कआउट। सिर्फ़ सर्दियों भर।';

  @override
  String get awardFirstRunName => 'पहले क़दम';

  @override
  String get awardFirstRunLine => 'अपनी पहली दौड़ दर्ज करें।';

  @override
  String get awardFirstSportName => 'खेल शुरू';

  @override
  String get awardFirstSportLine => 'अपना पहला खेल, तैराकी या साइकिलिंग दर्ज करें।';

  @override
  String get awardWeekGoal1Name => 'लक्ष्य वाला हफ़्ता';

  @override
  String get awardWeekGoal1Line => 'अपना हफ़्ते का लक्ष्य एक बार पूरा करें।';

  @override
  String get awardWeekGoal4Name => 'चार अच्छे हफ़्ते';

  @override
  String get awardWeekGoal4Line => '4 हफ़्तों में हफ़्ते का लक्ष्य पूरा करें।';

  @override
  String get awardWeekGoal12Name => 'मेहनत का मौसम';

  @override
  String get awardWeekGoal12Line => '12 हफ़्तों में हफ़्ते का लक्ष्य पूरा करें।';

  @override
  String get awardWeekGoal52Name => 'लक्ष्यों भरा साल';

  @override
  String get awardWeekGoal52Line => '52 हफ़्तों में हफ़्ते का लक्ष्य पूरा करें।';

  @override
  String get awardRestWeek1Name => 'सही संतुलन';

  @override
  String get awardRestWeek1Line => 'एक हफ़्ता जिसमें लक्ष्य पूरा हुआ और कम से कम एक आराम का दिन रहा।';

  @override
  String get awardRestWeek12Name => 'आराम भी ट्रेनिंग है';

  @override
  String get awardRestWeek12Line => '12 हफ़्ते जिनमें लक्ष्य पूरा हुआ और कम से कम एक आराम का दिन रहा।';

  @override
  String get awardRecords10Name => 'और भी मज़बूत';

  @override
  String get awardRecords10Line => 'अपने ही रिकॉर्ड 10 बार तोड़ें।';

  @override
  String get awardRecords50Name => 'लगातार ऊपर';

  @override
  String get awardRecords50Line => 'अपने ही रिकॉर्ड 50 बार तोड़ें।';

  @override
  String get awardRuns10Name => 'नियमित धावक';

  @override
  String get awardRuns10Line => '10 दौड़ दर्ज करें।';

  @override
  String get awardRuns50Name => 'सड़क के साथी';

  @override
  String get awardRuns50Line => '50 दौड़ दर्ज करें।';

  @override
  String get awardCardio10hName => 'दमदार इंजन';

  @override
  String get awardCardio10hLine => 'कार्डियो और खेल में 10 घंटे बिताएँ।';

  @override
  String get awardBadminton10Name => 'स्मैश के शौक़ीन';

  @override
  String get awardBadminton10Line => '10 बार बैडमिंटन खेलें।';

  @override
  String get awardFootball10Name => 'टीम प्लेयर';

  @override
  String get awardFootball10Line => '10 बार फ़ुटबॉल खेलें।';

  @override
  String get awardSwim10Name => 'पानी के दोस्त';

  @override
  String get awardSwim10Line => '10 बार तैराकी करें।';

  @override
  String get awardRide10Name => 'दो पहियों पर';

  @override
  String get awardRide10Line => '10 बार साइकिल चलाएँ।';

  @override
  String get awardWalk10Name => 'खुशमिज़ाज सैर';

  @override
  String get awardWalk10Line => '10 बार सैर या हाइक करें।';

  @override
  String get awardSports3Name => 'कुछ नया मिलाएँ';

  @override
  String get awardSports3Line => '3 अलग खेल आज़माएँ। दौड़, सैर और साइकिल भी गिने जाते हैं।';

  @override
  String get awardSports5Name => 'ऑल-राउंडर';

  @override
  String get awardSports5Line => '5 अलग खेल आज़माएँ।';

  @override
  String get awardSports10Name => 'हर खेल के खिलाड़ी';

  @override
  String get awardSports10Line => '10 अलग खेल आज़माएँ।';

  @override
  String get awardWater7Name => 'घूँट-घूँट';

  @override
  String get awardWater7Line => '7 दिन पानी दर्ज करें।';

  @override
  String get awardProtein7Name => 'प्रोटीन वीक';

  @override
  String get awardProtein7Line => '7 दिन अपना प्रोटीन लक्ष्य पूरा करें।';

  @override
  String get awardProtein30Name => 'भरपूर पोषण';

  @override
  String get awardProtein30Line => '30 दिन अपना प्रोटीन लक्ष्य पूरा करें।';

  @override
  String get awardFood365Name => 'फ़ूड डायरी';

  @override
  String get awardFood365Line => '365 दिन अपना खाना दर्ज करें।';

  @override
  String get awardSleep7Name => 'नींद के नोट्स';

  @override
  String get awardSleep7Line => '7 रातों की नींद दर्ज करें।';

  @override
  String get awardSleep30Name => 'रातों के रखवाले';

  @override
  String get awardSleep30Line => '30 रातों की नींद दर्ज करें।';

  @override
  String get awardRested7Name => 'तरो-ताज़ा';

  @override
  String get awardRested7Line => '7 रातें 7 घंटे या ज़्यादा सोएँ।';

  @override
  String get awardRested30Name => 'पूरी तरह तरो-ताज़ा';

  @override
  String get awardRested30Line => '30 रातें 7 घंटे या ज़्यादा सोएँ।';

  @override
  String get awardMood1Name => 'हाल-चाल';

  @override
  String get awardMood1Line => 'पहली बार लिखें कि कैसा महसूस हो रहा है।';

  @override
  String get awardMood7Name => 'मन की सुनना';

  @override
  String get awardMood7Line => '7 दिन अपना मूड लिखें।';

  @override
  String get awardMood30Name => 'खुद की पहचान';

  @override
  String get awardMood30Line => '30 दिन अपना मूड लिखें।';

  @override
  String get awardRecovery1Name => 'ज़रा साँस लें';

  @override
  String get awardRecovery1Line => 'सॉना, ठंड या साँस का कोई सेशन दर्ज करें।';

  @override
  String get awardRecovery25Name => 'रिकवरी की आदत';

  @override
  String get awardRecovery25Line => '25 रिकवरी सेशन दर्ज करें।';

  @override
  String get awardSauna10Name => 'सॉना के शौक़ीन';

  @override
  String get awardSauna10Line => '10 सॉना सेशन दर्ज करें।';

  @override
  String get awardCold10Name => 'ठंडा दिमाग़';

  @override
  String get awardCold10Line => 'ठंड वाले 10 सेशन दर्ज करें।';

  @override
  String get awardBreath10Name => 'शांत साँसें';

  @override
  String get awardBreath10Line => 'साँस वाले 10 सेशन दर्ज करें।';

  @override
  String get awardWeigh1Name => 'शुरुआती पड़ाव';

  @override
  String get awardWeigh1Line => 'पहली बार अपना वज़न दर्ज करें।';

  @override
  String get awardWeighWeeks12Name => 'नज़र बनी रहे';

  @override
  String get awardWeighWeeks12Line => '12 अलग हफ़्तों में अपना वज़न दर्ज करें।';

  @override
  String get awardMeasure5Name => 'फ़ीते से नाप';

  @override
  String get awardMeasure5Line => '5 दिन शरीर के माप लें।';

  @override
  String get awardPhoto1Name => 'पहली तस्वीर';

  @override
  String get awardPhoto1Line => 'अपनी पहली प्रगति फ़ोटो जोड़ें।';

  @override
  String get awardPhoto6Name => 'तस्वीरों का सफ़र';

  @override
  String get awardPhoto6Line => '6 अलग महीनों में प्रगति फ़ोटो जोड़ें।';

  @override
  String get awardExercises25Name => 'जिज्ञासु';

  @override
  String get awardExercises25Line => '25 अलग एक्सरसाइज़ आज़माएँ।';

  @override
  String get awardMuscles8Name => 'दूर तक पहुँच';

  @override
  String get awardMuscles8Line => 'एक हफ़्ते में 8 मसल ग्रुप ट्रेन करें।';

  @override
  String get awardMusclesAllName => 'सिर से पाँव तक';

  @override
  String get awardMusclesAllLine => 'एक हफ़्ते में सभी 14 मसल ग्रुप ट्रेन करें।';

  @override
  String get awardSplitWeekName => 'प्लान के मुताबिक़';

  @override
  String get awardSplitWeekLine => 'पूरे हफ़्ते अपने प्लान के हर दिन ट्रेनिंग करें।';

  @override
  String get awardSplitMonthName => 'डटे रहे';

  @override
  String get awardSplitMonthLine => 'लगातार 4 हफ़्ते अपने प्लान पर चलें।';

  @override
  String get awardPlaces2Name => 'नई जगह';

  @override
  String get awardPlaces2Line => 'ट्रेनिंग की 2 जगहें सेव करें।';

  @override
  String get awardNewYearName => 'नई शुरुआत';

  @override
  String get awardNewYearLine => '1 जनवरी को वर्कआउट करें।';

  @override
  String get awardBirthdayName => 'जन्मदिन का दम';

  @override
  String get awardBirthdayLine => 'अपने जन्मदिन पर वर्कआउट करें।';

  @override
  String get awardWeekend10Name => 'वीकेंड के जोशीले';

  @override
  String get awardWeekend10Line => 'वीकेंड पर 10 बार वर्कआउट करें।';

  @override
  String get awardComebackName => 'फिर से स्वागत';

  @override
  String get awardComebackLine => 'दो हफ़्ते या ज़्यादा के ब्रेक के बाद लौटें।';

  @override
  String get awardNightOwlName => 'शाम के साथी';

  @override
  String get awardNightOwlLine => 'रात 8 से 11 के बीच 10 वर्कआउट शुरू करें।';

  @override
  String get awardFive40Name => '40 से कम में 5K';

  @override
  String get awardFive40Line => '5 किमी 40 मिनट से कम में दौड़ें।';

  @override
  String get awardFive35Name => '35 से कम में 5K';

  @override
  String get awardFive35Line => '5 किमी 35 मिनट से कम में दौड़ें।';

  @override
  String get awardFive30Name => '30 से कम में 5K';

  @override
  String get awardFive30Line => '5 किमी 30 मिनट से कम में दौड़ें।';

  @override
  String get awardFive25Name => '25 से कम में 5K';

  @override
  String get awardFive25Line => '5 किमी 25 मिनट से कम में दौड़ें।';

  @override
  String get awardLong5Name => 'एक बार में पाँच';

  @override
  String get awardLong5Line => 'एक ही दौड़ में 5 किमी पूरे करें।';

  @override
  String get awardLong10Name => 'एक बार में दस';

  @override
  String get awardLong10Line => 'एक ही दौड़ में 10 किमी पूरे करें।';

  @override
  String get awardLong15Name => 'लंबी दूरी के राही';

  @override
  String get awardLong15Line => 'एक ही दौड़ में 15 किमी पूरे करें।';

  @override
  String get medalCatStart => 'शुरुआत';

  @override
  String get medalCatConsistency => 'नियमितता';

  @override
  String get medalCatStrength => 'ताक़त';

  @override
  String get medalCatCardio => 'दौड़ और कार्डियो';

  @override
  String get medalCatSports => 'खेल';

  @override
  String get medalCatFood => 'खाना और पानी';

  @override
  String get medalCatSleep => 'नींद';

  @override
  String get medalCatMind => 'मन और मूड';

  @override
  String get medalCatRecovery => 'रिकवरी';

  @override
  String get medalCatBody => 'शरीर पर नज़र';

  @override
  String get medalCatExplorer => 'खोजी';

  @override
  String get medalCatSpecial => 'ख़ास दिन';

  @override
  String get medalCatBests => 'पर्सनल बेस्ट';

  @override
  String get medalsNext => 'आगे के मेडल';

  @override
  String get medalsAll => 'सभी';

  @override
  String medalsOf(int won, int total) {
    return '$total में से $won';
  }

  @override
  String medalsSummaryTitle(int n) {
    return '$n नए मेडल';
  }

  @override
  String get medalsSummaryLine => 'आपकी सारी मेहनत रंग लाई। आपने ये जीते हैं।';

  @override
  String medalsSummaryMore(int n) {
    return 'और $n';
  }

  @override
  String get medalsSummarySee => 'मेरे मेडल देखें';

  @override
  String medalMoreWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n और वर्कआउट',
      one: '$n और वर्कआउट',
    );
    return '$_temp0';
  }

  @override
  String medalMoreDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n और दिन', one: '$n और दिन');
    return '$_temp0';
  }

  @override
  String medalMoreStreakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'स्ट्रीक में $n और दिन',
      one: 'स्ट्रीक में $n और दिन',
    );
    return '$_temp0';
  }

  @override
  String medalMoreSets(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n और सेट', one: '$n और सेट');
    return '$_temp0';
  }

  @override
  String medalMoreHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n और घंटे', one: '$n और घंटा');
    return '$_temp0';
  }

  @override
  String medalMoreKm(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n किमी और', one: '$n किमी और');
    return '$_temp0';
  }

  @override
  String medalMoreRecords(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n और रिकॉर्ड तोड़ने हैं',
      one: '$n और रिकॉर्ड तोड़ना है',
    );
    return '$_temp0';
  }

  @override
  String medalMoreRuns(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n और दौड़', one: '$n और दौड़');
    return '$_temp0';
  }

  @override
  String medalMoreSessions(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n और सेशन', one: '$n और सेशन');
    return '$_temp0';
  }

  @override
  String medalMoreGames(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n और गेम', one: '$n और गेम');
    return '$_temp0';
  }

  @override
  String medalMoreSwims(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n और बार तैराकी',
      one: '$n और बार तैराकी',
    );
    return '$_temp0';
  }

  @override
  String medalMoreRides(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n और बार साइकिलिंग',
      one: '$n और बार साइकिलिंग',
    );
    return '$_temp0';
  }

  @override
  String medalMoreWalks(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n और सैर', one: '$n और सैर');
    return '$_temp0';
  }

  @override
  String medalMoreSports(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n और खेल आज़माने हैं',
      one: '$n और खेल आज़माना है',
    );
    return '$_temp0';
  }

  @override
  String medalMoreWeeks(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n और हफ़्ते', one: '$n और हफ़्ता');
    return '$_temp0';
  }

  @override
  String medalMoreNights(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n और रातें', one: '$n और रात');
    return '$_temp0';
  }

  @override
  String medalMoreMuscles(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'एक हफ़्ते में $n और मसल ग्रुप',
      one: 'एक हफ़्ते में $n और मसल ग्रुप',
    );
    return '$_temp0';
  }

  @override
  String medalMoreExercises(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n नई एक्सरसाइज़ आज़मानी हैं',
      one: '$n नई एक्सरसाइज़ आज़मानी है',
    );
    return '$_temp0';
  }

  @override
  String medalMorePlaces(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n और जगहें', one: '$n और जगह');
    return '$_temp0';
  }

  @override
  String medalMoreMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n और महीने', one: '$n और महीना');
    return '$_temp0';
  }

  @override
  String medalMoreFoodDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n और दिन खाना दर्ज करना है',
      one: '$n और दिन खाना दर्ज करना है',
    );
    return '$_temp0';
  }

  @override
  String medalMoreWaterDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n और दिन पानी दर्ज करना है',
      one: '$n और दिन पानी दर्ज करना है',
    );
    return '$_temp0';
  }

  @override
  String medalMoreProteinDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'प्रोटीन लक्ष्य पर $n और दिन',
      one: 'प्रोटीन लक्ष्य पर $n और दिन',
    );
    return '$_temp0';
  }

  @override
  String medalMoreMoodDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n और दिन मूड लिखना है',
      one: '$n और दिन मूड लिखना है',
    );
    return '$_temp0';
  }

  @override
  String medalMoreRestWeeks(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n और संतुलित हफ़्ते',
      one: '$n और संतुलित हफ़्ता',
    );
    return '$_temp0';
  }

  @override
  String medalMoreGoalWeeks(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'लक्ष्य वाले $n और हफ़्ते',
      one: 'लक्ष्य वाला $n और हफ़्ता',
    );
    return '$_temp0';
  }

  @override
  String medalMoreLifted(String amount) {
    return '$amount और उठाना है';
  }

  @override
  String get festiveSetting => 'क्रिसमस';

  @override
  String get festiveSettingHint => '6 जनवरी तक बर्फ़, टोपी और लाइटें';

  @override
  String get festiveEve => 'क्रिसमस की पूर्व संध्या';

  @override
  String get festiveChristmas => 'क्रिसमस';

  @override
  String get festiveNewYearsEve => 'नए साल की पूर्व संध्या';

  @override
  String get festiveNewYear => 'नया साल';

  @override
  String get festiveKings => 'एपिफ़नी';

  @override
  String yearCardTitle(String year) {
    return 'आपका $year';
  }

  @override
  String get awardTonnes10Name => 'दस टन';

  @override
  String get awardTonnes10Line => 'दस हज़ार किलो आपके हाथों से गुज़रा।';

  @override
  String get awardHours100Name => 'सौ घंटे';

  @override
  String get awardHours100Line => 'बार के नीचे सौ घंटे, हाथ में स्टॉपवॉच।';

  @override
  String awardWonOn(String date) {
    return '$date को मिला';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'gold': 'सोना',
      'blue': 'नीला',
      'green': 'हरा',
      'other': 'बैज',
    });
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return '$date से';
  }

  @override
  String levelShort(int n) {
    return 'लेवल $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'लेवल $next तक $n वर्कआउट',
      one: 'लेवल $next तक $n वर्कआउट',
    );
    return '$_temp0';
  }

  @override
  String heightCm(int n) {
    return '$n सेमी';
  }

  @override
  String heatToneName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'ember': 'अंगार',
      'green': 'हरा',
      'blue': 'नीला',
      'mono': 'स्लेटी',
      'other': 'रंग',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$n सेट';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return 'इस हफ़्ते $goal में से $n';
  }

  @override
  String momentCount(int n) {
    return '$n फ़ोटो';
  }

  @override
  String photosSelected(int n) {
    return '$n चुनी गईं';
  }

  @override
  String deletePhotosTitle(int n) {
    return '$n फ़ोटो हटाएँ?';
  }

  @override
  String get momentsEmptyHint =>
      'जिम, व्हाइटबोर्ड, प्लेटों की सेटिंग, कुछ भी जो याद रखना हो, उसकी फ़ोटो लें। ये फ़ोन पर रहती हैं और सिर्फ़ आप देखते हैं।';

  @override
  String get awardStreak100Line => 'लगातार सौ दिन। अब यह मोटिवेशन नहीं, यह आप हैं।';

  @override
  String get coverLabel => 'कवर';

  @override
  String get removeCover => 'कवर हटाएँ';

  @override
  String get startTitle => 'वर्कआउट शुरू करें';

  @override
  String get logTitle => 'वर्कआउट दर्ज करें';

  @override
  String get logHint => 'कोई टाइमर नहीं, बस जो किया वह भरें।';

  @override
  String get orStartFrom => 'या यहाँ से शुरू करें';

  @override
  String get pickExercisesOption => 'एक्सरसाइज़ चुनें';

  @override
  String get chooseFocusOption => 'फ़ोकस चुनें';

  @override
  String get plannedRoutine => 'तय';

  @override
  String get logWorkoutAction => 'वर्कआउट दर्ज करें';

  @override
  String get logging => 'दर्ज हो रहा है';

  @override
  String get placesLabel => 'मेरी जगहें';

  @override
  String get undo => 'वापस लें';

  @override
  String get deleteSet => 'सेट हटाएँ';

  @override
  String get setDeleted => 'सेट हटाया गया';

  @override
  String get removeWarmup => 'वार्म-अप हटाएँ';

  @override
  String get addWeightAction => 'वज़न जोड़ें';

  @override
  String get workoutOverview => 'यह वर्कआउट';

  @override
  String get allExercisesShort => 'सब';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total सेट';
  }

  @override
  String get nowLabel => 'अभी';

  @override
  String get deleteWorkout => 'वर्कआउट हटाएँ';

  @override
  String get deleteWorkoutBody => 'यह वर्कआउट और इसके सभी सेट आपके इतिहास से हट जाएँगे।';

  @override
  String get themeAuto => 'ऑटो';

  @override
  String get themeAutoHint => 'फ़ोन के हिसाब से';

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
  String get demoSizeTitle => 'ट्रेनिंग के दौरान एक्सरसाइज़ डेमो';

  @override
  String get demoLarge => 'बड़ा';

  @override
  String get demoSmall => 'छोटा';

  @override
  String get demoOff => 'छुपा';

  @override
  String get demoLoopTitle => 'डेमो एनिमेशन';

  @override
  String get demoLoopAlways => 'लूप';

  @override
  String get demoLoopShort => '10 सेकंड';

  @override
  String get demoLoopHint =>
      'लगभग 10 सेकंड चलता है और शुरुआती पोज़ पर रुकता है। फिर देखने के लिए डेमो पर टैप करें।';

  @override
  String get alarmStyleTitle => 'जब आराम ख़त्म हो';

  @override
  String get alarmStyleLoud => 'हमेशा बजे';

  @override
  String get alarmStyleQuiet => 'साइलेंट मोड माने';

  @override
  String get alarmStyleVibrate => 'सिर्फ़ वाइब्रेट';

  @override
  String get alarmStyleHint =>
      'हमेशा बजे अलार्म वॉल्यूम इस्तेमाल करता है, साइलेंट पर भी। साइलेंट मोड माने नोटिफ़िकेशन वॉल्यूम इस्तेमाल करता है और फ़ोन म्यूट हो तो सिर्फ़ वाइब्रेट करता है।';

  @override
  String get suggestedPicks => 'आपके लिए सुझाव';

  @override
  String get moreOptions => 'और विकल्प';

  @override
  String get suggestInWorkouts => 'क्विक वर्कआउट में सुझाएँ';

  @override
  String get suggestInWorkoutsHint =>
      'बंद करने पर यह आपके लिए किए चुनावों में नहीं आएगी। हाथ से फिर भी जोड़ सकते हैं।';

  @override
  String get onbPlaceTitle => 'आप कहाँ ट्रेनिंग करते हैं?';

  @override
  String get onbPlaceWhy =>
      'हर वह जगह चुनें जहाँ ट्रेनिंग करते हैं। हम हर जगह सिर्फ़ वही सुझाएँगे जो वहाँ कर सकते हैं।';

  @override
  String get onbPlaceGear => 'वहाँ क्या-क्या है?';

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
    return 'दूरी ($unit)';
  }

  @override
  String get timeCol => 'समय';

  @override
  String get timePerSideCol => 'समय / तरफ़';

  @override
  String get timeMinutesTitle => 'समय (मिनट)';

  @override
  String get timeSecondsTitle => 'समय (सेकंड)';

  @override
  String distanceTitle(String unit) {
    return 'दूरी ($unit)';
  }

  @override
  String get holdLabel => 'होल्ड';

  @override
  String get stopLabel => 'रोकें';

  @override
  String startHold(String time) {
    return 'शुरू करें · $time';
  }

  @override
  String get exerciseTypeLabel => 'किस हिसाब से दर्ज करें';

  @override
  String get typeReps => 'रेप्स और वज़न';

  @override
  String get typeTime => 'समय';

  @override
  String get typeCardio => 'दूरी और समय';

  @override
  String get exerciseTypeHint =>
      'दौड़ या तैराकी जैसा कार्डियो दूरी और समय दर्ज करता है। प्लैंक जैसे होल्ड समय दर्ज करते हैं।';

  @override
  String get howToLabel => 'कैसे करें (वैकल्पिक)';

  @override
  String get howToHint => 'हर लाइन में एक क़दम';

  @override
  String get editExercise => 'एक्सरसाइज़ बदलें';

  @override
  String get saveChanges => 'बदलाव सेव करें';

  @override
  String get noStepsYet => 'अभी कोई क़दम नहीं। अपने लिखें ताकि याद रहे आप इसे कैसे करते हैं।';

  @override
  String get addSteps => 'क़दम लिखें';

  @override
  String get setTypeRestPause => 'रेस्ट-पॉज़';

  @override
  String get setTypeNormalInfo => 'सामान्य सेट। यह आपके वॉल्यूम और रिकॉर्ड में गिना जाता है।';

  @override
  String get setTypeWarmupInfo => 'तैयार होने के लिए हल्के सेट। ये वॉल्यूम या रिकॉर्ड में नहीं गिने जाते।';

  @override
  String get setTypeDropInfo => 'सेट के तुरंत बाद वज़न घटाएँ और बिना आराम के जारी रखें।';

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
      'तब तक करें जब तक एक और साफ़ रेप न हो सके। जितने रेप सच में किए वही दर्ज करें।';

  @override
  String get setTypeRestPauseInfo => 'सेट के बाद 10 से 20 सेकंड आराम करें, फिर कुछ और रेप निकालें।';

  @override
  String get planFormatNotes =>
      'एक्सरसाइज़ के नाम ठीक वैसे ही लिखें जैसे सूची में हैं। \"sets\", \"reps\" (एक संख्या या \"8-12\" जैसी रेंज), \"weight\" (दी गई इकाई में), सेकंड में \"rest\" और \"days\" वैकल्पिक हैं। सूची में कार्डियो या समय वाली एक्सरसाइज़ के लिए \"reps\" की जगह \"time\" (सेकंड में, या \"30:00\" जैसा) और \"distance\" (किमी में) इस्तेमाल करें; हर सेट को अलग मान देने के लिए उन्हें \"plan\" में लिखें, हर सेट की एक एंट्री, उसके अपने \"reps\" और \"weight\" के साथ (वार्म-अप सेट के लिए \"type\": \"warmup\" जोड़ें)। \"superset\": true एक्सरसाइज़ को अगली से जोड़ता है। कई हफ़्तों के लिए रूटीन को \"weeks\" के अंदर समूह में रखें, दूसरे उदाहरण की तरह।';

  @override
  String get planSets => 'सेट तय करें';

  @override
  String get planSetsHint =>
      'हर सेट का प्रकार, रेप्स और वज़न चुनें। पिछले सेशन से शुरू करने के लिए वज़न को ऑटो पर छोड़ दें।';

  @override
  String get planHintReps => 'हर सेट का प्रकार और रेप्स चुनें। ऑटो पिछले सेशन से शुरू होता है।';

  @override
  String get planHintTime => 'हर सेट का प्रकार और समय चुनें। ऑटो पिछले सेशन से शुरू होता है।';

  @override
  String get planHintTimeWeight => 'हर सेट का प्रकार, समय और वज़न चुनें। ऑटो पिछले सेशन से शुरू होता है।';

  @override
  String get planHintCardio => 'हर सेट की दूरी और समय चुनें। ऑटो पिछले सेशन से शुरू होता है।';

  @override
  String get timeOnly => 'सिर्फ़ समय';

  @override
  String get autoValue => 'ऑटो';

  @override
  String get clearPlan => 'प्लान हटाएँ';

  @override
  String get shareRoutine => 'रूटीन शेयर करें';

  @override
  String get shareWeek => 'मेरा हफ़्ता शेयर करें';

  @override
  String get shareWeekHint => 'आपके सभी रूटीन और हर एक का दिन।';

  @override
  String shareMessage(String name) {
    return '$name: इसे जोड़ने के लिए फ़ाइल को StrideLift से खोलें।';
  }

  @override
  String get importRoutines => 'रूटीन इंपोर्ट करें';

  @override
  String get importPasteHint =>
      'यहाँ रूटीन पेस्ट करें: StrideLift से शेयर किया हुआ, AI का जवाब, JSON या CSV।';

  @override
  String get pasteAction => 'पेस्ट करें';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n रूटीन', one: '$n रूटीन');
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => 'इसका साप्ताहिक शेड्यूल भी इस्तेमाल करें';

  @override
  String get useTheirScheduleHint => 'इसके लाए दिन उन दिनों के आपके प्लान की जगह ले लेंगे।';

  @override
  String get addToMyRoutines => 'मेरे रूटीन में जोड़ें';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रूटीन जोड़े गए',
      one: '$n रूटीन जोड़ा गया',
    );
    return '$_temp0';
  }

  @override
  String get nothingToImport => 'यहाँ StrideLift के इंपोर्ट करने लायक़ कुछ नहीं';

  @override
  String get aiStepCopy =>
      'अनुरोध कॉपी करें। इसमें आपकी एक्सरसाइज़ सूची और वह फ़ॉर्मेट है जिसे StrideLift पढ़ता है।';

  @override
  String get aiStepAsk =>
      'इसे किसी भी AI में पेस्ट करें और बताएँ क्या चाहिए: हफ़्ते में कितने दिन, लक्ष्य, कितने हफ़्ते।';

  @override
  String get aiStepPaste => 'उसका जवाब नीचे पेस्ट करें और इंपोर्ट करें। फ़ाइल की ज़रूरत नहीं।';

  @override
  String get copyForAi => 'AI के लिए कॉपी करें';

  @override
  String get copiedDone => 'कॉपी हुआ';

  @override
  String get aiPasteHint => 'AI का जवाब यहाँ पेस्ट करें';

  @override
  String get importAction => 'इंपोर्ट करें';

  @override
  String get showFormat => 'फ़ॉर्मेट देखें';

  @override
  String get shareAsFile => 'फ़ाइल के रूप में शेयर करें';

  @override
  String get recoveryTab => 'रिकवरी';

  @override
  String recoveryOverall(int pct) {
    return 'शरीर $pct% रिकवर';
  }

  @override
  String get recoveryAllFresh => 'सब रिकवर हो चुका है। कुछ भी ट्रेन करने के लिए अच्छा दिन।';

  @override
  String recoveryStill(String muscles) {
    return 'अभी रिकवर हो रहे हैं: $muscles';
  }

  @override
  String get recoveryTired => 'थकी हुई';

  @override
  String get recoveryFresh => 'ताज़ा';

  @override
  String get recoveryHint =>
      'मांसपेशी पर टैप करके देखें वह कितनी रिकवर हुई। हाल के सेट ज़्यादा मायने रखते हैं, और भारी वाले (RPE से) और भी ज़्यादा।';

  @override
  String recoveryPct(int pct) {
    return '$pct% रिकवर';
  }

  @override
  String readyInHours(int h) {
    return '~$h घं में तैयार';
  }

  @override
  String get tplAbcd => 'चार दिन: छाती और ट्राइसेप्स, पीठ और बाइसेप्स, पैर, कंधे और पेट।';

  @override
  String get tplAbcde => 'पाँच दिन, हर दिन एक मसल ग्रुप: छाती, पीठ, पैर, कंधे, बाँहें।';

  @override
  String get elapsedCaps => 'बीता';

  @override
  String get tapToChange => 'बदलने के लिए टैप करें';

  @override
  String get swipeToSkipHint => 'आराम छोड़ने के लिए टाइमर को बगल में स्वाइप करें।';

  @override
  String get screenLocked => 'स्क्रीन लॉक है';

  @override
  String get lockedHint => 'अनलॉक करने के लिए ऊपर के फ़िंगरप्रिंट को दबाकर रखें';

  @override
  String get liveDoneSet => 'सेट पूरा';

  @override
  String get liveSkipRest => 'आराम छोड़ें';

  @override
  String get livePause => 'रोकें';

  @override
  String get liveResume => 'जारी रखें';

  @override
  String get liveNext => 'अगला';

  @override
  String liveUpNext(String name) {
    return 'अगला: $name';
  }

  @override
  String get stickerOpen => 'फ़ोटो पर शेयर करें';

  @override
  String get stickerNoPhoto => 'बिना फ़ोटो';

  @override
  String get stickerWorkout => 'वर्कआउट';

  @override
  String get stickerStreak => 'स्ट्रीक';

  @override
  String get stickerDate => 'तारीख़';

  @override
  String get stickerHint => 'हिलाने के लिए खींचें, आकार बदलने या घुमाने के लिए पिंच करें';

  @override
  String get stickerSaved => 'गैलरी में सेव हुआ';

  @override
  String get stickerAnimated => 'एनिमेटेड';

  @override
  String get stickerMakingVideo => 'वीडियो बन रहा है…';

  @override
  String get stickerVideoSaved => 'वीडियो आपकी गैलरी में सेव हुआ';

  @override
  String get stickerMotionDraw => 'ट्रेस';

  @override
  String get stickerMotionComet => 'धूमकेतु';

  @override
  String get stickerWeek => 'इस हफ़्ते';

  @override
  String get getReady => 'तैयार हो जाएँ';

  @override
  String sideOfTwo(String n) {
    return 'तरफ़ $n / 2';
  }

  @override
  String get switchSides => 'तरफ़ बदलें';

  @override
  String get stickerGallery => 'गैलरी';

  @override
  String get stickerCamera => 'कैमरा';

  @override
  String get shareIntroTitle => 'यह रूटीन शेयर करें';

  @override
  String get shareIntroBody =>
      'इसे अपने पार्टनर, दोस्त या परिवार को भेजें। उन्हें एक छोटी फ़ाइल मिलेगी जो StrideLift में खुलती है और एक टैप में जुड़ जाती है, सेट और वज़न के साथ।';

  @override
  String get removedFromRoutine => 'रूटीन से हटाया गया';

  @override
  String get radarTitle => 'पिछले 30 दिन';

  @override
  String get radarHint => 'देखें किन हिस्सों पर और काम चाहिए';

  @override
  String get radarEmpty => 'अपना संतुलन देखने के लिए कुछ दिन ट्रेनिंग करें';

  @override
  String get radarBalanced => 'अब तक अच्छा संतुलन';

  @override
  String radarFocus(String list) {
    return 'अगला आइडिया: $list के कुछ सेट';
  }

  @override
  String get countdownReady => 'तैयार हो जाएँ';

  @override
  String get countdownSkip => 'अभी शुरू करने के लिए टैप करें';

  @override
  String get countdownSetting => 'शुरू करने से पहले उल्टी गिनती';

  @override
  String get effortSetting => 'हर सेट की मेहनत दर्ज करें';

  @override
  String get effortHint =>
      'RPE: 10 यानी कुछ बाक़ी नहीं, 8 यानी दो रेप बचे थे। RIR बचे हुए रेप गिनता है। जिस सेट में यह हो, अनुमानित 1RM RPE चार्ट इस्तेमाल करता है।';

  @override
  String get rirHint => '0 यानी कुछ बाक़ी नहीं, 2 यानी दो रेप बचे थे।';

  @override
  String get addWeekWidget => 'हफ़्ते का विजेट जोड़ें';

  @override
  String get gamificationSetting => 'मेडल और लेवल';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n रेप्स', one: '$n रेप');
    return '$_temp0';
  }

  @override
  String get prBestSet => 'सबसे अच्छा सेट';

  @override
  String get weekStartSetting => 'हफ़्ता शुरू होता है';

  @override
  String get streakByGoalSetting => 'हफ़्ते के लक्ष्य से स्ट्रीक';

  @override
  String get stepOutOfWorkout => 'रोकें और बाहर जाएँ';

  @override
  String get saveToRoutine => 'बदलाव रूटीन में सेव करें';

  @override
  String get routineUpdated => 'रूटीन अपडेट हुआ';

  @override
  String saveChangesTitle(String name) {
    return '$name में बदलाव सेव करें?';
  }

  @override
  String get saveChangesBody => 'अगली बार शुरू करने पर रूटीन में ये बदलाव होंगे।';

  @override
  String get routineOrderChanged => 'एक्सरसाइज़ का नया क्रम';

  @override
  String get mineOnly => 'आपकी बनाई';

  @override
  String createNamed(String name) {
    return 'यहाँ नहीं? “$name” बनाएँ';
  }

  @override
  String get orStartWith => 'या इससे शुरू करें';

  @override
  String get warmupFocus => 'वार्म-अप';

  @override
  String get warmupFocusHint => 'मोबिलिटी और एक्टिवेशन, सामान के साथ या बिना';

  @override
  String get cardioFocus => 'कार्डियो';

  @override
  String get cardioPickHint => 'Tap what you want to do today, one or more.';

  @override
  String get cardioFocusHint => 'दौड़, साइकिल, रोइंग या रस्सी कूद, दूरी और समय से';

  @override
  String get homeRecommended => 'होम पर सुझाव';

  @override
  String get homeRoutines => 'होम पर रूटीन';

  @override
  String get homeRoutinesHint => 'हाल में किए गए पहले';

  @override
  String get homeWeekStats => 'होम पर इस हफ़्ते';

  @override
  String get homeWeekStatsHint => 'हफ़्ते का वॉल्यूम, सेट और PR';

  @override
  String get stepsSetting => 'Health Connect से क़दम';

  @override
  String get stepsSettingHint => 'होम पर आज के क़दम';

  @override
  String get stepsToday => 'आज के क़दम';

  @override
  String stepsOfGoal(String goal) {
    return '$goal में से';
  }

  @override
  String stepsTodayCount(String count) {
    return 'आज $count क़दम';
  }

  @override
  String get stepsGoal => 'रोज़ के क़दमों का लक्ष्य';

  @override
  String get stepsNoAccess => 'आपके क़दमों तक पहुँच नहीं';

  @override
  String get stepsGrant => 'Health Connect में अनुमति देने के लिए टैप करें';

  @override
  String get stepsInfoRead =>
      'यह सिर्फ़ आपके क़दमों की गिनती पढ़ता है। कभी कुछ और नहीं पढ़ता और न Health Connect में लिखता है।';

  @override
  String get stepsInfoLocal =>
      'आपके क़दम आपके फ़ोन पर रहते हैं, और बैकअप चालू करें तो आपके अपने Google Drive में।';

  @override
  String get stepsInfoOff => 'सेटिंग्स या Health Connect में कभी भी बंद करें।';

  @override
  String get stepsManage => 'अनुमति प्रबंधित करें';

  @override
  String get routineDoneToday => 'आज के लिए पूरा · शाबाश';

  @override
  String get trainAgain => 'फिर से ट्रेनिंग करें';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन पहले',
      one: 'कल किया',
      zero: 'आज किया',
    );
    return '$_temp0';
  }

  @override
  String get archivedFilter => 'आर्काइव';

  @override
  String get archiveExercise => 'एक्सरसाइज़ आर्काइव करें';

  @override
  String get restoreExercise => 'वापस लाएँ';

  @override
  String get archivedToast => 'एक्सरसाइज़ आर्काइव हुई';

  @override
  String get archivedToastHint => 'इसे एक्सरसाइज़ › आर्काइव में ढूँढें';

  @override
  String get archivedBanner => 'आर्काइव। यह सूचियों और सुझावों से बाहर रहती है; आपका इतिहास सुरक्षित है।';

  @override
  String get videoMarksHint => 'किसी क़दम पर रोकें और पिन पर टैप करें, अगली बार सीधे वहाँ जाने के लिए।';

  @override
  String get videoMarkHere => 'यह क़दम यहाँ चिह्नित करें';

  @override
  String get sectionGeneral => 'सामान्य';

  @override
  String get sectionTraining => 'ट्रेनिंग';

  @override
  String get sectionAlerts => 'रिमाइंडर और अलार्म';

  @override
  String get sectionHome => 'होम';

  @override
  String get sectionWidgets => 'विजेट';

  @override
  String get sectionData => 'डेटा और बैकअप';

  @override
  String get multiPlanSetting => 'एक दिन में कई रूटीन';

  @override
  String get multiPlanHint => 'इस दिन के हर रूटीन पर टैप करें। वे उसी क्रम में चलेंगे जिसमें जोड़ेंगे।';

  @override
  String routineOfDay(int n, int total) {
    return 'आज $total में से $n';
  }

  @override
  String get nextToday => 'आज अगला';

  @override
  String get planAboutMe => 'मेरे बारे में:';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex, $age साल, लंबाई $height, $weight।';
  }

  @override
  String planDays(int n) {
    return 'मुझे हफ़्ते में $n दिन ट्रेनिंग करनी है।';
  }

  @override
  String get planNoHistory =>
      'अभी कोई वर्कआउट दर्ज नहीं: मुझे शुरुआती मानें और वॉल्यूम व वज़न सावधानी से रखें।';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'पिछले 30 दिनों में $n वर्कआउट दर्ज।',
      one: 'पिछले 30 दिनों में $n वर्कआउट दर्ज।',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => 'हाल के सबसे अच्छे सेट';

  @override
  String get planAskFirst =>
      'अगर आपको मेरा लक्ष्य (ताक़त, मसल, फ़ैट कम करना या सामान्य फ़िटनेस) या हर सेशन कितना लंबा हो सकता है यह नहीं पता, तो पहले एक छोटे संदेश में पूछ लें। जवाब मिलने के बाद सिर्फ़ JSON में जवाब दें।';

  @override
  String get backToTop => 'ऊपर जाएँ';

  @override
  String get deleteExerciseTitle => 'यह एक्सरसाइज़ हटाएँ?';

  @override
  String deleteExerciseBody(String name) {
    return '\"$name\" आपकी लाइब्रेरी और रूटीन से हट जाएगी। आपके पुराने सेट बने रहेंगे।';
  }

  @override
  String get exportForStravaHint =>
      'इसे ब्राउज़र में strava.com/upload/select पर अपलोड करें (Strava ऐप फ़ाइल इंपोर्ट नहीं कर सकता)। यह आपके सेट के साथ Weight Training के रूप में दिखेगा।';

  @override
  String get manualStartTime => 'शुरू होने का समय';

  @override
  String get manualDuration => 'अवधि';

  @override
  String get manualDurationUnset => 'अवधि जोड़ें';

  @override
  String get stravaRow => 'Strava पर एक्सपोर्ट करें (बीटा)';

  @override
  String get stravaBeta => 'बीटा';

  @override
  String get stravaIntro =>
      'Strava पर ले जाने के लिए एक वर्कआउट चुनें। आपको एक .fit फ़ाइल मिलेगी: इसे ब्राउज़र में strava.com/upload/select पर अपलोड करें और यह आपके सेट के साथ Weight Training के रूप में दिखेगा।';

  @override
  String shareTo(String app) {
    return '$app पर शेयर करें';
  }

  @override
  String get shareMore => 'और';

  @override
  String get shareFeed => 'My feed';

  @override
  String get stravaEmpty => 'अभी एक्सपोर्ट करने को कोई वर्कआउट नहीं।';

  @override
  String get tapToPause => 'रोकने के लिए टैप करें';

  @override
  String get holdPausedHint => 'रुका · जारी रखने के लिए टैप करें';

  @override
  String get finishHoldNow => 'सेट अभी ख़त्म करें';

  @override
  String get barWeightExercise => 'बार या स्लेज का वज़न';

  @override
  String get barWeightHint => 'प्लेट कैलकुलेटर इस्तेमाल करता है';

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
  String get barWeightCustom => 'आपका · रीसेट के लिए टैप करें';

  @override
  String get groupRename => 'समूह का नाम बदलें';

  @override
  String get groupUngroup => 'समूह हटाएँ, रूटीन रखें';

  @override
  String get groupDeleteAll => 'समूह और रूटीन हटाएँ';

  @override
  String groupDeleteTitle(String name) {
    return '“$name” हटाएँ?';
  }

  @override
  String groupDeleteBody(String count) {
    return '$count हट जाएँगे। आपका वर्कआउट इतिहास बना रहेगा।';
  }

  @override
  String get tplRr =>
      'r/bodyweightfitness का क्लासिक: हफ़्ते में तीन दिन फ़ुल बॉडी। आसान लगे तो एक क़दम ऊपर।';

  @override
  String get levelUpKicker => 'अगला क़दम';

  @override
  String levelUpBody(int reps, String name) {
    return '$name पर लगातार दो वर्कआउट में 3×$reps। अगले क़दम के लिए तैयार?';
  }

  @override
  String levelUpSwap(String routine) {
    return '$routine में बदलें';
  }

  @override
  String get levelUpSee => 'देखें कैसे करते हैं';

  @override
  String get levelUpLater => 'अभी नहीं';

  @override
  String get levelUpStay => 'यही रखें';

  @override
  String levelUpSwapped(String name, String routine) {
    return '$name अब $routine में है';
  }

  @override
  String get levelUpStayed => 'इसके लिए अब और लेवल-अप सुझाव नहीं';

  @override
  String get levelHintsSetting => 'अगला क़दम सुझाएँ';

  @override
  String get heatmapLabelsSetting => 'एक्टिविटी मैप पर दिन और महीने';

  @override
  String get rmPercent => 'प्रतिशत';

  @override
  String rmAtPercent(String pct) {
    return 'आपके मैक्स का $pct';
  }

  @override
  String get copyWorkout => 'टेक्स्ट के रूप में कॉपी करें';

  @override
  String get goalSet => 'लक्ष्य तय करें';

  @override
  String get goalTargetReps => 'लक्ष्य रेप्स';

  @override
  String goalToGo(String value) {
    return '$value बाक़ी';
  }

  @override
  String get goalReached => 'लक्ष्य पूरा';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n दिन बाक़ी', one: '$n दिन बाक़ी');
    return '$_temp0';
  }

  @override
  String get goalOverdue => 'तारीख़ निकल गई';

  @override
  String get goalDeadline => 'समय सीमा';

  @override
  String get goalNoDeadline => 'कोई समय सीमा नहीं';

  @override
  String get goalRemove => 'लक्ष्य हटाएँ';

  @override
  String get exerciseNameMissing => 'इसका नाम दें';

  @override
  String get aliasesLabel => 'दूसरे नाम (वैकल्पिक)';

  @override
  String get aliasesHint => 'दूसरे नाम, कॉमा से अलग';

  @override
  String alsoCalled(String names) {
    return 'यह भी: $names';
  }

  @override
  String get addToRoutine => 'रूटीन में जोड़ें';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रूटीन में',
      one: '$n रूटीन में',
      zero: 'अभी किसी रूटीन में नहीं',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => 'पहले से इसमें है';

  @override
  String get restInRoutine => 'इस रूटीन में आराम';

  @override
  String get restInRoutineHint => 'एक्सरसाइज़ जैसा ही';

  @override
  String get restInRoutineReset => 'सिर्फ़ यहाँ · वापस लेने के लिए टैप करें';

  @override
  String get swapExercise => 'एक्सरसाइज़ बदलें';

  @override
  String get swapShort => 'बदलें';

  @override
  String swapHint(String name) {
    return '$name की जगह, सिर्फ़ आज के लिए। ख़त्म करने पर इसे रूटीन में रख सकते हैं।';
  }

  @override
  String get swapKeepsDone => 'जो सेट कर चुके वे दर्ज रहेंगे; नई एक्सरसाइज़ बाक़ी संभालेगी।';

  @override
  String swapSameMuscle(String muscle) {
    return 'वही मांसपेशी · $muscle';
  }

  @override
  String get swapDoneBefore => 'पहले की है';

  @override
  String get multiPlanSettingHint => 'एक ही दिन में एक से ज़्यादा रूटीन';

  @override
  String get levelHintsHint => 'कठिन वर्ज़न सुझाता है';

  @override
  String get focusCardHint => 'आज का रूटीन, होम में सबसे ऊपर';

  @override
  String get gamificationHint => 'मेडल, लेवल और जश्न';

  @override
  String get exerciseSettings => 'इस एक्सरसाइज़ की सेटिंग्स';

  @override
  String get exerciseSettingsHint => 'आराम, प्रगति, वार्म-अप और भी बहुत कुछ';

  @override
  String get appIcon => 'ऐप आइकन';

  @override
  String get appIconHint => 'होम स्क्रीन पर StrideLift कैसा दिखता है';

  @override
  String get appIconColors => 'रंग';

  @override
  String get appIconDesigns => 'डिज़ाइन';

  @override
  String get appIconNote => 'होम स्क्रीन पर बदलाव दिखने में कुछ सेकंड लग सकते हैं।';

  @override
  String get appIconDefault => 'मूल';

  @override
  String get appIconLight => 'हल्का';

  @override
  String get appIconSand => 'रेत';

  @override
  String get appIconGraphite => 'ग्रेफ़ाइट';

  @override
  String get appIconSage => 'सेज';

  @override
  String get appIconNight => 'रात';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => 'मेडल';

  @override
  String get appIconGlass => 'काँच';

  @override
  String get appIconStopwatch => 'स्टॉपवॉच';

  @override
  String get appIconMarble => 'संगमरमर';

  @override
  String get nfcRow => 'NFC स्टिकर';

  @override
  String get nfcRowHint => 'फ़ोन पास लाएँ और आज का वर्कआउट देखें';

  @override
  String get nfcTitle => 'NFC स्टिकर';

  @override
  String get nfcSubtitle => 'पूरे हफ़्ते के लिए एक स्टिकर';

  @override
  String get nfcPoint1 => 'आज का वर्कआउट, तैयार';

  @override
  String get nfcPoint1Body =>
      'फ़ोन पास लाएँ और आज का रूटीन उसकी एक्सरसाइज़ के साथ खुल जाता है। तैयार होने पर इसे खुद शुरू करें।';

  @override
  String get nfcPoint2 => 'आराम के दिन यह बता देता है';

  @override
  String get nfcPoint2Body => 'अगर आज आराम का दिन है तो दिख जाएगा, और चाहें तो फिर भी ट्रेनिंग कर सकते हैं।';

  @override
  String get nfcPoint3 => 'एक बार लिखना काफ़ी है';

  @override
  String get nfcPoint3Body => 'जब चाहें प्लान बदलें: स्टिकर हमेशा उस दिन का तय वर्कआउट खोलता है।';

  @override
  String get nfcUse => 'स्टिकर इस्तेमाल करें';

  @override
  String get nfcUseHint => 'बंद होने पर स्टिकर पास लाने से कुछ नहीं होता';

  @override
  String get nfcWrite => 'स्टिकर लिखें';

  @override
  String get nfcOn => 'चालू';

  @override
  String get nfcOff => 'बंद';

  @override
  String get todayRestBody => 'आराम भी प्लान का हिस्सा है। रिकवरी के दौरान मांसपेशियाँ बढ़ती हैं।';

  @override
  String get todayNotNow => 'अभी नहीं';

  @override
  String get nfcWaitTitle => 'स्टिकर को फ़ोन के पास लाएँ';

  @override
  String get nfcWaitBody => 'इसे फ़ोन के पीछे, कैमरे के पास, वाइब्रेट होने तक लगाए रखें।';

  @override
  String get nfcTip => 'कोई भी NTAG213, 215 या 216 स्टिकर चलेगा। ये सबसे आम हैं और बहुत सस्ते हैं।';

  @override
  String get nfcDoneTitle => 'स्टिकर तैयार है';

  @override
  String get nfcDoneBody => 'इसे ऐसी जगह चिपकाएँ जहाँ पहुँचते ही नज़र आए: जिम बैग, बोतल या लॉकर।';

  @override
  String get nfcOffTitle => 'NFC बंद है';

  @override
  String get nfcOffBody => 'स्टिकर लिखने के लिए फ़ोन की सेटिंग में NFC चालू करें।';

  @override
  String get nfcOpenSettings => 'सेटिंग खोलें';

  @override
  String get nfcFailTitle => 'लिखा नहीं जा सका';

  @override
  String get nfcErrLocked => 'यह स्टिकर लॉक है, इस पर लिखा नहीं जा सकता।';

  @override
  String get nfcErrSmall => 'यह इस स्टिकर में नहीं आता। NTAG213 या बड़ा इस्तेमाल करें।';

  @override
  String get nfcErrLost => 'पूरा होने से पहले स्टिकर हिल गया। इसे स्थिर रखें और फिर से कोशिश करें।';

  @override
  String get nfcErrUnsupported => 'यह स्टिकर समर्थित नहीं है। NTAG213, 215 या 216 इस्तेमाल करें।';

  @override
  String get nfcRetry => 'फिर से कोशिश करें';

  @override
  String get raceTitle => 'पिछले सेशन के मुक़ाबले';

  @override
  String raceSince(String date) {
    return '$date की तुलना में';
  }

  @override
  String get raceAhead => 'आगे चल रहे हैं';

  @override
  String get raceBehind => 'अभी पीछा जारी है';

  @override
  String get raceEven => 'बराबरी पर';

  @override
  String get raceToday => 'आज';

  @override
  String get raceThen => 'तब';

  @override
  String get raceHint => 'सिर्फ़ एक जैसे सेट की तुलना होती है: 2 कर लिए हों तो उस दिन के पहले 2 से।';

  @override
  String get placeActiveNow => 'आप यहाँ हैं';

  @override
  String get placeTapToUse => 'यहाँ ट्रेनिंग के लिए टैप करें';

  @override
  String get intervalDays => 'दिन';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target दिन';
  }

  @override
  String get toolNameRpe => 'RPE लोड';

  @override
  String get toolTitleRpe => 'RPE के हिसाब से लोड';

  @override
  String get toolDescRpe => 'चाही गई मेहनत के लिए कितना भारी उठाएँ';

  @override
  String get toolNameDots => 'ताक़त का स्तर';

  @override
  String get toolTitleDots => 'ताक़त का स्तर (DOTS)';

  @override
  String get toolDescDots => 'आपके वज़न के हिसाब से आपकी ताक़त';

  @override
  String rpeResultHint(int reps, String rpe) {
    return 'RPE $rpe पर $reps रेप्स के लिए';
  }

  @override
  String get rpeYourSet => 'अभी किया गया सेट';

  @override
  String get rpeGoal => 'जो करना चाहते हैं';

  @override
  String rpeOneRmLine(String value) {
    return 'अनुमानित 1RM: $value';
  }

  @override
  String get rpeExplain => 'RPE 10 यानी एक और नहीं हो सकता था; 8 यानी दो बचे थे।';

  @override
  String get dotsBestLifts => 'आपके सबसे अच्छे लिफ़्ट';

  @override
  String get dotsSquat => 'स्क्वाट';

  @override
  String get dotsBench => 'बेंच प्रेस';

  @override
  String get dotsDeadlift => 'डेडलिफ़्ट';

  @override
  String dotsTotalLine(String value) {
    return 'कुल: $value';
  }

  @override
  String get dotsExplain =>
      'आपकी ताक़त की तुलना किसी से भी करता है, चाहे उसका वज़न कुछ भी हो। अपना सबसे अच्छा सिंगल रेप या अनुमानित 1RM इस्तेमाल करें।';

  @override
  String get dotsLevel0 => 'शुरुआती';

  @override
  String get dotsLevel1 => 'मध्यम';

  @override
  String get dotsLevel2 => 'एडवांस्ड';

  @override
  String get dotsLevel3 => 'बहुत एडवांस्ड';

  @override
  String get dotsLevel4 => 'एलीट';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Wilks स्कोर';

  @override
  String get toolDescWilks => 'अलग-अलग शरीर के वज़न में ताक़त की तुलना';

  @override
  String get wilksExplain =>
      'क्लासिक पावरलिफ़्टिंग फ़ॉर्मूला। 2020 में DOTS ने इसकी जगह ली, पर कई प्रतियोगिताएँ और रैंकिंग अब भी इसे इस्तेमाल करती हैं।';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => 'फ़ैट-फ़्री मास इंडेक्स';

  @override
  String get toolDescFfmi => 'आपकी लंबाई के हिसाब से कितनी मसल';

  @override
  String get ffmiBodyFat => 'बॉडी फ़ैट';

  @override
  String ffmiLeanLine(String value) {
    return 'लीन मास: $value';
  }

  @override
  String get ffmiExplain =>
      'BMI जैसा, पर फ़ैट के बिना: यह सिर्फ़ लीन मास गिनता है। लंबाई के हिसाब से समायोजित ताकि लंबे और छोटे लोगों की तुलना बराबरी से हो।';

  @override
  String get ffmiLevel0 => 'औसत से कम';

  @override
  String get ffmiLevel1 => 'औसत';

  @override
  String get ffmiLevel2 => 'औसत से ऊपर';

  @override
  String get ffmiLevel3 => 'बहुत बढ़िया';

  @override
  String get ffmiLevel4 => 'असाधारण';

  @override
  String get rpeEffortLabel => 'मेहनत (RPE)';

  @override
  String get restRowHint => 'सेट के बीच, जब तक एक्सरसाइज़ का अपना न हो';

  @override
  String get effortRowHint => 'हर सेट पर RPE या RIR दर्ज करें';

  @override
  String get countdownHint => 'पहले सेट से पहले 3, 2, 1';

  @override
  String get keepScreenOnHint => 'ट्रेनिंग के दौरान स्क्रीन चालू रहती है';

  @override
  String get librePodsHrmSetting => 'LibrePods से AirPods हार्ट रेट चलाएँ';

  @override
  String get librePodsHrmHint =>
      'वर्कआउट के साथ आपके AirPods Pro 3 पर हार्ट रेट शुरू करता है, लाइव दिखाता है और अंत में बंद करता है';

  @override
  String get librePodsHrmMissing => 'LibrePods इंस्टॉल नहीं है, इसलिए अभी इससे कुछ नहीं होता';

  @override
  String get demoSizeRowHint => 'वर्कआउट के दौरान एक्सरसाइज़ का चित्र';

  @override
  String get demoLoopRowHint => 'एनिमेशन दोहराए या रुके';

  @override
  String get trainReminderRowHint => 'ट्रेनिंग वाले दिनों पर याद';

  @override
  String get alarmSoundRowHint => 'आराम ख़त्म होने पर क्या बजे';

  @override
  String get alarmStyleRowHint => 'साइलेंट मोड में बजे या नहीं';

  @override
  String get recommendedRowHint => 'होम पर सुझाई गई एक्सरसाइज़';

  @override
  String get weightStepSetting => 'वज़न का क़दम';

  @override
  String get weightStepHint => '− और + बटन कितना जोड़ते हैं';

  @override
  String get prBestWorkout => 'सबसे अच्छा वर्कआउट';

  @override
  String get mergeExercise => 'मिलाएँ';

  @override
  String mergeExerciseInto(String name) {
    return '$name को इसमें मिलाएँ…';
  }

  @override
  String get mergeExerciseTitle => 'एक्सरसाइज़ मिलाएँ?';

  @override
  String mergeExerciseBody(String from, String to) {
    return '\"$from\" का पूरा इतिहास \"$to\" में चला जाएगा। \"$from\" आपकी लाइब्रेरी में बनी रहेगी। यह वापस नहीं होगा।';
  }

  @override
  String get mergedToast => 'इतिहास मिला दिया';

  @override
  String get nutrition => 'न्यूट्रिशन';

  @override
  String get nutritionHomeEmpty => 'पानी, प्रोटीन और कैलोरी';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · $protein g प्रोटीन';
  }

  @override
  String get nutritionToday => 'आज';

  @override
  String get nutritionYesterday => 'कल';

  @override
  String get foodAskTitle => 'अपने बारे में थोड़ा बताएँ और अपना आँकड़ा पाएँ';

  @override
  String get foodAskBody => 'कुछ छोटे सवाल। तब तक आपको बस यह दिखेगा कि आपने क्या खाया।';

  @override
  String get foodOwnNumber => 'मुझे अपना आँकड़ा पता है';

  @override
  String get foodOwnNumberHint => 'जितनी कैलोरी का लक्ष्य रखना है, लिखें';

  @override
  String foodPlanLine(String goal, String energy) {
    return '$goal, $energy';
  }

  @override
  String get foodMore => 'इस खाने के बारे में और';

  @override
  String get foodAdded => 'जुड़ गया। कुछ और?';

  @override
  String foodRemoveAdded(String name) {
    return '$name हटाएँ';
  }

  @override
  String foodUseAmount(String unit) {
    return 'इसके बजाय $unit डालें';
  }

  @override
  String get unitGrams => 'ग्राम';

  @override
  String get epYouNew => 'आपके बारे में थोड़ा';

  @override
  String get foodUsePortions => 'इसके बजाय हिस्से गिनें';

  @override
  String foodOffStyle(String style) {
    return 'आपके खाने के तरीक़े में नहीं ($style)';
  }

  @override
  String get highTitle => 'यह ज़्यादा लग रहा है। क्या सही है?';

  @override
  String get lowTitle => 'यह कम लग रहा है। क्या सही है?';

  @override
  String typedRange(String low, String high) {
    return '$low से $high के बीच कोई संख्या लिखें';
  }

  @override
  String get typeNumber => 'संख्या लिखें';

  @override
  String waterAdded(String amount) {
    return '$amount पानी जुड़ा';
  }

  @override
  String get waterHold => 'दूसरी मात्रा के लिए दबाए रखें';

  @override
  String waterOneMore(String amount) {
    return '$amount जोड़ता है';
  }

  @override
  String get epFillIn => 'खाली लाइनें भरें';

  @override
  String epFoodsPick(int goal) {
    return 'इनमें से दो-तीन चुनें। आपको दिन में लगभग $goal g प्रोटीन चाहिए।';
  }

  @override
  String get nutritionGoals => 'रोज़ के लक्ष्य';

  @override
  String get kcalLabel => 'कैलोरी';

  @override
  String get kcalOver => 'ज़्यादा';

  @override
  String get waterLabel => 'पानी';

  @override
  String get waterDone => 'लक्ष्य पूरा';

  @override
  String get waterCustom => 'दूसरी मात्रा';

  @override
  String get glassSize => 'गिलास का आकार';

  @override
  String get supplementsLabel => 'सप्लीमेंट';

  @override
  String get suppDoctor => 'From my doctor, such as iron';

  @override
  String get supplementsEmpty => 'जोड़ने के लिए किसी पर टैप करें, या अपने लिए + पर।';

  @override
  String get supplementsOwn => 'If you take something regularly, you can add it here.';

  @override
  String get addSupplement => 'नया सप्लीमेंट';

  @override
  String get supplementNameHint => 'क्रिएटिन, विटामिन D…';

  @override
  String removeSupplementTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get removeSupplementBody => 'जिन दिनों इसे लिया चिह्नित किया, वे भी हट जाएँगे।';

  @override
  String get suppCreatine => 'क्रिएटिन';

  @override
  String get suppVitaminD => 'विटामिन D';

  @override
  String get suppOmega3 => 'ओमेगा-3';

  @override
  String get suppMagnesium => 'मैग्नीशियम';

  @override
  String get suppMultivitamin => 'मल्टीविटामिन';

  @override
  String get suppCaffeine => 'कैफ़ीन';

  @override
  String get myFoods => 'मेरा खाना';

  @override
  String get newFood => 'नया खाना';

  @override
  String get editFood => 'खाना बदलें';

  @override
  String get foodNameHint => 'व्हे प्रोटीन, ओट्स, ब्रेड…';

  @override
  String get servingLabel => 'सर्विंग';

  @override
  String get servingHint => '1 स्कूप · 30 g';

  @override
  String get perServing => 'प्रति सर्विंग';

  @override
  String get servingsLabel => 'सर्विंग';

  @override
  String get foodPhotoHint => 'सादे बैकग्राउंड पर यह स्टिकर बन जाती है।';

  @override
  String get cutoutWorking => 'काटा जा रहा है…';

  @override
  String get cutoutTry => 'बैकग्राउंड हटाएँ';

  @override
  String get cutoutKeep => 'पूरी फ़ोटो';

  @override
  String deleteFoodTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get deleteFoodBody => 'यह आपके खानों से हट जाएगा। जो पहले दर्ज किया वह बना रहेगा।';

  @override
  String get mealBreakfast => 'नाश्ता';

  @override
  String get mealLunch => 'दोपहर का खाना';

  @override
  String get mealDinner => 'रात का खाना';

  @override
  String get mealSnacks => 'स्नैक्स';

  @override
  String get nothingLogged => 'अभी कुछ दर्ज नहीं।';

  @override
  String addToMeal(String meal) {
    return 'जोड़ें: $meal';
  }

  @override
  String get quickAdd => 'जल्दी जोड़ें';

  @override
  String get quickAddHint => 'सिर्फ़ आँकड़े, खाना सेव किए बिना।';

  @override
  String get quickAddName => 'क्या था? (वैकल्पिक)';

  @override
  String get logFood => 'जोड़ें';

  @override
  String loggedToast(String meal) {
    return 'जोड़ा गया: $meal';
  }

  @override
  String get entryRemoved => 'हटाया गया';

  @override
  String get goalsFromProfile => 'मेरी प्रोफ़ाइल से गणना करें';

  @override
  String get goalsFromPlan => 'Use the numbers of My plan';

  @override
  String get goalsFromProfileHint =>
      'आपकी प्रोफ़ाइल से कैलोरी, और शरीर के हर किलो पर 1.8 g प्रोटीन व 35 मिली पानी।';

  @override
  String goalsFromProfileWhy(String g) {
    return 'Calories, $g g of protein and 35 ml of water per kg of body weight, worked out from your profile.';
  }

  @override
  String get goalsFromPlanWhy => 'Brings back the numbers of My plan.';

  @override
  String get epTitle => 'मेरा प्लान';

  @override
  String get epCardTitle => 'अपने लक्ष्य के लिए प्लान बनाएँ';

  @override
  String get epCardBody => 'कुछ सवाल, फिर आपके हिसाब से रोज़ की कैलोरी और प्रोटीन।';

  @override
  String get epCardStart => 'शुरू करें';

  @override
  String get epCardHide => 'यह कार्ड छुपाएँ';

  @override
  String get epCardReview => 'आपके प्लान में एक सुझाव है';

  @override
  String get epCardReviewBody => 'रोज़ के लक्ष्य में एक छोटा बदलाव। जब मन हो, देख लीजिए।';

  @override
  String get epRowNone => 'कुछ सवालों के जवाब दें और अपने आँकड़े पाएँ';

  @override
  String get epRowHabits => 'पहले आदतें, कोई सख़्त आँकड़े नहीं';

  @override
  String get epOnboarding => 'पूरा करें और मेरा फ़ूड प्लान बनाएँ';

  @override
  String epStep(int n, int all) {
    return 'चरण $n / $all';
  }

  @override
  String get epNext => 'आगे';

  @override
  String get epSeePlan => 'मेरा प्लान देखें';

  @override
  String get epGoalQ => 'आपको सबसे ज़्यादा क्या चाहिए?';

  @override
  String get epGoalWhy => 'इसे कभी भी बदल सकते हैं।';

  @override
  String get epGoalLose => 'फ़ैट घटाना';

  @override
  String get epGoalLoseHint => 'धीरे-धीरे, अपनी ताक़त बनाए रखते हुए';

  @override
  String get epGoalMuscle => 'मसल बनाना';

  @override
  String get epGoalMuscleHint => 'थोड़ा ज़्यादा खाना, काफ़ी प्रोटीन और ट्रेनिंग';

  @override
  String get epGoalGain => 'वज़न बढ़ाना';

  @override
  String get epGoalGainHint => 'भरपूर खाने के साथ लगातार बढ़त';

  @override
  String get epGoalRecomp => 'फ़ैट घटाना और मसल बनाना';

  @override
  String get epGoalRecompHint => 'वज़न लगभग वही रहता है, जबकि शरीर बदलता है';

  @override
  String get epGoalHealthy => 'स्वस्थ रहना';

  @override
  String get epGoalHealthyHint => 'अपना वज़न बनाए रखें और अच्छा खाएँ';

  @override
  String get epYouQ => 'क्या यह सही है?';

  @override
  String get epYouWhy =>
      'इनसे तय होता है कि आपका शरीर कितनी ऊर्जा इस्तेमाल करता है। बदलने के लिए किसी लाइन पर टैप करें।';

  @override
  String get epBodyFat => 'बॉडी फ़ैट';

  @override
  String get epBodyFatNone => 'पक्का नहीं';

  @override
  String get epBodyFatHint => 'सिर्फ़ अगर आपने इसे मापा है। इससे अनुमान और सटीक होता है।';

  @override
  String get epBodyFatClear => 'मुझे नहीं पता';

  @override
  String get epMoveQ => 'आपका ज़्यादातर दिन कैसे बीतता है?';

  @override
  String get epMoveWhy => 'ट्रेनिंग को छोड़कर बताएँ। उसके बारे में आगे पूछेंगे।';

  @override
  String get epMoveSitting => 'ज़्यादातर बैठकर';

  @override
  String get epMoveSittingHint => 'डेस्क का काम, पढ़ाई, ड्राइविंग';

  @override
  String get epMoveLight => 'थोड़ा चलना-फिरना';

  @override
  String get epMoveLightHint => 'बाहर के काम, घर का काम, ज़्यादातर दिन थोड़ी सैर';

  @override
  String get epMoveFeet => 'खड़े रहकर';

  @override
  String get epMoveFeetHint => 'पढ़ाना, दुकान का काम, नर्सिंग';

  @override
  String get epMoveHeavy => 'भारी शारीरिक काम';

  @override
  String get epMoveHeavyHint => 'खेती, निर्माण का काम, सामान ढोना';

  @override
  String get epTrainQ => 'आप कितनी बार ट्रेनिंग करते हैं?';

  @override
  String get epTrainWhy => 'ज़्यादातर हफ़्तों में जो सच में करते हैं, वही गिनें।';

  @override
  String get epTrainLog => 'आपके पिछले चार हफ़्तों से भरा गया।';

  @override
  String epTrainTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'हफ़्ते में $n बार',
      one: 'हफ़्ते में एक बार',
      zero: 'अभी ट्रेनिंग नहीं',
    );
    return '$_temp0';
  }

  @override
  String get epYearsQ => 'आप कब से वेट ट्रेनिंग कर रहे हैं?';

  @override
  String get epYearsWhy => 'शुरुआत में मसल तेज़ी से बनती है, इसलिए प्लान उसी हिसाब से बनता है।';

  @override
  String get epYearsFresh => '6 महीने से कम';

  @override
  String get epYearsSome => '6 महीने से 3 साल';

  @override
  String get epYearsLong => '3 साल से ज़्यादा';

  @override
  String get epTargetQ => 'क्या आपके मन में कोई वज़न है?';

  @override
  String get epTargetWhy => 'इसे खाली छोड़ना भी ठीक है।';

  @override
  String get epTargetNone => 'कोई लक्ष्य नहीं, बस शुरू करें';

  @override
  String get epTargetPick => 'वज़न चुनें';

  @override
  String epTargetLow(String kg) {
    return 'आपकी लंबाई के लिए यहाँ सबसे कम लक्ष्य $kg है।';
  }

  @override
  String get epTargetNoRoom =>
      'आप अपनी लंबाई के हिसाब से पहले ही निचली सीमा के पास हैं, इसलिए प्लान आपका वज़न स्थिर रखेगा।';

  @override
  String get epStyleQ => 'आप क्या खाते हैं?';

  @override
  String get epStyleWhy => 'ताकि खाने के सुझाव आपके हिसाब के हों।';

  @override
  String get epStyleAnything => 'सब कुछ';

  @override
  String get epStyleVegetarian => 'शाकाहारी';

  @override
  String get epStyleEggs => 'अंडा खाते हैं, मांस नहीं';

  @override
  String get epStyleVegan => 'वीगन';

  @override
  String get epStyleJain => 'जैन';

  @override
  String get epHealthQ => 'क्या इनमें से कुछ आप पर लागू होता है?';

  @override
  String get epHealthWhy =>
      'इससे प्लान सुरक्षित रहता है। आपका जवाब इसी फ़ोन पर रहता है, बैकअप में नहीं जाता, और आप इसे हटा सकते हैं।';

  @override
  String get epFactPregnant => 'गर्भवती हैं या स्तनपान कराती हैं';

  @override
  String get epFactEating => 'खाने से जुड़ा विकार (ईटिंग डिसऑर्डर), अभी या पहले कभी';

  @override
  String get epFactDiabetes => 'डायबिटीज़';

  @override
  String get epFactKidney => 'किडनी की बीमारी';

  @override
  String get epFactHeart => 'दिल की बीमारी';

  @override
  String get epFactPressure => 'High blood pressure or regular medicines';

  @override
  String get epFactNone => 'इनमें से कोई नहीं';

  @override
  String get epFactUnsaid => 'बताना नहीं चाहते';

  @override
  String get epPickOne => 'आगे बढ़ने के लिए एक चुनें';

  @override
  String get epResultQ => 'आपका प्लान';

  @override
  String epUses(String energy) {
    return 'आपका शरीर दिन में लगभग $energy इस्तेमाल करता है।';
  }

  @override
  String epUsesHow(String rest, String move, String train) {
    return 'आराम में लगभग $rest। आपकी दिनचर्या $move जोड़ती है, और ट्रेनिंग पूरे हफ़्ते में बाँटने पर $train।';
  }

  @override
  String get epUsesFat => 'आपके बॉडी फ़ैट को ध्यान में रखकर निकाला गया।';

  @override
  String get epPaceGentle => 'आराम से';

  @override
  String get epPaceSteady => 'स्थिर';

  @override
  String get epPaceFaster => 'थोड़ा तेज़';

  @override
  String get epHold => 'वज़न स्थिर रखें';

  @override
  String get epBest => 'सुझाया गया';

  @override
  String epPerDay(String energy) {
    return 'रोज़ $energy';
  }

  @override
  String epWeeklyLoss(String kg) {
    return 'हफ़्ते में लगभग $kg कम';
  }

  @override
  String epWeeklyGain(String kg) {
    return 'हफ़्ते में लगभग $kg ज़्यादा';
  }

  @override
  String get epWeeklySame => 'वज़न लगभग वही रहता है';

  @override
  String epReach(String kg, String from, String to) {
    return '$kg लगभग $from से $to के बीच';
  }

  @override
  String epReachLong(String kg, int n) {
    return '$kg में $n महीनों से ज़्यादा लगेंगे';
  }

  @override
  String epReachOpen(String kg, String from) {
    return '$kg $from से, शायद बाद में भी';
  }

  @override
  String get epWhyBestLose => 'तेज़ के मुक़ाबले स्थिर रफ़्तार निभाना आसान है, और इससे आपकी मसल बची रहती है।';

  @override
  String get epWhyBestGentle => 'अभी आपके लिए छोटा बदलाव सबसे अच्छा है, और छोटे बदलाव टिकते हैं।';

  @override
  String get epWhyBestGain => 'बढ़ने के लिए काफ़ी एक्स्ट्रा, पर इतना नहीं कि ज़्यादातर फ़ैट बन जाए।';

  @override
  String get epWhyBestRecomp => 'जितना आप इस्तेमाल करते हैं उससे थोड़ा कम, भरपूर प्रोटीन के साथ।';

  @override
  String get epWhyBestHold => 'लगभग उतना खाना जितना आप इस्तेमाल करते हैं, वज़न को वहीं बनाए रखता है।';

  @override
  String get epAdjust => 'आँकड़ों में आपका दिन';

  @override
  String get epAdjustHint => 'जो चाहें बदलें। हम सुरक्षित सीमा के अंदर ही रहते हैं।';

  @override
  String epWhyKcalLess(String energy) {
    return 'आपके शरीर के इस्तेमाल से $energy कम।';
  }

  @override
  String epWhyKcalMore(String energy) {
    return 'आपके शरीर के इस्तेमाल से $energy ज़्यादा।';
  }

  @override
  String get epWhyKcalSame => 'लगभग उतना ही जितना आपका शरीर इस्तेमाल करता है।';

  @override
  String epWhyProtein(String g) {
    return 'शरीर के हर किलो वज़न पर $g g। इससे पेट भरा रहता है और मसल का ध्यान रहता है।';
  }

  @override
  String epWhyProteinRef(String g, String kg) {
    return 'हर किलो पर $g g, $kg के हिसाब से, क्योंकि एक्स्ट्रा बॉडी फ़ैट को कम प्रोटीन चाहिए।';
  }

  @override
  String get epWhyProteinKidney => 'आपकी किडनी की वजह से कम रखा गया है। आपके डॉक्टर का बताया आँकड़ा पहले है।';

  @override
  String get epWhyFat => 'शरीर को हार्मोन और विटामिन के लिए कुछ फ़ैट चाहिए।';

  @override
  String get epWhyCarbs => 'आपकी बाक़ी ऊर्जा, और ट्रेनिंग के लिए ईंधन।';

  @override
  String get epWhyFiber => 'हर 1,000 kcal पर लगभग 14 g। पाचन के लिए अच्छा और पेट भरा रखता है।';

  @override
  String get epWhyWater => 'हर किलो पर लगभग 35 ml। गर्मी हो या पसीना आए तो और पिएँ।';

  @override
  String get epWaterAsk =>
      'कितना पीना है, अपने डॉक्टर से पूछें। हम आपका पानी का लक्ष्य वैसा ही रहने देते हैं।';

  @override
  String get epEstimate =>
      'यह एक अनुमान है, डॉक्टरी सलाह नहीं। असली ज़रूरत 10 प्रतिशत या ज़्यादा अलग हो सकती है, इसलिए प्लान आपके वज़न से खुद को जाँचता रहता है।';

  @override
  String get epBurnedOff =>
      'ट्रेनिंग इन आँकड़ों में पहले से गिनी गई है, इसलिए बर्न की हुई कैलोरी जोड़ना बंद कर दिया जाएगा।';

  @override
  String get epRestOff => 'हर दिन के लिए एक ही लक्ष्य आपके आराम के दिन वाले अलग लक्ष्यों की जगह लेगा।';

  @override
  String get epUse => 'यह प्लान अपनाएँ';

  @override
  String get epUsed => 'आपका प्लान सेट हो गया';

  @override
  String get epNoteMinor =>
      'आप अभी बढ़ रहे हैं, इसलिए यहाँ कैलोरी कम नहीं की गई है। अच्छी आदतें आपके ज़्यादा काम आएँगी। अगर वज़न की चिंता है, तो माता-पिता और डॉक्टर मदद कर सकते हैं।';

  @override
  String get epNotePregnant =>
      'अभी आपके शरीर को ज़्यादा ऊर्जा और देखभाल चाहिए, इसलिए यहाँ कैलोरी कम नहीं की गई है। आपके डॉक्टर या दाई बता सकते हैं कि क्या सही रहेगा।';

  @override
  String get epNoteFromCycle => 'This comes from your answer on the Cycle page.';

  @override
  String get epNoteEating =>
      'हमें बताने के लिए धन्यवाद। ईटिंग डिसऑर्डर के बाद गिनती करना मुश्किल हो सकता है, इसलिए इस प्लान में आदतें हैं, आँकड़े नहीं। भरोसेमंद डॉक्टर या डाइटीशियन सबसे अच्छी राह दिखा सकते हैं।';

  @override
  String get epNoteUnderweight =>
      'आपकी लंबाई के हिसाब से वज़न थोड़ा कम है, इसलिए यह प्लान कैलोरी कम नहीं करता। थोड़ा वज़न बढ़ने से आप ज़्यादा मज़बूत महसूस कर सकते हैं। डॉक्टर या डाइटीशियन आपकी जाँच कर सकते हैं।';

  @override
  String get epNoteUnsaid =>
      'आपने सेहत वाले सवाल का जवाब न देना चुना, इसलिए यह प्लान कैलोरी कम नहीं करता। और देखने के लिए कभी भी जवाब दे सकते हैं।';

  @override
  String get epNoteDiabetes =>
      'खाने में बदलाव से आपका ब्लड शुगर और दवा का असर बदल सकता है। शुरू करने से पहले अपने डॉक्टर से बात करें।';

  @override
  String get epNoteKidney =>
      'किडनी की बीमारी में प्रोटीन, नमक और पीने की चीज़ें मायने रखती हैं। इन आँकड़ों से पहले अपने डॉक्टर या डाइटीशियन की बात मानें।';

  @override
  String get epNoteHeart =>
      'शुरू करने से पहले यह प्लान अपने डॉक्टर को दिखाएँ, यह जानने के लिए भी कि कितना पीना है और कितनी कड़ी ट्रेनिंग करनी है।';

  @override
  String get epNotePressure =>
      'Please talk with your doctor before you change how you eat or train. Ask about your medicines too.';

  @override
  String get epNoteOlder =>
      '65 के बाद मसल बचाए रखना सबसे ज़रूरी है। हर भोजन में प्रोटीन लें, ताक़त की ट्रेनिंग करें, और वज़न घटाने से पहले डॉक्टर से बात करें।';

  @override
  String get epNoteLowRoom =>
      'आप अपनी लंबाई के हिसाब से पहले ही निचली सीमा के पास हैं, इसलिए यह प्लान आपका वज़न स्थिर रखता है।';

  @override
  String epNoteAtFloor(String energy) {
    return 'हम रोज़ $energy से नीचे नहीं जाते। कम खाने के बजाय ज़्यादा चलना रफ़्तार बढ़ाने का बेहतर तरीक़ा है।';
  }

  @override
  String epNoteTargetRaised(String kg) {
    return 'आपका लक्ष्य $kg कर दिया गया है, जो आपकी लंबाई के लिए यहाँ सबसे कम है।';
  }

  @override
  String get epNoteNeedsTraining =>
      'मसल को बढ़ने की वजह चाहिए। हफ़्ते में दो-तीन दिन ताक़त की ट्रेनिंग से यह काम करता है।';

  @override
  String get epNoteLongRoad =>
      'यह लंबा सफ़र है, और कोई बात नहीं। कुछ-कुछ महीनों के क़दमों में सोचें और बीच में स्थिर वज़न पर ब्रेक लें।';

  @override
  String get epNoteRecompSlow =>
      'हो सकता है वज़न की मशीन पर ख़ास बदलाव न दिखे। अपनी कमर, फ़ोटो और लिफ़्ट पर नज़र रखें।';

  @override
  String get epHabitsTitle => 'पहले आदतें';

  @override
  String get epHabitsBody => 'कोई सख़्त आँकड़े नहीं। एक-दो चुनें और उन्हें पनपने दें।';

  @override
  String get epHabitMeals => 'तय समय पर खाएँ, लगभग तीन भोजन और एक नाश्ता';

  @override
  String get epHabitProtein => 'हर भोजन में थोड़ा प्रोटीन लें';

  @override
  String get epHabitPlants => 'हर भोजन में कोई फल या सब्ज़ी जोड़ें';

  @override
  String get epHabitMove => 'ज़्यादातर दिन अपनी पसंद से चलें-फिरें';

  @override
  String get epHabitSleep => 'पूरी नींद लें और प्यास लगे तो पानी पिएँ';

  @override
  String get epHideNumbers => 'खाना पेज पर कैलोरी और वज़न छुपाएँ';

  @override
  String get epHideNumbersHint => 'खाना पेज पर स्लाइडर बटन से इन्हें वापस ला सकते हैं।';

  @override
  String get epToday => 'आज का आपका लक्ष्य';

  @override
  String epEditedNote(String energy) {
    return 'आपने आँकड़े खुद बदले हैं। प्लान $energy कहता है।';
  }

  @override
  String get epUsePlanNumbers => 'प्लान के आँकड़े लें';

  @override
  String get epWhyTitle => 'ये आँकड़े क्यों';

  @override
  String get epBurnedOn =>
      'बर्न कैलोरी जोड़ना चालू है। ट्रेनिंग आपके लक्ष्य में पहले से है, इसलिए वह दो बार गिनी जाती है।';

  @override
  String get epBurnedFix => 'बंद करें';

  @override
  String get epBurnedHint => 'आपके प्लान में ट्रेनिंग पहले से शामिल है, इसलिए इसे बंद रखें।';

  @override
  String get epTrainingIn =>
      'ट्रेनिंग पहले से गिनी हुई और पूरे हफ़्ते में बाँटी गई है, इसलिए इसे जोड़ने की ज़रूरत नहीं।';

  @override
  String get epTrendTitle => 'अनुमानित और असली वज़न';

  @override
  String get epExpected => 'अनुमान';

  @override
  String get epActual => 'आप';

  @override
  String get epTrendEmpty => 'हफ़्ते में दो-तीन बार वज़न दर्ज करें। दो हफ़्ते बाद दिखेगा कि कैसा चल रहा है।';

  @override
  String get epWeighIn => 'वज़न जोड़ें';

  @override
  String get epCheckTitle => 'कैसा चल रहा है';

  @override
  String epCheckEarly(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'राय बनाने से पहले $n दिन और दें। वज़न रोज़ ऊपर-नीचे होता रहता है।',
      one: 'राय बनाने से पहले एक दिन और दें।',
    );
    return '$_temp0';
  }

  @override
  String get epCheckNeed => 'तुलना के लिए हमें दस या ज़्यादा दिनों में कम से कम चार बार वज़न चाहिए।';

  @override
  String get epCheckOn => 'आप लगभग प्लान के मुताबिक़ चल रहे हैं। ऐसे ही जारी रखें।';

  @override
  String epCheckPace(String expected, String actual) {
    return 'हफ़्ते का अनुमान $expected, असल $actual।';
  }

  @override
  String epCheckLess(String energy) {
    return 'लगता है आपका शरीर हमारे अनुमान से थोड़ा कम इस्तेमाल करता है। अब से रोज़ $energy का सुझाव है।';
  }

  @override
  String epCheckMore(String energy) {
    return 'लगता है आपका शरीर हमारे अनुमान से थोड़ा ज़्यादा इस्तेमाल करता है। अब से रोज़ $energy का सुझाव है।';
  }

  @override
  String get epCheckNoLogs => 'खाने की एंट्री कम हैं, इसलिए यह सिर्फ़ वज़न पर आधारित है।';

  @override
  String epCheckGap(String logged, String target) {
    return 'आपने रोज़ लगभग $logged दर्ज किया और लक्ष्य $target है। हो सकता है आँकड़े ठीक ही हों, इसलिए अभी हम उन्हें नहीं बदलेंगे।';
  }

  @override
  String get epCheckFloor =>
      'प्रगति प्लान से धीमी है, और कम खाना सुरक्षित सीमा से नीचे ले जाएगा। थोड़ी और सैर, या एक-दो हफ़्ते स्थिर वज़न पर रहना बेहतर अगला क़दम है।';

  @override
  String epCheckLow(String energy) {
    return 'आपका लक्ष्य अभी के हमारे सुझाव से कम है। रोज़ $energy आपका वज़न स्थिर रखेगा।';
  }

  @override
  String get epCheckReached =>
      'आप अपने मन वाले वज़न तक पहुँच गए। अब उसे बनाए रखने वाला प्लान अच्छा अगला क़दम है।';

  @override
  String get epCheckHabits => 'यहाँ मापने को कुछ नहीं। आप कैसा महसूस करते हैं, यह भी अच्छा संकेत है।';

  @override
  String get epAccept => 'बदल दें';

  @override
  String get epNotNow => 'अभी नहीं';

  @override
  String get epNextPlan => 'अगला प्लान बनाएँ';

  @override
  String get epAccepted => 'लक्ष्य बदल गया';

  @override
  String get epFoodsTitle => 'प्रोटीन के आइडिया';

  @override
  String get epFoodsAbout => 'मात्रा अंदाज़े के लिए है।';

  @override
  String get epFoodsJain => 'बिना प्याज़, लहसुन और ज़मीन के नीचे उगने वाली चीज़ों के पकाएँ।';

  @override
  String epFoodLine(String amount, String energy) {
    return '$amount, $energy';
  }

  @override
  String get epChange => 'मेरे जवाब बदलें';

  @override
  String get epForget => 'मेरे सेहत वाले जवाब हटाएँ';

  @override
  String get epForgetHint => 'ये सिर्फ़ आपके फ़ोन पर हैं';

  @override
  String get epForgetBody => 'जब तक आप दोबारा जवाब नहीं देते, ऐप कम खाने का सुझाव नहीं देगा।';

  @override
  String get epForgot => 'सेहत वाले जवाब हट गए';

  @override
  String get epDelete => 'यह प्लान हटाएँ';

  @override
  String get epDeleteBody => 'जब तक आप न बदलें, आपके खाने के लक्ष्य वैसे ही रहेंगे।';

  @override
  String get kcalEaten => 'खाया';

  @override
  String get kcalRemaining => 'बाक़ी';

  @override
  String waterTapHint(String amount) {
    return 'गिलास पर टैप करें: + $amount';
  }

  @override
  String get shakeEmpty => 'अपना शेक चुनने के लिए टैप करें';

  @override
  String shakeTapHint(String name) {
    return 'टैप करें: + $name';
  }

  @override
  String get shakePick => 'आपका शेक';

  @override
  String get shakePickHint => 'शेकर पर टैप करें और यह एक बार में दर्ज हो जाएगा।';

  @override
  String get proteinLetter => 'P';

  @override
  String get carbsLetter => 'C';

  @override
  String get fatLetter => 'F';

  @override
  String get addBurnedLabel => 'जली कैलोरी जोड़ें';

  @override
  String get addBurnedHint =>
      'आपका लक्ष्य पहले से आपकी सामान्य एक्टिविटी गिनता है। इसे तभी चालू करें जब आपने खुद को बैठे रहने वाला चुना हो: यह आराम के ऊपर हर वर्कआउट में जली कैलोरी जोड़ता है।';

  @override
  String get amountLabel => 'मात्रा';

  @override
  String amountIn(String unit) {
    return 'मात्रा ($unit)';
  }

  @override
  String get bodyweightLabel => 'शरीर का वज़न';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने कॉपी हुए',
      one: '$count खाना कॉपी हुआ',
    );
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => 'जो पहले दर्ज किया वह वैसा ही रहेगा।';

  @override
  String get fiberLabel => 'फ़ाइबर';

  @override
  String get sugarLabel => 'चीनी';

  @override
  String get sodiumLabel => 'सोडियम';

  @override
  String get foodDatabase => 'खाने का डेटाबेस';

  @override
  String get kcalBurned => 'जली';

  @override
  String get mealOptions => 'भोजन के विकल्प';

  @override
  String get moreNutrients => 'फ़ाइबर, चीनी और सोडियम';

  @override
  String ofGoal(String goal, String unit) {
    return '$goal $unit में से';
  }

  @override
  String per100(String unit) {
    return 'प्रति 100 $unit';
  }

  @override
  String get perServingShort => 'प्रति सर्विंग';

  @override
  String get foodCategory => 'श्रेणी';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count नग', one: '$count नग');
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count स्लाइस',
      one: '$count स्लाइस',
    );
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count स्कूप',
      one: '$count स्कूप',
    );
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बड़े चम्मच',
      one: '$count बड़ा चम्मच',
    );
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count छोटे चम्मच',
      one: '$count छोटा चम्मच',
    );
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count कप', one: '$count कप');
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count गिलास',
      one: '$count गिलास',
    );
    return '$_temp0';
  }

  @override
  String get recentFoods => 'हाल के';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने',
      one: '$count खाना',
    );
    return '$_temp0';
  }

  @override
  String get renameLabel => 'नाम बदलें';

  @override
  String get repeatFrom => 'यहाँ से दोहराएँ';

  @override
  String get repeatNone => 'दूसरे दिनों में इस भोजन के लिए अभी कुछ दर्ज नहीं।';

  @override
  String get restDayGoals => 'आराम के दिनों के लिए अलग लक्ष्य';

  @override
  String get trainingDays => 'ट्रेनिंग के दिन';

  @override
  String get restDays => 'आराम के दिन';

  @override
  String get trainingDay => 'ट्रेनिंग का दिन';

  @override
  String get saveAsMeal => 'भोजन के रूप में सेव करें';

  @override
  String get savedMealNameHint => 'जैसे रोज़ का नाश्ता';

  @override
  String get savedMealToast => 'भोजन सेव हुआ';

  @override
  String get savedMeals => 'सेव किए भोजन';

  @override
  String get searchFoodsHint => 'खाना खोजें';

  @override
  String get searchFoodsEmpty => 'फ़ोटो के साथ 500 से ज़्यादा खाने खोजें, या अपना जोड़ें।';

  @override
  String searchFoodsNone(String query) {
    return '\"$query\" के लिए कुछ नहीं मिला। इसे अपने खाने के रूप में बनाएँ।';
  }

  @override
  String get servingWeight => 'ग्राम';

  @override
  String get weekAverage => 'इस हफ़्ते';

  @override
  String get weekAvgEnergy => 'रोज़ का औसत';

  @override
  String get weekAvgProtein => 'रोज़ का प्रोटीन';

  @override
  String get weekEnergyOnTarget => 'कैलोरी लक्ष्य पर';

  @override
  String get weekProteinOnTarget => 'प्रोटीन लक्ष्य पर';

  @override
  String weekProteinAvg(int grams) {
    return 'रोज़ $grams g प्रोटीन';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$days में से $met दिन लक्ष्य पर';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन दर्ज',
      one: '$count दिन दर्ज',
    );
    return '$_temp0';
  }

  @override
  String get weekNoData => 'अभी कुछ दर्ज नहीं';

  @override
  String get weekOnTargetHint => 'लक्ष्य पर: कैलोरी लक्ष्य के 10% के भीतर और कम से कम 90% प्रोटीन।';

  @override
  String get weightGoalLabel => 'लक्ष्य वज़न';

  @override
  String weightGoalTitle(String unit) {
    return 'लक्ष्य वज़न ($unit)';
  }

  @override
  String weightGoalLine(String weight) {
    return 'लक्ष्य $weight';
  }

  @override
  String get weightGoalNone => 'लक्ष्य तय करने के लिए दबाकर रखें';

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
  String get weightGoalReached => 'लक्ष्य पूरा';

  @override
  String weightToLose(String weight) {
    return '$weight घटाना बाक़ी';
  }

  @override
  String weightToGain(String weight) {
    return '$weight बढ़ाना बाक़ी';
  }

  @override
  String get aminoHis => 'हिस्टिडीन';

  @override
  String get aminoIle => 'आइसोल्यूसीन';

  @override
  String get aminoLeu => 'ल्यूसीन';

  @override
  String get aminoLys => 'लाइसीन';

  @override
  String get aminoSaa => 'मेथियोनीन';

  @override
  String get aminoAaa => 'फ़ेनिलएलानीन';

  @override
  String get aminoThr => 'थ्रियोनीन';

  @override
  String get aminoTrp => 'ट्रिप्टोफ़ैन';

  @override
  String get aminoVal => 'वैलीन';

  @override
  String get animalProtein => 'पशु प्रोटीन';

  @override
  String get proteinQuality => 'प्रोटीन की गुणवत्ता';

  @override
  String get qualityComplete => 'पूरा';

  @override
  String get qualityAlmost => 'लगभग पूरा';

  @override
  String get qualityIncomplete => 'अधूरा';

  @override
  String get qualityNoData => 'अभी डेटा नहीं';

  @override
  String get qualityNoDataHint => 'अपने अमीनो एसिड देखने के लिए डेटाबेस से खाना दर्ज करें।';

  @override
  String get qualityAllCovered => 'सभी नौ ज़रूरी अमीनो एसिड पूरे हैं।';

  @override
  String qualityLimiting(String amino) {
    return '$amino कम है। इससे भरपूर खाने के साथ लें।';
  }

  @override
  String qualityCoverage(int pct) {
    return 'आपके $pct% प्रोटीन पर आधारित: आपके अपने खानों में अमीनो एसिड का डेटा नहीं है।';
  }

  @override
  String get fatTypes => 'फ़ैट के प्रकार';

  @override
  String get fatSaturated => 'सैचुरेटेड';

  @override
  String get fatMono => 'मोनो';

  @override
  String get fatPoly => 'पॉली';

  @override
  String satLimitLine(String grams, int limit) {
    return 'सैचुरेटेड $grams g, अधिकतम $limit g (कैलोरी का 10%)';
  }

  @override
  String get sugarSodium => 'चीनी और सोडियम';

  @override
  String get shakeCard => 'प्रोटीन शेक';

  @override
  String get mealOther => 'भोजन';

  @override
  String get mealAdd => 'भोजन जोड़ें';

  @override
  String get mealAddHint => 'जैसे प्री-वर्कआउट';

  @override
  String get mealsOfDay => 'दिन के भोजन';

  @override
  String get mealsHint => 'जितने चाहें बनाएँ। किसी को हटाने पर उसमें दर्ज चीज़ें ऊपर वाले में चली जाती हैं।';

  @override
  String get trackersTitle => 'अपने हिसाब से बनाएँ';

  @override
  String get trackersHint => 'सिर्फ़ वही दिखाएँ जो ट्रैक करना चाहते हैं।';

  @override
  String get trackersDaily => 'रोज़ का सारांश';

  @override
  String get trackersDetail => 'विस्तार से';

  @override
  String get trackersCards => 'कार्ड';

  @override
  String get prepTitle => 'मील प्रेप';

  @override
  String get prepNewShort => 'नया बैच';

  @override
  String get prepNew => 'नया बैच';

  @override
  String get prepEdit => 'बैच बदलें';

  @override
  String get prepHint => 'पूरा बर्तन एक बार दर्ज करें, फिर थोड़ा-थोड़ा खाएँ।';

  @override
  String get prepEmpty =>
      'एक बड़ा बैच बनाया? उसे एक बार दर्ज करें और फिर बस बताएँ कि बचे हुए में से कितना खाया।';

  @override
  String get prepNameHint => 'जैसे चिकन और चावल';

  @override
  String get prepDefaultName => 'बैच';

  @override
  String get prepIngredients => 'सामग्री';

  @override
  String get prepAddIngredient => 'सामग्री जोड़ें';

  @override
  String get prepCookedWeight => 'पका हुआ वज़न';

  @override
  String prepCookedHint(String grams) {
    return 'सटीक आँकड़ों के लिए पकने के बाद बर्तन तौलें। ख़ाली छोड़ने पर कच्चा कुल ($grams g) इस्तेमाल होगा।';
  }

  @override
  String get prepNeedWeight => 'पका हुआ वज़न जोड़ें: कुछ सामग्रियों के ग्राम नहीं हैं।';

  @override
  String prepLeftOf(String left, String total) {
    return '$total में से $left बचा';
  }

  @override
  String get prepOfWhatsLeft => 'बचे हुए का %';

  @override
  String get prepAll => 'सब';

  @override
  String prepLogAmount(String grams) {
    return '$grams दर्ज करें';
  }

  @override
  String get prepWeighLeft => 'बचा हुआ तौलें';

  @override
  String get prepFinished => 'यह बैच ख़त्म हो गया।';

  @override
  String get approxValues => 'लगभग';

  @override
  String get editValues => 'मान बदलें';

  @override
  String get editValuesHint =>
      'सिर्फ़ यह एंट्री बदलती है। आगे के लिए खाना ठीक करना हो तो मेरा खाना से बदलें।';

  @override
  String get editLibraryHint => 'आपके अपने खाने के रूप में सेव, उसी फ़ोटो के साथ';

  @override
  String per100Line(String energy, String unit) {
    return 'प्रति 100 $unit $energy';
  }

  @override
  String get rawLabel => 'कच्चा';

  @override
  String get cookedLabel => 'पका हुआ';

  @override
  String get rawHint => 'पकाने से पहले का वज़न';

  @override
  String cookedHint(String factor) {
    return 'पकने के बाद का वज़न (कच्चे वज़न का ×$factor)';
  }

  @override
  String get servingsUnit => 'सर्विंग';

  @override
  String logAmount(String energy) {
    return 'दर्ज करें · $energy';
  }

  @override
  String get catFruit => 'फल';

  @override
  String get catVeg => 'सब्ज़ियाँ';

  @override
  String get catMeat => 'मांस';

  @override
  String get catFish => 'मछली';

  @override
  String get catEgg => 'अंडे';

  @override
  String get catDairy => 'डेयरी';

  @override
  String get catGrain => 'अनाज';

  @override
  String get catBakery => 'बेकरी';

  @override
  String get catLegume => 'दालें';

  @override
  String get catNut => 'मेवे';

  @override
  String get catOil => 'तेल';

  @override
  String get catPantry => 'रसोई का सामान';

  @override
  String get catDrink => 'पेय';

  @override
  String get catSauce => 'सॉस';

  @override
  String get catSpice => 'मसाले';

  @override
  String get searchFoodsPrompt => 'आपने क्या खाया?';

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
      'कोई खाना खोजें या अपने खाने की फ़ोटो लें: जो सबसे ज़्यादा दर्ज करेंगे वे यहाँ दिखेंगे।';

  @override
  String get repeatEntry => 'फिर से दर्ज करें';

  @override
  String get notifSuppChannel => 'सप्लीमेंट';

  @override
  String get notifSuppChannelWhy => 'सप्लीमेंट लेने की रोज़ की याद';

  @override
  String get energySplit => 'कैलोरी कहाँ से आती है';

  @override
  String get typicalServing => 'आम सर्विंग';

  @override
  String cookedYieldLine(String factor) {
    return 'कच्चे वज़न का $factor× होता है';
  }

  @override
  String get readyDishes => 'डिश';

  @override
  String weightLastLine(String weight) {
    return 'आख़िरी वज़न $weight';
  }

  @override
  String get proteinAnimalShort => 'पशु';

  @override
  String get proteinPlantShort => 'पौधा';

  @override
  String kcalFromMacros(String value) {
    return 'ये मैक्रोज़ लगभग $value होते हैं';
  }

  @override
  String get useValue => 'इस्तेमाल करें';

  @override
  String get suppRowHint => 'चिह्नित करने के लिए टैप · विवरण के लिए दबाकर रखें';

  @override
  String get suppPhoto => 'फ़ोटो';

  @override
  String get suppDose => 'ख़ुराक';

  @override
  String get suppDoseHint => '5 g, 2 कैप्सूल…';

  @override
  String get suppRemind => 'याद दिलाएँ';

  @override
  String mealPlanDefault(int n) {
    return 'प्लान $n';
  }

  @override
  String get mealPlansTitle => 'भोजन प्लान';

  @override
  String get mealPlanNew => 'नया प्लान';

  @override
  String fromPlan(String name) {
    return '$name से';
  }

  @override
  String get logPlan => 'दर्ज करें';

  @override
  String get planFromDay => 'यह दिन कॉपी करें';

  @override
  String get planNewHint => 'अपने दिन रूटीन की तरह प्लान करें, फिर एक टैप में पूरा भोजन दर्ज करें।';

  @override
  String get planLogDay => 'ख़ाली भोजन दर्ज करें';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n खाने दर्ज हुए',
      one: '$n खाना दर्ज हुआ',
    );
    return '$_temp0';
  }

  @override
  String get planNoPlan => 'कोई प्लान नहीं';

  @override
  String get planWeekHint => 'किसी दिन को प्लान देने के लिए उस पर टैप करें।';

  @override
  String get planDuplicate => 'कॉपी बनाएँ';

  @override
  String planDeleteTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get planDeleteBody => 'आपके दर्ज दिन वैसे ही रहेंगे।';

  @override
  String get sectionBeta => 'बीटा';

  @override
  String get nutritionBeta => 'न्यूट्रिशन';

  @override
  String get nutritionBetaHint => 'भोजन, पानी और सप्लीमेंट';

  @override
  String get nutritionAboutTitle => 'न्यूट्रिशन के बारे में';

  @override
  String get nutritionAboutSub => 'यह क्या है, और यह कभी क्या नहीं बनेगा।';

  @override
  String get nutritionAboutWhatTitle => 'आपकी ट्रेनिंग का हिस्सा';

  @override
  String get nutritionAboutWhat =>
      'वर्कआउट के ठीक बगल में भोजन, पानी, प्रोटीन और सप्लीमेंट दर्ज करने का आसान तरीक़ा। StrideLift पहले जिम ऐप है: न्यूट्रिशन इसलिए है कि सब एक जगह रहे, किसी डाइट ऐप की जगह लेने के लिए नहीं।';

  @override
  String get nutritionAboutScanTitle => 'स्कैनिंग कभी नहीं';

  @override
  String get nutritionAboutScan =>
      'बारकोड स्कैन करके हर जानकारी अपने-आप भर जाए तो आसान होता। पर उसके लिए इंटरनेट और एक बहुत बड़ा ऑनलाइन फ़ूड डेटाबेस चाहिए, और आप क्या खाते हैं वह किसी और के सर्वर पर पहुँच जाता है। वह डेटा बताता है कि आप कब खाते हैं, क्या खाते हैं और अपने शरीर का कैसे ख़याल रखते हैं, और इसका इस्तेमाल विज्ञापनों के लिए हो सकता है या बड़ी कंपनियों को दिया जा सकता है। इसीलिए स्कैनर नहीं है, और कभी नहीं होगा।';

  @override
  String get nutritionAboutLocalTitle => 'सब कुछ आपके फ़ोन पर';

  @override
  String get nutritionAboutLocal =>
      'ऐप में फ़ोटो वाले 500 से ज़्यादा खाने पहले से हैं। आप अपने खाने जोड़ सकते हैं, उनकी फ़ोटो बदल सकते हैं और मान एडिट कर सकते हैं। सब आपके फ़ोन पर रहता है, और बैकअप चालू करें तो आपके अपने Google Drive में।';

  @override
  String get nutritionAboutBetaTitle => 'अभी बीटा में';

  @override
  String get nutritionAboutIdeasTitle => 'आइडिया और सुझाव';

  @override
  String get nutritionAboutBeta =>
      'अगर कुछ कमी लगे तो GitHub पर सुझाएँ। बस स्कैनिंग या बड़ा फ़ूड डेटाबेस नहीं: आपकी प्राइवेसी के अलावा, इससे ऐप बहुत भारी हो जाएगा। न्यूट्रिशन नहीं चाहिए? सेटिंग्स में बंद करें, आपका डेटा बना रहेगा।';

  @override
  String get nutritionAboutSuggest => 'आइडिया सुझाएँ';

  @override
  String get betaAboutTitle => 'बीटा के बारे में';

  @override
  String get betaAboutWhyTitle => 'ये बीटा में क्यों हैं';

  @override
  String get betaAboutWhy =>
      'रूट और रिकवरी काम करते हैं, पर अभी नए हैं। इन्हें निखारते हुए कुछ स्क्रीन और बातें बदल सकती हैं।';

  @override
  String get betaAboutDataTitle => 'आपका डेटा सुरक्षित है';

  @override
  String get betaAboutData =>
      'यहाँ दर्ज की गई चीज़ें बाक़ी डेटा की तरह सेव होती हैं और बैकअप में जाती हैं। बीटा बंद करने से वह सिर्फ़ छुपता है: आपका डेटा बना रहता है।';

  @override
  String get betaAboutNextTitle => 'आगे क्या';

  @override
  String get betaAboutNext =>
      'हर वर्ज़न के साथ ये बेहतर होते हैं, कुछ हद तक आपकी बताई बातों से। जब ये पूरे लगने लगेंगे तो बीटा से बाहर आ जाएँगे, जैसे न्यूट्रिशन आया था।';

  @override
  String get betaAboutIdeas => 'कुछ अजीब लगा या कोई फ़ीचर चाहिए? GitHub पर बताएँ, वह सूची में जुड़ जाएगा।';

  @override
  String get nutritionAboutOk => 'ठीक है';

  @override
  String get planShare => 'शेयर करें';

  @override
  String get planImport => 'प्लान इंपोर्ट करें';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n प्लान इंपोर्ट हुए',
      one: '$n प्लान इंपोर्ट हुआ',
    );
    return '$_temp0';
  }

  @override
  String get planImportNone => 'उस फ़ाइल में कोई भोजन प्लान नहीं है।';

  @override
  String get planMoveUp => 'ऊपर ले जाएँ';

  @override
  String get planMoveDown => 'नीचे ले जाएँ';

  @override
  String get cutoutEdit => 'कटआउट सुधारें';

  @override
  String get cutoutEditHint =>
      'मिटाने या वापस लाने के लिए खींचें। किसी हिस्से को पूरा हटाने या वापस लाने के लिए उस पर टैप करें। ज़ूम के लिए पिंच करें।';

  @override
  String get cutoutErase => 'मिटाएँ';

  @override
  String get cutoutRestore => 'वापस लाएँ';

  @override
  String get cutoutReset => 'ऑटोमैटिक पर लौटें';

  @override
  String get cutoutByHand => 'हाथ से काटें';

  @override
  String notifSuppTitleFor(String names) {
    return 'लेने का समय: $names';
  }

  @override
  String get notifSuppTap => 'लेने के बाद StrideLift में टिक कर दें।';

  @override
  String get suppNoneToday => 'आज कुछ लेना नहीं है।';

  @override
  String get suppOtherDays => 'दूसरे दिन';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'हर $n दिन', one: 'हर दिन');
    return '$_temp0';
  }

  @override
  String get suppDaily => 'हर दिन';

  @override
  String suppFromDate(String date) {
    return '$date से';
  }

  @override
  String suppUntilDate(String date) {
    return '$date तक';
  }

  @override
  String get suppSomeDays => 'कुछ दिन';

  @override
  String get suppEveryShort => 'हर X दिन';

  @override
  String get suppWhen => 'कब';

  @override
  String get suppEveryLead => 'हर';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'दिन');
    return '$_temp0';
  }

  @override
  String get suppStarts => 'शुरू';

  @override
  String get suppEnds => 'ख़त्म';

  @override
  String get suppTomorrow => 'कल';

  @override
  String get suppPickDate => 'तारीख़ चुनें';

  @override
  String get suppNever => 'कभी नहीं';

  @override
  String get suppOneWeek => '1 हफ़्ते में';

  @override
  String get suppOneMonth => '1 महीने में';

  @override
  String get planPickHint => 'इस दिन का प्लान चुनें, या नया बनाएँ।';

  @override
  String planSetForDay(String day) {
    return '$day के लिए प्लान तय';
  }

  @override
  String get planSaved => 'प्लान सेव हुआ';

  @override
  String get planDiscardTitle => 'बदलाव छोड़ दें?';

  @override
  String get planDiscardBody => 'जो बदला वह सेव नहीं होगा।';

  @override
  String get planDiscard => 'छोड़ दें';

  @override
  String get planEdit => 'प्लान बदलें';

  @override
  String get planNameHint => 'प्लान का नाम';

  @override
  String get planDaysQuestion => 'कौन-से दिन?';

  @override
  String get planDaysHint => 'उन दिनों यह न्यूट्रिशन में दिखेगा ताकि एक टैप में दर्ज कर सकें।';

  @override
  String get planDaysNone => 'कम से कम एक दिन चुनें, नहीं तो यह कहीं नहीं दिखेगा।';

  @override
  String get planNothingToLog => 'वे भोजन पहले से दर्ज हैं';

  @override
  String get planSave => 'प्लान सेव करें';

  @override
  String get planToday => 'आज का प्लान';

  @override
  String get planLogRest => 'बाक़ी दर्ज करें';

  @override
  String get dishNew => 'अपनी डिश बनाएँ';

  @override
  String get dishNewHint => 'सामग्री और मात्रा चुनें, सेव करें और एक टैप में दर्ज करें।';

  @override
  String get dishEdit => 'डिश बदलें';

  @override
  String get dishNameHint => 'जैसे माँ की दाल';

  @override
  String get dishIngredients => 'सामग्री';

  @override
  String get dishEmptyHint => 'इसमें जो जाता है उसे उस मात्रा में जोड़ें जितना आमतौर पर खाते हैं।';

  @override
  String get dishSave => 'डिश सेव करें';

  @override
  String get dishNeedsName => 'इसका नाम दें';

  @override
  String get dishNeedsItems => 'कम से कम एक सामग्री जोड़ें';

  @override
  String get suppHistory => 'पिछले 14 दिन';

  @override
  String suppTakenOf(int n, int total) {
    return '$total में से $n लिए';
  }

  @override
  String get suppNoReminder => 'कोई याद नहीं';

  @override
  String get suppMarkTaken => 'लिया हुआ चिह्नित करें';

  @override
  String get suppUnmark => 'चिह्न हटाएँ';

  @override
  String get suppEdit => 'बदलें';

  @override
  String get mealMoveTo => 'यहाँ ले जाएँ';

  @override
  String get mealClear => 'भोजन ख़ाली करें';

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
  String get mealCleared => 'भोजन ख़ाली हुआ';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने ले जाए गए',
      one: '$count खाना ले जाया गया',
    );
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => 'पूरा दिन दोहराएँ';

  @override
  String createFoodNamed(String name) {
    return '“$name” बनाएँ';
  }

  @override
  String get entryDay => 'दिन';

  @override
  String get movedToDay => 'ले जाया गया';

  @override
  String get favFoodsHint => 'किसी खाने पर ☆ टैप करें';

  @override
  String get favFoodsEmpty => 'किसी भी खाने के स्टार पर टैप करें ताकि वह यहाँ एक टैप की दूरी पर रहे।';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count भोजन',
      one: '$count भोजन',
    );
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty => 'किसी भोजन को उसके ••• मेन्यू से सेव करें, या अपनी डिश बनाएँ।';

  @override
  String get sugarLimitLabel => 'चीनी की सीमा';

  @override
  String get sodiumLimitLabel => 'सोडियम की सीमा';

  @override
  String get waterOptions => 'पानी के विकल्प';

  @override
  String get waterNone => 'अभी पानी दर्ज नहीं।';

  @override
  String get waterDailyGoal => 'रोज़ का पानी';

  @override
  String get trackersScreen => 'स्क्रीन';

  @override
  String get vesselMotion => 'हिलता पानी और शेक';

  @override
  String get vesselMotionHint =>
      'स्क्रीन धीमी लगे तो बंद करें: गिलास फिर भी भरते हैं, बस हिलना बंद हो जाता है।';

  @override
  String get planFixedWeek => 'तय हफ़्ता';

  @override
  String get planRotation => 'रोटेशन';

  @override
  String get rotationTitle => 'रोटेशन';

  @override
  String get rotationHint => 'अगला वही है जो आपके पिछले वर्कआउट के बाद आता है, दिन चाहे कोई भी हो।';

  @override
  String get rotationEmpty => 'अपने रूटीन उसी क्रम में जोड़ें जिसमें करेंगे: A, B, C…';

  @override
  String rotationProgress(int done, int total) {
    return 'इस राउंड में $total में से $done पूरे';
  }

  @override
  String get rotationNext => 'अगला';

  @override
  String get rotationAdd => 'रूटीन जोड़ें';

  @override
  String get rotationPickHint => 'जिस क्रम में टैप करेंगे, उसी क्रम में जाएँगे।';

  @override
  String get rotationSkip => 'अगले पर जाएँ';

  @override
  String get rotationRestart => 'नया राउंड शुरू करें';

  @override
  String get rotationMakeNext => 'इसे अगला बनाएँ';

  @override
  String get rotationRemove => 'रोटेशन से हटाएँ';

  @override
  String rotationPlace(int n, int total) {
    return 'रोटेशन में $total में से $n';
  }

  @override
  String get moveToDay => 'दूसरे दिन ले जाएँ';

  @override
  String get moveToDayHint => 'सिर्फ़ इस बार; आपका साप्ताहिक प्लान वैसा ही रहेगा।';

  @override
  String get movedToast => 'वर्कआउट ले जाया गया';

  @override
  String get backToPlan => 'मेरे हफ़्ते पर लौटें';

  @override
  String get tomorrow => 'कल';

  @override
  String get untrainedTab => 'बिना ट्रेनिंग';

  @override
  String get untrainedRecent => 'हाल में';

  @override
  String get untrainedLong => 'काफ़ी पहले';

  @override
  String untrainedWaiting(String list) {
    return 'सबसे लंबे इंतज़ार में: $list';
  }

  @override
  String get untrainedAllRecent => 'इस हफ़्ते हर मांसपेशी पर काम हुआ। बढ़िया।';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन पहले',
      one: 'कल ट्रेन किया',
      zero: 'आज ट्रेन किया',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => 'अभी ट्रेन नहीं किया';

  @override
  String get layoutSetting => 'वर्कआउट लेआउट';

  @override
  String get layoutCards => 'कार्ड';

  @override
  String get layoutList => 'सूची';

  @override
  String get layoutHint =>
      'कार्ड एक बार में एक एक्सरसाइज़ दिखाते हैं। सूची पूरा वर्कआउट एक स्क्रीन पर, सेट दर सेट दिखाती है।';

  @override
  String get layoutRowHint => 'एक बार में एक एक्सरसाइज़, या पूरा वर्कआउट सूची में';

  @override
  String get previousCol => 'पिछला';

  @override
  String get usePrevious => 'पिछली बार के आँकड़े इस्तेमाल करें';

  @override
  String get skipShort => 'छोड़ें';

  @override
  String get moveUp => 'ऊपर ले जाएँ';

  @override
  String get moveDown => 'नीचे ले जाएँ';

  @override
  String get widgetNutritionOff => 'इस विजेट के लिए सेटिंग्स › बीटा में न्यूट्रिशन चालू करें।';

  @override
  String get widgetNutritionOffHome => 'इस विजेट के लिए सेटिंग्स › होम में न्यूट्रिशन चालू करें।';

  @override
  String get widgetPickShake => 'अपना शेक चुनें';

  @override
  String get heatRangeSetting => 'एक्टिविटी कैलेंडर';

  @override
  String get heatRangeWeeks => '12 हफ़्ते';

  @override
  String get heatRangeYear => '12 महीने';

  @override
  String get heatRangeHint =>
      '12 महीने पूरा साल दिखाता है। पीछे जाने के लिए बगल में स्वाइप करें, पहले वर्कआउट तक।';

  @override
  String get pdfPlan => 'प्लान PDF में';

  @override
  String get pdfPlanHint => 'आपके हफ़्ते और हर रूटीन वाला साफ़ पेज, प्रिंट या भेजने के लिए तैयार।';

  @override
  String get pdfExport => 'PDF में एक्सपोर्ट करें';

  @override
  String get pdfFooter => 'फ़्री और ओपन सोर्स';

  @override
  String get shakeTag => 'यह एक शेक है';

  @override
  String get shakeTagHint => 'यह आपका शेक में दिखता है';

  @override
  String get shakeNone => 'अपने शेक चिह्नित करें और यहाँ सिर्फ़ वही दिखेंगे।';

  @override
  String get shakeMarkLabel => 'शेक के रूप में चिह्नित करें';

  @override
  String get shakeNew => 'नया शेक';

  @override
  String get shakeUntag => 'शेक नहीं';

  @override
  String get pdfKicker => 'ट्रेनिंग प्लान';

  @override
  String get pdfStatDays => 'दिन / हफ़्ता';

  @override
  String get pdfStatMinutes => 'मिनट / वर्कआउट';

  @override
  String pdfMinutes(int n) {
    return '≈ $n मिनट';
  }

  @override
  String get workoutNotesTitle => 'एक्सरसाइज़ नोट्स';

  @override
  String get workoutNoteEvery => 'हर बार';

  @override
  String get workoutNoteNext => 'अगली बार';

  @override
  String get workoutNoteEveryHint =>
      'हर बार यह एक्सरसाइज़ करने पर दिखता है। सीट या पुली की सेटिंग के लिए अच्छा।';

  @override
  String get workoutNoteNextHint => 'सिर्फ़ अगली बार दिखता है, फिर चला जाता है।';

  @override
  String workoutNoteFromLast(String date) {
    return 'पिछली बार से · $date';
  }

  @override
  String get workoutNoteHint => 'सीट छेद 2 में, पुली 19 पर…';

  @override
  String get notePinWorkout => 'वर्कआउट के दौरान दिखाएँ';

  @override
  String get assistedSetting => 'असिस्टेड मशीन';

  @override
  String get assistedSettingHint =>
      'वज़न आपकी मदद करता है, तो कम बेहतर: आपके रिकॉर्ड और सुझाव नीचे जाते हैं।';

  @override
  String get assistedRecordHint => 'सबसे कम मदद';

  @override
  String get trainAgainLabel => 'अभी ट्रेनिंग नहीं हुई? फिर याद दिलाएँ';

  @override
  String get trainAgainOff => 'नहीं';

  @override
  String trainAgainAfter(int n) {
    return '+$n घं';
  }

  @override
  String get trainAgainHint => 'सिर्फ़ एक बार, और तभी जब उस दिन कोई वर्कआउट दर्ज न हो।';

  @override
  String get notifTrainAgainBody => 'आज ट्रेनिंग के लिए अभी भी समय है।';

  @override
  String get motTitleTrain1 => 'थोड़ा हिलने-डुलने का समय';

  @override
  String get motTitleTrain2 => 'शरीर को यह पसंद है';

  @override
  String get motTitleTrain3 => 'छोटी शुरुआत भी काफ़ी है';

  @override
  String get motTitleTrain4 => 'अपनी रफ़्तार से चलें';

  @override
  String get motTitleTrain5 => 'जब आप तैयार हों';

  @override
  String get motTitleTrain6 => 'एक सेशन, एक क़दम';

  @override
  String get motTitleFood1 => 'एक घूँट और एक निवाला';

  @override
  String get motTitleFood2 => 'आपके दिन का ईंधन';

  @override
  String get motTitleFood3 => 'रसोई पर एक नज़र';

  @override
  String get motTitleFood4 => 'पानी का ब्रेक';

  @override
  String get motTitleFood5 => 'अच्छा खाएँ, अच्छा महसूस करें';

  @override
  String get motTitleSleep1 => 'आराम भी ज़रूरी है';

  @override
  String get motTitleSleep2 => 'आज रात सुकून से';

  @override
  String get motTitleSleep3 => 'आराम से, धीरे-धीरे';

  @override
  String get motTitleSleep4 => 'रिकवरी मायने रखती है';

  @override
  String get motTitleSleep5 => 'खुद से प्यार से पेश आएँ';

  @override
  String get motTitleWins1 => 'छोटी जीतें जुड़ती हैं';

  @override
  String get motTitleWins2 => 'देखें आप कितना आगे आए';

  @override
  String get motTitleWins3 => 'चुपचाप तरक़्क़ी';

  @override
  String get motTitleWins4 => 'अच्छी बातों पर गौर करें';

  @override
  String get motTitleWins5 => 'सिलसिला बनाए रखें';

  @override
  String get motTrain1 => 'दस मिनट भी असली वर्कआउट है। वहीं से शुरू करें।';

  @override
  String get motTrain2 => 'ताक़त एक-एक सेट से बढ़ती है।';

  @override
  String get motTrain3 => 'अपनी पसंद की एक एक्सरसाइज़ चुनें और शुरू करें।';

  @override
  String get motTrain4 => 'छोटी सी सैर भी हाज़िरी मानी जाती है।';

  @override
  String get motTrain5 => 'पहले वार्म-अप करें। बाक़ी आसान लगेगा।';

  @override
  String get motTrain6 => 'आज की मेहनत अगले महीने वाले आप के लिए तोहफ़ा है।';

  @override
  String get motTrain7 => 'ज़रूरत हो तो हल्का करें। बस करें।';

  @override
  String get motTrain8 => 'जूते पहनना ही अक्सर सबसे मुश्किल क़दम होता है।';

  @override
  String get motTrain9 => 'परफ़ेक्ट होना ज़रूरी नहीं। शुरू करना ज़रूरी है।';

  @override
  String get motTrain10 => 'अच्छे फ़ॉर्म से एक रेप ज़्यादा आज़माएँ, या नहीं भी। दोनों ठीक हैं।';

  @override
  String get motTrain11 => 'सीढ़ियाँ, स्क्वाट या टहलना। सब आपको आगे बढ़ाता है।';

  @override
  String get motTrain12 => 'धीमे रेप्स, शांत साँस, अच्छा काम।';

  @override
  String get motTrain13 => 'प्लान आपका गाइड है, इम्तिहान नहीं।';

  @override
  String get motTrain14 => 'कामों के बीच कुछ पुश-अप दिन बना सकते हैं।';

  @override
  String get motTrain15 => 'एक अच्छा गाना लगाएँ और उसके ख़त्म होने तक थिरकें।';

  @override
  String get motTrain16 => 'अच्छा फ़ॉर्म हर बार भारी वज़न से बेहतर है।';

  @override
  String get motTrain17 => 'पैरों को स्ट्रेच करें। वही आपको हर जगह ले जाते हैं।';

  @override
  String get motTrain18 => 'किसी दोस्त को बुलाएँ। साथ में चलना हल्का लगता है।';

  @override
  String get motTrain19 => 'नए हों या पुराने, हर सेशन कुछ सिखाता है।';

  @override
  String get motTrain20 => 'खड़े हों, कंधे घुमाएँ, एक गहरी साँस लें।';

  @override
  String get motTrain21 => 'थोड़ी मेहनत, बार-बार, बहुत दूर ले जाती है।';

  @override
  String get motTrain22 => 'आसान वाला चुनें और मुस्कुराकर पूरा करें।';

  @override
  String get motTrain23 => 'आज वैसे चलें-फिरें जैसे अच्छा लगे।';

  @override
  String get motTrain24 => 'आराम से सही, पर आएँ।';

  @override
  String get motTrain25 => 'शुरू करने के लिए एक सेट काफ़ी है।';

  @override
  String get motTrain26 => 'आपकी रफ़्तार ही सही रफ़्तार है।';

  @override
  String get motTrain27 => 'छोटा शुरू करें, टिके रहें।';

  @override
  String get motTrain28 => 'थोड़ा चलें, थोड़ा बेहतर महसूस करें।';

  @override
  String get motTrain29 => 'वार्म-अप से शुरू करें।';

  @override
  String get motTrain30 => 'ताज़ी हवा और छोटी सी सैर।';

  @override
  String get motFood1 => 'अभी एक गिलास पानी, आसान सी जीत।';

  @override
  String get motFood2 => 'बोतल ऐसी जगह रखें जहाँ नज़र पड़े।';

  @override
  String get motFood3 => 'अगली थाली में कुछ रंग-बिरंगा जोड़ें।';

  @override
  String get motFood4 => 'दाल, अंडे, दही, पनीर या बीन्स से प्रोटीन बढ़ सकता है।';

  @override
  String get motFood5 => 'आज एक भोजन बैठकर, मज़े लेकर खाएँ।';

  @override
  String get motFood6 => 'मुट्ठी भर मेवे या फल बढ़िया स्नैक है।';

  @override
  String get motFood7 => 'घर का खाना भी गिना जाता है। दर्ज करें और उससे सीखें।';

  @override
  String get motFood8 => 'एक भोजन दर्ज करना अच्छी शुरुआत है।';

  @override
  String get motFood9 => 'इतना खाएँ कि दिन भर दम बना रहे।';

  @override
  String get motFood10 => 'मौसमी फल आसान और मीठा विकल्प है।';

  @override
  String get motFood11 => 'कल का लंच आज सोच लें, दिन सुकून से गुज़रेगा।';

  @override
  String get motFood12 => 'चाय का टाइम? साथ में थोड़ा पानी भी पी लें।';

  @override
  String get motFood13 => 'पहले सब्ज़ी, एक छोटी प्यारी आदत।';

  @override
  String get motFood14 => 'आज धीरे खाएँ और स्वाद लें।';

  @override
  String get motFood15 => 'बाहर गर्मी है? बार-बार घूँट लें।';

  @override
  String get motFood16 => 'खाना ईंधन भी है और ख़ुशी भी। दोनों को जगह दें।';

  @override
  String get motFood17 => 'ठीक-ठाक नाश्ता सुबह को संभाल लेता है।';

  @override
  String get motFood18 => 'इस हफ़्ते एक नई हेल्दी डिश आज़माएँ।';

  @override
  String get motFood19 => 'एक गिलास पानी पी लें।';

  @override
  String get motFood20 => 'आज एक सब्ज़ी और जोड़ें।';

  @override
  String get motFood21 => 'अपनी बोतल अभी भर लें।';

  @override
  String get motFood22 => 'अगला भोजन धीरे-धीरे मज़े से खाएँ।';

  @override
  String get motFood23 => 'फल एक प्यारा सा स्नैक है।';

  @override
  String get motFood24 => 'पहले पानी, फिर काम।';

  @override
  String get motSleep1 => 'आज रात फ़ोन थोड़ा जल्दी रख दें।';

  @override
  String get motSleep2 => 'सोने का तय समय सुबह को आसान बनाता है।';

  @override
  String get motSleep3 => 'रोशनी धीमी करें और दिन को शांत होने दें।';

  @override
  String get motSleep4 => 'तीन धीमी साँसें। मन हल्का करने के लिए काफ़ी।';

  @override
  String get motSleep5 => 'आराम के दौरान मसल मज़बूत होती है।';

  @override
  String get motSleep6 => 'नींद भी ट्रेनिंग है। उसे जगह दें।';

  @override
  String get motSleep7 => 'सोने से पहले हल्का स्ट्रेच अच्छा लगता है।';

  @override
  String get motSleep8 => 'लिखें कि नींद कैसी रही। समय के साथ पैटर्न दिखते हैं।';

  @override
  String get motSleep9 => 'व्यस्त हफ़्ता? आधा घंटा सुकून के लिए बचाएँ।';

  @override
  String get motSleep10 => 'अच्छे हफ़्ते आराम के दिनों से ही बनते हैं।';

  @override
  String get motSleep11 => 'एक और स्क्रॉल की जगह एक पन्ना पढ़ें।';

  @override
  String get motSleep12 => 'शांत शाम से कल अच्छा बनता है।';

  @override
  String get motSleep13 => 'एक मिनट बाहर धूप-रोशनी में हो आएँ।';

  @override
  String get motSleep14 => 'थके हों तो धीरे चलना समझदारी है।';

  @override
  String get motSleep15 => 'कल का बैग आज लगा लें और चैन से सोएँ।';

  @override
  String get motSleep16 => 'कैसा महसूस हो रहा है? पल भर रुककर देखें।';

  @override
  String get motSleep17 => 'साँस लेने से ज़्यादा देर तक साँस छोड़ें।';

  @override
  String get motSleep18 => 'आराम कमाना ज़रूरी नहीं, बस कर लें।';

  @override
  String get motSleep19 => 'आज की रात शांत रखें।';

  @override
  String get motSleep20 => 'जबड़ा ढीला छोड़ें और आराम करें।';

  @override
  String get motSleep21 => 'एक धीमी, गहरी साँस लें।';

  @override
  String get motSleep22 => 'सोने से पहले हल्का स्ट्रेच करें।';

  @override
  String get motSleep23 => 'आज जल्दी सोएँ? कितना अच्छा।';

  @override
  String get motSleep24 => 'धीमा होना बिल्कुल ठीक है।';

  @override
  String get motWins1 => 'आज की एक अच्छी बात लिख लें।';

  @override
  String get motWins2 => 'तरक़्क़ी आम दिनों में छुपी होती है।';

  @override
  String get motWins3 => 'एक महीना पीछे देखें। कुछ चीज़ें आसान हुई हैं।';

  @override
  String get motWins4 => 'हर एंट्री पूरी तस्वीर दिखाने में मदद करती है।';

  @override
  String get motWins5 => 'आपने यह शुरुआत की। यह बड़ी बात है।';

  @override
  String get motWins6 => 'आदत छोटे-छोटे दोहराव से बनती है।';

  @override
  String get motWins7 => 'अपना इतिहास देखें। आपकी सारी मेहनत वहाँ है।';

  @override
  String get motWins8 => 'अपनी तुलना सिर्फ़ खुद से करें।';

  @override
  String get motWins9 => 'कुछ दिन बनाने के होते हैं, कुछ बनाए रखने के।';

  @override
  String get motWins10 => 'छोटी चीज़ों का जश्न मनाएँ। वे जुड़ती जाती हैं।';

  @override
  String get motWins11 => 'इस हफ़्ते का एक प्यारा सा लक्ष्य रखें।';

  @override
  String get motWins12 => 'कैसा महसूस कर रहे हैं, लिख लें। बाद में अच्छा लगेगा।';

  @override
  String get motWins13 => 'नियमितता चुपचाप भी दमदार होती है।';

  @override
  String get motWins14 => 'पिछली बार क्या अच्छा लगा था? थोड़ा वही करें।';

  @override
  String get motWins15 => 'नया हफ़्ता हो या नया घंटा, दोनों चलेंगे।';

  @override
  String get motWins16 => 'सेहतमंद जीवन एक लंबा, प्यारा सफ़र है।';

  @override
  String get motWins17 => 'थोड़ा-थोड़ा करके बहुत हो जाता है।';

  @override
  String get motWins18 => 'आज के लिए अपने शरीर को शुक्रिया कहें।';

  @override
  String get motWins19 => 'शुरू करने के लिए आज अच्छा दिन है।';

  @override
  String get motWins20 => 'आराम से, पर चलते रहें।';

  @override
  String get motWins21 => 'एक अच्छा फ़ैसला काफ़ी है।';

  @override
  String get motWins22 => 'एक बात पर गौर करें जो आपने अच्छी की।';

  @override
  String get motWins23 => 'यहाँ आपकी मेहनत गिनी जाती है।';

  @override
  String get motWins24 => 'छोटे क़दमों पर गर्व करें।';

  @override
  String get motHeadStreak => 'आपकी स्ट्रीक जारी है';

  @override
  String motStreak1(String a) {
    return 'लगातार $a दिन हाज़िर। एक सेशन एक दिन और जोड़ देगा।';
  }

  @override
  String motStreak2(String a) {
    return 'आपकी $a दिन की स्ट्रीक चल रही है। छोटा सेशन भी गिना जाता है।';
  }

  @override
  String motStreak3(String a) {
    return 'अब तक $a दिन की स्ट्रीक। अपनी रफ़्तार से जारी रखें।';
  }

  @override
  String get motHeadOneLeft => 'इस हफ़्ते बस एक और';

  @override
  String get motOneLeft1 => 'एक और वर्कआउट से इस हफ़्ते का लक्ष्य पूरा।';

  @override
  String get motOneLeft2 => 'आपका हफ़्ते का लक्ष्य बस एक सेशन दूर है। बढ़िया।';

  @override
  String get motOneLeft3 => 'इस हफ़्ते बस एक बाक़ी। छोटा सेशन काफ़ी है।';

  @override
  String get motHeadMedal => 'एक मेडल पास है';

  @override
  String motMedal1(String a) {
    return 'आप $a मेडल के क़रीब हैं।';
  }

  @override
  String motMedal2(String a) {
    return '$a मेडल बस पहुँच में है।';
  }

  @override
  String motMedal3(String a) {
    return '$a अब दूर नहीं। यहाँ तक आना कमाल है।';
  }

  @override
  String get motHeadRecord => 'इस हफ़्ते नया बेस्ट';

  @override
  String motRecord1(String a) {
    return 'आपने $a में नया बेस्ट बनाया। यह आपकी मेहनत है।';
  }

  @override
  String motRecord2(String a) {
    return '$a: हाल में पर्सनल बेस्ट। इसका मज़ा लें।';
  }

  @override
  String motRecord3(String a) {
    return '$a पर आपकी मेहनत नए बेस्ट के रूप में रंग लाई।';
  }

  @override
  String get motHeadRun => 'अब तक की सबसे लंबी';

  @override
  String motRun1(String a) {
    return '$a आपकी अब तक की सबसे लंबी दौड़ है। शाबाश।';
  }

  @override
  String motRun2(String a) {
    return 'हाल की दौड़ में आप $a तक पहुँचे। आसान दिन अगली दौड़ की नींव हैं।';
  }

  @override
  String get motHeadFoodWeek => 'पूरा हफ़्ता दर्ज';

  @override
  String get motFoodWeek1 => 'आपने पूरे हफ़्ते खाना दर्ज किया। यह खुद की देखभाल है।';

  @override
  String get motFoodWeek2 => 'सात दिन के खाने के नोट्स। अब आप पैटर्न पहचान सकते हैं।';

  @override
  String get motHeadLastWeek => 'पिछला हफ़्ता दमदार था';

  @override
  String motLastWeek1(String a) {
    return 'पिछले हफ़्ते आपने $a बार ट्रेनिंग की। वहीं से आगे बढ़ें।';
  }

  @override
  String motLastWeek2(String a) {
    return 'पिछले हफ़्ते $a वर्कआउट। वह मेहनत आपकी है।';
  }

  @override
  String get motHeadBack => 'आपको देखकर अच्छा लगा';

  @override
  String get motBack1 => 'जब मन हो, आपका स्वागत है। आज हल्के से शुरू करें।';

  @override
  String get motBack2 => 'ब्रेक आम बात है। एक आसान सेशन अच्छी शुरुआत है।';

  @override
  String get motBack3 => 'कुछ पूरा करने की जल्दी नहीं। जहाँ हैं, वहीं से शुरू करें।';

  @override
  String get motBack4 => 'आपका इतिहास यहाँ सुरक्षित है। किसी छोटे सेशन से धीरे-धीरे लौटें।';

  @override
  String get motBack5 => 'नई शुरुआत किसी भी दिन हो सकती है। सैर एक प्यारा पहला क़दम है।';

  @override
  String get motHeadRestDay => 'आराम का दिन, प्लान के साथ';

  @override
  String get motRestDay1 => 'आज रिकवरी का दिन है। पूरा मज़ा लें।';

  @override
  String get motRestDay2 => 'सोच-समझकर आराम करना अच्छी ट्रेनिंग है।';

  @override
  String get motRestDay3 => 'आज पैर पसारना भी प्लान का हिस्सा है।';

  @override
  String get motRestDay4 => 'तय आराम से आप तरो-ताज़ा होकर लौटते हैं।';

  @override
  String get motRestDay5 => 'रिकवरी के लिए जगह निकालना बढ़िया है।';

  @override
  String get motHeadShortSleep => 'आज आराम से';

  @override
  String get motShortSleep1 => 'रात की नींद कम रही? आसान दिन भी गिना जाता है।';

  @override
  String get motShortSleep2 => 'आप थोड़ा कम सोए। अपने साथ नरमी रखें।';

  @override
  String get motShortSleep3 => 'थकान होना ठीक है। पानी, हल्की हलचल, जल्दी सोना।';

  @override
  String get motShortSleep4 => 'आज हल्का रखें और जब हो सके आराम करें।';

  @override
  String get motHeadDidToday => 'आज बढ़िया काम किया';

  @override
  String get motDidToday1 => 'आज आप आए। इस पर अच्छा महसूस करें।';

  @override
  String get motDidToday2 => 'वर्कआउट हो गया। अब पानी, खाना और आराम।';

  @override
  String get motDidToday3 => 'वह सेशन दर्ज हो गया। बहुत बढ़िया।';

  @override
  String get motDidToday4 => 'आज आपने अपना काम कर लिया। शाम का मज़ा लें।';

  @override
  String get motHeadFarewell => 'जब आप चाहें, हम यहीं हैं';

  @override
  String get motFarewell1 => 'कोई जल्दी नहीं। जब चाहें, आपका लॉग तैयार है।';

  @override
  String get motFarewell2 => 'जितना समय चाहिए, लें। जब ठीक लगे, मिलेंगे।';

  @override
  String get motFarewell3 => 'अब हम चुप रहेंगे। कभी भी लौट आएँ।';

  @override
  String get motSetting => 'मोटिवेशन';

  @override
  String get motSettingHint => 'आपकी चुनी रफ़्तार से छोटे, प्यारे संदेश।';

  @override
  String get motOn => 'संदेश भेजें';

  @override
  String get motOff => 'बंद';

  @override
  String get motHowOften => 'कितनी बार';

  @override
  String get motDaily => 'हर दिन';

  @override
  String get motTwo => 'हर 2 दिन';

  @override
  String get motTwice => 'हफ़्ते में दो बार';

  @override
  String get motWeekly => 'हफ़्ते में एक बार';

  @override
  String get motTime => 'समय';

  @override
  String get motTimeAuto => 'अपने आप';

  @override
  String get motTimeHint => '8:00 से 21:00 के बीच। रात को हमेशा ख़ामोश।';

  @override
  String get motTopics => 'विषय';

  @override
  String get motTopicTrain => 'ट्रेनिंग';

  @override
  String get motTopicFood => 'खाना और पानी';

  @override
  String get motTopicSleep => 'नींद और रिकवरी';

  @override
  String get motTopicWins => 'छोटी जीत';

  @override
  String get motDayLine => 'आज की बात';

  @override
  String get motDayLineHint => 'होम पर तारीख़ के नीचे एक हल्की सी लाइन।';

  @override
  String motNextToday(String time) {
    return 'अगला: आज $time';
  }

  @override
  String motNextTomorrow(String time) {
    return 'अगला: कल $time';
  }

  @override
  String motNextOn(String day, String time) {
    return 'अगला: $day $time';
  }

  @override
  String get motNextNone => 'अगले दो हफ़्तों में कुछ तय नहीं।';

  @override
  String get motShowNow => 'अभी एक दिखाएँ';

  @override
  String get motShown => 'भेज दिया। अपने नोटिफ़िकेशन देखें।';

  @override
  String get motBlocked => 'StrideLift के नोटिफ़िकेशन बंद हैं। अपने फ़ोन की सेटिंग्स में चालू करें।';

  @override
  String get motBlockedShort => 'नोटिफ़िकेशन बंद हैं';

  @override
  String get motAskTitle => 'कभी-कभी याद दिलाएँ?';

  @override
  String get a11yPrevExercise => 'पिछली एक्सरसाइज़';

  @override
  String get a11yNextExercise => 'अगली एक्सरसाइज़';

  @override
  String a11yHowTo(String name) {
    return '$name कैसे करें';
  }

  @override
  String a11ySet(int n) {
    return 'सेट $n';
  }

  @override
  String get a11yClearSearch => 'खोज मिटाएँ';

  @override
  String get a11yResetPicks => 'मेरे बदलाव वापस लें';

  @override
  String get a11yNewExercise => 'अपनी एक्सरसाइज़ बनाएँ';

  @override
  String get pickPush => 'छाती और बाँहें (पुश)';

  @override
  String get pickPull => 'पीठ और बाँहें (पुल)';

  @override
  String get widgetsPicture => 'विजेट की तस्वीर। इन्हें अपने फ़ोन की होम स्क्रीन से जोड़ें।';

  @override
  String get ideasLater => 'कुछ हफ़्ते ट्रेनिंग करें, फिर यहाँ आइडिया दिखेंगे।';

  @override
  String strengthBest(String weight, String value) {
    return '90 दिनों में बेस्ट: $weight, आपके वज़न का $value×';
  }

  @override
  String weekLastDays(Object days) {
    return 'पिछले $days दिन';
  }

  @override
  String get expertsTitle => 'एक्सपर्ट के लिए';

  @override
  String get startGoalTitle => 'आपको सबसे ज़्यादा क्या चाहिए?';

  @override
  String get startGoalWhy => 'इससे हम सुझाते हैं कि कहाँ से शुरू करें। बाक़ी सब भी कर सकते हैं।';

  @override
  String get startLose => 'फ़ैट घटाना';

  @override
  String get startStrong => 'ताक़तवर बनना';

  @override
  String get startRun => 'दौड़ना';

  @override
  String get startHealthy => 'स्वस्थ रहना';

  @override
  String get startTrack => 'बस हिसाब रखना';

  @override
  String get startSexNo => 'बताना नहीं चाहते';

  @override
  String get startAdd => 'जोड़ें';

  @override
  String get startNext => 'कहाँ से शुरू करें';

  @override
  String get startPlanTitle => 'मेरा प्लान';

  @override
  String get startPlanHint => 'आपके लक्ष्य के लिए खाना और कैलोरी';

  @override
  String get startRunTitle => 'दौड़ या सैर पर जाएँ';

  @override
  String get startRunHint => 'GPS से ट्रैक करें';

  @override
  String get startReadyTitle => 'बना-बनाया प्लान';

  @override
  String get startReadyHint => 'पहले से बना कोई हफ़्ता चुनें';

  @override
  String get weekOpen => 'अपना हफ़्ता सेट करें';

  @override
  String get weekNotSet => 'अभी कुछ तय नहीं';

  @override
  String get weekUseNewTitle => 'हफ़्ते के लिए नया प्लान लें?';

  @override
  String get weekUseNewBody =>
      'आपका हफ़्ता नए प्लान पर चलेगा और पुराना बंद हो जाएगा। आज से आगे के हाथ से बदले दिन मिट जाएँगे।';

  @override
  String get weekUseNew => 'नया लें';

  @override
  String get weekKeepOld => 'मेरा ही रखें';

  @override
  String get weekMuscles => 'मांसपेशियाँ या कोई खेल';

  @override
  String get weekStartFrom => 'किसी तैयार हफ़्ते से शुरू करें';

  @override
  String get motAskBody => 'एक छोटा, प्यारा संदेश। रात में कभी नहीं।';

  @override
  String get motAskNo => 'नहीं, धन्यवाद';

  @override
  String get motChannel => 'मोटिवेशन';

  @override
  String get motChannelWhy => 'आपकी चुनी रफ़्तार से प्यारे संदेश।';

  @override
  String nextDeload(int n) {
    return 'हल्का: लगातार $n वर्कआउट हर रेप के बिना';
  }

  @override
  String get historyTitle => 'इतिहास';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n वर्कआउट', one: '$n वर्कआउट');
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'इस महीने कोई वर्कआउट नहीं';

  @override
  String get historyEmptyHint => 'दूसरे महीने देखने के लिए बगल में स्वाइप करें या तीर इस्तेमाल करें।';

  @override
  String historyMore(int n) {
    return '+$n और';
  }

  @override
  String get stopwatch => 'स्टॉपवॉच';

  @override
  String get proteinSource => 'प्रोटीन का स्रोत';

  @override
  String get proteinMixedShort => 'मिश्रित';

  @override
  String get kcalActive => 'सक्रिय';

  @override
  String get kcalEstimated => 'अनुमानित';

  @override
  String get kcalYours => 'आपका मान';

  @override
  String kcalTotalRest(String value) {
    return 'कुल $value, आराम में जली कैलोरी समेत';
  }

  @override
  String get inclineLabel => 'ढलान';

  @override
  String get kcalUseOwn => 'मेरा मान इस्तेमाल करें';

  @override
  String get kcalBackToEstimate => 'अनुमान पर लौटें';

  @override
  String get kcalNeedsData => 'कैलोरी का अनुमान लगाने के लिए दूरी और समय जोड़ें';

  @override
  String get kcalHowEstimated => 'दूरी, समय, ढलान और आपके वज़न से अनुमानित (ACSM फ़ॉर्मूला)।';

  @override
  String get kcalOwnTitle => 'सक्रिय कैलोरी';

  @override
  String get planMine => 'मेरा प्लान';

  @override
  String get planNew => 'नया प्लान';

  @override
  String get planSaveWeek => 'यह हफ़्ता सेव करें';

  @override
  String get planSaveWeekHint => 'मौजूदा हफ़्ते को ऐसे प्लान के रूप में रखें जिस पर लौट सकें';

  @override
  String get planEmptyWeek => 'ख़ाली हफ़्ता शुरू करें';

  @override
  String get planEmptyWeekHint => 'आपका मौजूदा हफ़्ता प्लान के रूप में सेव रहेगा';

  @override
  String get planName => 'प्लान का नाम';

  @override
  String get planRename => 'नाम बदलें';

  @override
  String get planDelete => 'प्लान हटाएँ';

  @override
  String get plansHint => 'हफ़्ते के बदलाव चुने गए प्लान में सेव होते हैं';

  @override
  String get progression => 'प्रोग्रेशन';

  @override
  String get progManual => 'मैनुअल';

  @override
  String get progManualHint => 'कोई सुझाव नहीं: हर वज़न आप चुनते हैं।';

  @override
  String get progLinear => 'क़दम-क़दम वज़न बढ़ाएँ';

  @override
  String get progLinearHint => 'हर रेप पूरा करें और वज़न बढ़ जाता है।';

  @override
  String get progDouble => 'डबल प्रोग्रेशन';

  @override
  String get progDoubleHint => 'रेंज के ऊपर तक रेप्स बढ़ाएँ, फिर वज़न।';

  @override
  String get progVolume => 'रेप्स, सेट और वज़न';

  @override
  String get progVolumeHint => 'ऊपर तक रेप्स, फिर एक और सेट, फिर ज़्यादा वज़न।';

  @override
  String get progAmrap => 'आख़िरी सेट पूरी ताक़त से';

  @override
  String get progAmrapHint => 'आख़िरी सेट: जितने हो सकें उतने रेप्स। लक्ष्य से दोगुने हुए तो दो बार बढ़ेगा।';

  @override
  String get progStep => 'वज़न की छलाँग';

  @override
  String get progRange => 'रेप रेंज';

  @override
  String get progSets => 'सेट';

  @override
  String get progDeload => 'इसके बाद हल्का';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n चूक', one: '$n चूक');
    return '$_temp0';
  }

  @override
  String get progDeloadPct => 'इतना हल्का करें';

  @override
  String get progApply => 'अगला वर्कआउट भरें';

  @override
  String get progApplyHint => 'बंद होने पर यह सिर्फ़ सुझाव के रूप में दिखता है।';

  @override
  String get nextMoreReps => 'वही वज़न, एक रेप और';

  @override
  String get nextAddSet => 'एक सेट और';

  @override
  String get nextAmrap => 'आख़िरी सेट: जितने हो सकें';

  @override
  String leftAfterKcal(String kcal) {
    return 'आपके पास $kcal बचेंगी';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return 'आपके पास $kcal और $grams g प्रोटीन बचेगा';
  }

  @override
  String leftAfterOver(String kcal) {
    return 'लक्ष्य से $kcal ज़्यादा';
  }

  @override
  String perDayUnit(String unit) {
    return 'रोज़ $unit';
  }

  @override
  String get byZone => 'हिस्से के हिसाब से';

  @override
  String get importAlreadyHave =>
      'ये रूटीन पहले से आपके पास हैं। इन्हें कॉपी के रूप में फिर से जोड़ सकते हैं।';

  @override
  String get importAsCopy => 'कॉपी के रूप में जोड़ें';

  @override
  String get routineExerciseNote => 'रूटीन नोट';

  @override
  String get importRoutineNotes => 'रूटीन के छूटे हुए नोट जोड़ें';

  @override
  String get routineNotesAdded => 'रूटीन नोट जोड़ दिए गए';

  @override
  String get importOwned => 'पहले से आपका';

  @override
  String get setDuplicated => 'सेट की कॉपी बनी';

  @override
  String get setTypeCluster => 'क्लस्टर';

  @override
  String get setTypeClusterInfo => 'एक सेट छोटे-छोटे हिस्सों में, बीच में 15–30 सेकंड। कुल रेप्स दर्ज करें।';

  @override
  String timesBodyweight(String value) {
    return 'आपके वज़न का $value×';
  }

  @override
  String get archiveRoutine => 'रूटीन आर्काइव करें';

  @override
  String get routineArchived => 'रूटीन आर्काइव हुआ';

  @override
  String get archivedRoutines => 'आर्काइव';

  @override
  String get autoBackup => 'ऑटो बैकअप';

  @override
  String get autoBackupHint =>
      'आपके सारे डेटा वाली एक ZIP आपके चुने फ़ोल्डर में सेव करता है। फ़ोन के बाहर कॉपी रखने के लिए Nextcloud, Syncthing या कोई भी सिंक ऐप उस फ़ोल्डर पर लगाएँ।';

  @override
  String get autoBackupFolder => 'फ़ोल्डर चुनें';

  @override
  String get autoBackupNoFolder => 'अभी कोई फ़ोल्डर नहीं';

  @override
  String get autoBackupOff => 'बंद';

  @override
  String get autoBackupWorkout => 'हर वर्कआउट के बाद';

  @override
  String get autoBackupDaily => 'दिन में एक बार';

  @override
  String get autoBackupWeekly => 'हफ़्ते में एक बार';

  @override
  String get autoBackupOnLeave => 'ऐप से बाहर जाने पर';

  @override
  String get autoBackupKeep => 'रखी जाने वाली कॉपी';

  @override
  String get autoBackupNow => 'अभी बैकअप लें';

  @override
  String autoBackupLast(String when) {
    return 'आख़िरी बैकअप $when';
  }

  @override
  String get autoBackupNever => 'अभी कोई बैकअप नहीं';

  @override
  String get autoBackupLost => 'आख़िरी बैकअप सेव नहीं हो सका। फ़ोल्डर फिर से चुनें।';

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
  String get autoBackupSaved => 'बैकअप सेव हुआ';

  @override
  String get prepPortions => 'हिस्से';

  @override
  String get rotationAddRest => 'आराम का दिन जोड़ें';

  @override
  String get rotationRestHint => 'अगले दिन अपने-आप आगे बढ़ता है';

  @override
  String get rotationRestToday => 'आज';

  @override
  String get rotationSkipRest => 'यह आराम का दिन छोड़ें';

  @override
  String rotationRestUpNext(String name) {
    return 'अगला: $name';
  }

  @override
  String get trainAnyway => 'फिर भी ट्रेनिंग करें';

  @override
  String get healthTitle => 'सेहत';

  @override
  String get connectHealthTitle => 'हेल्थ ऐप जोड़ें';

  @override
  String get connectHealthHint => 'Samsung Health, Google Fit और दूसरे';

  @override
  String get connectIntro =>
      'दूसरे ऐप Health Connect के ज़रिए StrideLift से क़दम, नींद, हार्ट रेट, वज़न और वर्कआउट शेयर कर सकते हैं। यह Android का हिस्सा है।';

  @override
  String get connectReady => 'Health Connect तैयार है';

  @override
  String get connectNoneAllowed => 'अभी किसी चीज़ की अनुमति नहीं है। नीचे जो चाहें चालू करें।';

  @override
  String connectAllowed(String list) {
    return 'अनुमति है: $list';
  }

  @override
  String get connectOldTitle => 'Android 14 या नया चाहिए';

  @override
  String get connectOldBody =>
      'StrideLift सिर्फ़ Android 14 और नए पर Health Connect इस्तेमाल कर सकता है। इस फ़ोन पर दूसरे हेल्थ ऐप अभी इसके साथ शेयर नहीं कर सकते। यहाँ दर्ज की गई हर चीज़ फिर भी काम करती है।';

  @override
  String get connectMissingTitle => 'Health Connect उपलब्ध नहीं है';

  @override
  String get connectMissingBody => 'अपने फ़ोन में सिस्टम अपडेट देखें, फिर यहाँ लौटें।';

  @override
  String get connectSettings => 'सेटिंग्स खोलें';

  @override
  String get connectNoSettings => 'खोल नहीं पाए। अपने फ़ोन की सेटिंग्स में Health Connect खोजें।';

  @override
  String get connectApps => 'हेल्थ ऐप';

  @override
  String get connectNoApps =>
      'हमें कोई जाना-पहचाना हेल्थ ऐप नहीं मिला। Health Connect से शेयर करने वाला कोई भी ऐप चलेगा।';

  @override
  String get connectInstalled => 'इंस्टॉल है';

  @override
  String get connectNotInstalled => 'इंस्टॉल नहीं';

  @override
  String connectOpenStep(String app) {
    return '$app खोलें।';
  }

  @override
  String connectOpen(String app) {
    return '$app खोलें';
  }

  @override
  String get connectSamsungStep => 'Settings में जाएँ, फिर Health Connect।';

  @override
  String get connectFitStep =>
      'अपनी प्रोफ़ाइल खोलें, सेटिंग्स के गियर पर टैप करें और Health Connect सिंक चालू करें।';

  @override
  String get connectMotoStep =>
      'Moto Watch: उसकी सेटिंग्स में Health Connect खोजें। वहाँ न हो तो वह अभी शेयर नहीं कर सकता।';

  @override
  String connectOtherStep(String app) {
    return '$app: उसकी सेटिंग्स में Health Connect खोजें। वहाँ न हो तो वह अभी शेयर नहीं कर सकता।';
  }

  @override
  String get connectAllowStep => 'जो शेयर करना है उसकी अनुमति दें, फिर लौटकर \"अभी जाँचें\" पर टैप करें।';

  @override
  String get connectSamsungNote =>
      'कभी-कभी क़दम नहीं आते। ऐसा हो तो देखें कि Steps की अनुमति है, फिर एक बार Samsung Health खोलें और दोबारा जाँचें।';

  @override
  String get connectWhat => 'क्या आता-जाता है';

  @override
  String get connectWhatSteps => 'क़दम';

  @override
  String get connectWhatHeart => 'हार्ट रेट';

  @override
  String get connectWhatSleep => 'नींद';

  @override
  String get connectWhatWeight => 'वज़न';

  @override
  String get connectWhatImport => 'वर्कआउट इंपोर्ट करें';

  @override
  String get connectWhatSend => 'वर्कआउट भेजें';

  @override
  String get connectStepsHint => 'आपके रोज़ के क़दमों की गिनती';

  @override
  String get connectHeartHint => 'रोज़ का और वर्कआउट के दौरान का हार्ट रेट';

  @override
  String get connectSleepHint => 'आप कितनी देर सोए';

  @override
  String get connectWeightHint => 'आपकी वज़न मशीन या दूसरे ऐप से वज़न';

  @override
  String get connectImportHint => 'घड़ी या दूसरे ऐप के वर्कआउट। जो पहले से हैं वे छोड़ दिए जाते हैं।';

  @override
  String get connectSendHint => 'आपके StrideLift वर्कआउट, ताकि दूसरे ऐप उन्हें देख सकें';

  @override
  String get connectCheck => 'अभी जाँचें';

  @override
  String get connectChecking => 'जाँच रहे हैं';

  @override
  String get connectNothing =>
      'अभी कुछ नहीं आया। देखें कि दूसरा ऐप Health Connect से शेयर करता है और ऊपर कोई स्विच चालू है।';

  @override
  String connectArrived(String list) {
    return 'पिछले 7 दिनों में आया: $list।';
  }

  @override
  String connectSteps(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन के क़दम',
      one: '$n दिन के क़दम',
    );
    return '$_temp0';
  }

  @override
  String connectWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n वर्कआउट', one: '$n वर्कआउट');
    return '$_temp0';
  }

  @override
  String connectHeart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन का हार्ट रेट',
      one: '$n दिन का हार्ट रेट',
    );
    return '$_temp0';
  }

  @override
  String connectSleep(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रातों की नींद',
      one: '$n रात की नींद',
    );
    return '$_temp0';
  }

  @override
  String connectWeighIns(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n वज़न एंट्री',
      one: '$n वज़न एंट्री',
    );
    return '$_temp0';
  }

  @override
  String connectAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n नए वर्कआउट जुड़े।',
      one: '$n नया वर्कआउट जुड़ा।',
    );
    return '$_temp0';
  }

  @override
  String get healthSetting => 'सेहत का डेटा';

  @override
  String get healthSettingHint => 'प्रगति में Health Connect का डेटा';

  @override
  String get healthPickTitle => 'सेहत का डेटा';

  @override
  String get healthPickHint =>
      'चुनें कि Health Connect से क्या लाना है। Android हर एक के लिए एक बार पूछता है। इसे सिर्फ़ पढ़ा जाता है। यह आपके फ़ोन पर रहता है, और बैकअप चालू करें तो आपके अपने Google Drive में।';

  @override
  String get healthGroupHeart => 'दिल';

  @override
  String get healthGroupVitals => 'वाइटल्स';

  @override
  String get healthGroupActivity => 'एक्टिविटी';

  @override
  String get healthRestingHr => 'आराम की धड़कन';

  @override
  String get healthHeartRate => 'औसत धड़कन';

  @override
  String get healthHrv => 'धड़कन में बदलाव (HRV)';

  @override
  String get healthSpo2 => 'ख़ून में ऑक्सीजन';

  @override
  String get healthRespiration => 'साँस की दर';

  @override
  String get healthBloodPressure => 'ब्लड प्रेशर';

  @override
  String get healthTemperature => 'शरीर का तापमान';

  @override
  String get healthSleep => 'नींद';

  @override
  String get healthDistance => 'दूरी';

  @override
  String get healthFloors => 'चढ़ी मंज़िलें';

  @override
  String get healthElevation => 'चढ़ी ऊँचाई';

  @override
  String get healthActiveKcal => 'सक्रिय कैलोरी';

  @override
  String get healthNoData => 'अभी डेटा नहीं';

  @override
  String get healthReadFailed => 'पढ़ा नहीं जा सका';

  @override
  String get healthAllow => 'अनुमति के लिए टैप करें';

  @override
  String get healthLast7 => 'पिछले 7 दिन';

  @override
  String get healthAvg30 => '30 दिन का औसत';

  @override
  String get healthLow => 'सबसे कम';

  @override
  String get healthHigh => 'सबसे ज़्यादा';

  @override
  String get healthFrom => 'Health Connect से · पिछले 30 दिन';

  @override
  String get healthBpm => 'bpm';

  @override
  String get healthBreaths => 'साँस/मिनट';

  @override
  String get weekTab => 'हफ़्ता';

  @override
  String get muscleSetsList => 'हर मांसपेशी के सेट';

  @override
  String get fatTrans => 'ट्रांस';

  @override
  String get fatTypesHint => 'वैकल्पिक। जो लेबल पर न लिखा हो उसे ख़ाली छोड़ दें।';

  @override
  String get sessionPhotos => 'वर्कआउट की फ़ोटो';

  @override
  String get sessionPhotosAdd => 'फ़ोटो जोड़ें';

  @override
  String get sessionPhotosHint => 'ये आपकी फ़ोटो में भी रखी जाती हैं।';

  @override
  String get ladderTitle => 'प्रोग्रेशन';

  @override
  String get ladderHint =>
      'क़दमों को सबसे आसान से सबसे कठिन क्रम में रखें। जब लगातार दो सेशन में 8 के 3 सेट करेंगे (धीमे वालों में 5), StrideLift अगला क़दम सुझाएगा।';

  @override
  String get ladderBuiltIn =>
      'ऐप के प्रोग्रेशन से शुरू होता है। क़दम जोड़ें, हटाएँ या क्रम बदलें और यह इस रूटीन का अपना बन जाता है।';

  @override
  String get ladderNone => 'अभी कोई नहीं। बनाने के लिए टैप करें।';

  @override
  String ladderStep(int n, int total) {
    return 'क़दम $n / $total';
  }

  @override
  String get ladderAdd => 'क़दम जोड़ें';

  @override
  String get ladderInRoutine => 'रूटीन में';

  @override
  String get ladderClear => 'ऐप का प्रोग्रेशन इस्तेमाल करें';

  @override
  String get ladderPick => 'क़दम चुनें';

  @override
  String get periodWeek => 'इस हफ़्ते';

  @override
  String get periodMonth => 'इस महीने';

  @override
  String get periodYear => 'इस साल';

  @override
  String get periodAll => 'अब तक';

  @override
  String get settingsSearch => 'सेटिंग्स खोजें';

  @override
  String get settingsNoResults => 'इस नाम की कोई सेटिंग नहीं';

  @override
  String get settingsGroupApp => 'आपका ऐप';

  @override
  String get settingsGroupHome => 'होम और अतिरिक्त';

  @override
  String get settingsGroupData => 'डेटा और मदद';

  @override
  String get healthAllowAll => 'सब चालू करें';

  @override
  String get healthSeeAll => 'सब देखें';

  @override
  String get healthPinTitle => 'कार्ड पर';

  @override
  String get healthPinHint => 'प्रगति कार्ड के लिए 3 तक चुनें।';

  @override
  String get blurSetting => 'ब्लर इफ़ेक्ट';

  @override
  String get blurSettingHint => 'फ़ोन धीमा लगे तो बंद करें';

  @override
  String get lowEndTitle => 'आपके फ़ोन में मेमोरी कम है';

  @override
  String get lowEndBody =>
      'ब्लर बंद करने से इस पर सब कुछ ज़्यादा स्मूद चलता है। इसे सेटिंग्स → सामान्य में वापस ला सकते हैं।';

  @override
  String get lowEndOff => 'ब्लर बंद करें';

  @override
  String get lowEndKeep => 'रहने दें';

  @override
  String get momentsThisMonth => 'इस महीने';

  @override
  String get momentsDays => 'फ़ोटो वाले दिन';

  @override
  String get awardsPick => 'अपनी प्रोफ़ाइल के लिए चुनें';

  @override
  String get awardsPickHint => 'जिन्हें प्रोफ़ाइल पर चाहते हैं उन पर टैप करें';

  @override
  String get gymPassPicture => 'कोड की तस्वीर सेव करें';

  @override
  String get gymPassPictureHint =>
      'उन कोड के लिए जिन्हें ऐप नहीं पढ़ पाता: यह आपकी फ़ोटो पूरी ब्राइटनेस पर दिखाता है';

  @override
  String get gymPassPictureFormat => 'फ़ोटो';

  @override
  String get gymPassUsePicture => 'फ़ोटो सेव करें';

  @override
  String get gymPassChangePicture => 'फ़ोटो बदलें';

  @override
  String get cropTitle => 'कोड क्रॉप करें';

  @override
  String get cropHint => 'कोनों को खींचें ताकि अंदर सिर्फ़ कोड रहे';

  @override
  String get rotatePhoto => 'घुमाएँ';

  @override
  String get cardioNoSets => 'कार्डियो हर मांसपेशी के साप्ताहिक सेट में नहीं जुड़ता';

  @override
  String get countsAsWater => 'पानी में गिना जाता है';

  @override
  String get countsAsWaterHint => 'पानी से बने शेक के लिए: इसे दर्ज करने से आपका पानी भी बढ़ता है';

  @override
  String get waterPerServing => 'प्रति सर्विंग पानी';

  @override
  String get estOneRm => 'सबसे भारी सिंगल लिफ़्ट (अनुमान)';

  @override
  String get newInWorkout => 'इस वर्कआउट में नया';

  @override
  String newInWorkoutHint(String routine) {
    return 'अभी किए सेट के साथ इसे $routine में जोड़ें। बाक़ी रूटीन वैसा ही रहेगा।';
  }

  @override
  String get addedToRoutine => 'जोड़ा गया';

  @override
  String get addShort => 'जोड़ें';

  @override
  String get allTimeLifted => 'उठाया';

  @override
  String get pctBodyweight => '% शरीर का वज़न';

  @override
  String get ofBodyweight => 'आपके वज़न का';

  @override
  String get recoveryStateMid => 'रिकवर हो रही है';

  @override
  String get recoveryStateReady => 'तैयार';

  @override
  String recoveringIn(String time) {
    return '$time में रिकवर';
  }

  @override
  String readyIn(String time) {
    return '$time में तैयार';
  }

  @override
  String get recoveryReadyNow => 'फिर से ट्रेनिंग के लिए तैयार';

  @override
  String get restAfterThisSet => 'इस सेट के बाद आराम';

  @override
  String restUsual(String time) {
    return 'आमतौर पर: $time';
  }

  @override
  String get restJustToday => 'सिर्फ़ इस सेट के लिए, आज';

  @override
  String get restUseUsual => 'सामान्य आराम पर लौटें';

  @override
  String get restChange => 'बदलें';

  @override
  String get noRestTimer => 'टाइमर नहीं';

  @override
  String get sessionMuscles => 'इस वर्कआउट की मांसपेशियाँ';

  @override
  String get sessionMusclesHint =>
      'हल्की यानी अभी बाक़ी, चमकीली यानी हो गई। हर मांसपेशी के सेट, सहायक वाली आधी गिनी जाती हैं।';

  @override
  String get miniBodySetting => 'रूटीन पर छोटा बॉडी मैप';

  @override
  String get miniBodySettingHint => 'हर रूटीन किन मांसपेशियों पर काम करता है';

  @override
  String get balanceTitle => 'ताक़त का संतुलन';

  @override
  String get balanceWhy => 'यह कैसे काम करता है';

  @override
  String get balanceGood => 'आपके मुख्य लिफ़्ट संतुलन में हैं';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift पीछे है: बराबर होने के लिए लगभग $gap';
  }

  @override
  String get balanceHint =>
      'पिछले 4 महीनों के अनुमानित 1RM की तुलना क्लासिक अनुपात से करता है: स्क्वाट 100%, डेडलिफ़्ट 120%, बेंच 75%, रो 52%, ओवरहेड प्रेस 45%। जो लिफ़्ट बाक़ियों से बहुत नीचे हो, वह आमतौर पर कमज़ोर कड़ी होती है जिस पर और काम चाहिए।';

  @override
  String get balanceEven => 'संतुलन में';

  @override
  String get balanceBehindShort => 'पीछे';

  @override
  String get balanceAheadShort => 'आगे';

  @override
  String get holdProgress => 'समय से प्रगति';

  @override
  String get holdProgressHint => 'हर सेट होल्ड करने पर सेकंड जोड़ता है';

  @override
  String holdProgressOn(int s) {
    return 'हर सेट होल्ड करने पर हर बार +$s सेकंड';
  }

  @override
  String get paceTitle => 'साप्ताहिक रफ़्तार';

  @override
  String get paceOn => 'रफ़्तार सही';

  @override
  String get paceTooFast => 'आपकी तय रेंज से तेज़';

  @override
  String get paceTooSlow => 'आपकी तय रेंज से धीमी';

  @override
  String get paceWrongWay => 'उल्टी दिशा में';

  @override
  String get paceDrifting => 'बनाए रखने की सीमा से ज़्यादा बदल रहा है';

  @override
  String get paceSetAim => 'अपना लक्ष्य तय करने के लिए टैप करें';

  @override
  String get paceBasis => 'पिछले 3 हफ़्तों के वज़न का रुझान, ताकि एक नमकीन डिनर इसे धोखा न दे सके।';

  @override
  String get paceAimTitle => 'आपका लक्ष्य क्या है?';

  @override
  String get paceAimHint => 'कार्ड बताता है कि आपकी साप्ताहिक रफ़्तार उससे मेल खाती है या नहीं';

  @override
  String get paceLose => 'घटाना';

  @override
  String get paceHold => 'बनाए रखना';

  @override
  String get paceGain => 'बढ़ाना';

  @override
  String get paceAuto => 'ऑटोमैटिक';

  @override
  String get paceLoseRange => 'हफ़्ते में वज़न का 0.5 से 1%';

  @override
  String get paceHoldRange => 'हफ़्ते में 0.25% के भीतर';

  @override
  String get paceGainRange => 'हफ़्ते में वज़न का 0.25 से 0.5%';

  @override
  String get paceAutoHint => 'आपके लक्ष्य वज़न से';

  @override
  String get weekShort => 'हफ़्ता';

  @override
  String get weightStack => 'वेट स्टैक';

  @override
  String get weightStackHint =>
      'इस मशीन में सच में मौजूद वज़न। + और − बटन, प्रोग्रेशन और डीलोड सिर्फ़ इन्हीं पर आते हैं।';

  @override
  String get weightStackOff => 'बंद: सामान्य वज़न के क़दम';

  @override
  String get stackFrom => 'से';

  @override
  String get stackTo => 'तक';

  @override
  String get stackEvery => 'हर';

  @override
  String get stackFill => 'स्टैक भरें';

  @override
  String get stackTapToFix => 'कोई अजीब वज़न ठीक करने या हटाने के लिए उस पर टैप करें।';

  @override
  String get stackAddWeight => 'वज़न जोड़ें';

  @override
  String get stackEditWeight => 'पिन पर वज़न';

  @override
  String get stackClear => 'स्टैक हटाएँ';

  @override
  String stackCount(int n) {
    return '$n वज़न';
  }

  @override
  String get healthLinksTitle => 'आपके वर्कआउट के साथ';

  @override
  String get healthLinkHeart => 'घड़ी से धड़कन';

  @override
  String get healthLinkHeartHint => 'हर वर्कआउट की औसत और सबसे ऊँची धड़कन, जिस भी घड़ी ने रिकॉर्ड की';

  @override
  String get healthLinkWorkouts => 'आपकी घड़ी के वर्कआउट';

  @override
  String get healthLinkWorkoutsHint =>
      'पिछले 30 दिनों की दौड़, साइकिलिंग, तैराकी और खेल। यहाँ दर्ज किया हुआ कभी दोबारा नहीं जुड़ता।';

  @override
  String get healthLinkWeight => 'दूसरे ऐप्स से वज़न';

  @override
  String get healthLinkWeightHint =>
      'पिछले 30 दिनों के आपके स्केल के वज़न। आपका टाइप किया हुआ कभी नहीं बदलता।';

  @override
  String get healthLinkDenied => 'Health Connect ने अनुमति नहीं दी';

  @override
  String get healthOpenSettings => 'खोलें';

  @override
  String hrMaxShort(int bpm) {
    return 'अधिकतम $bpm';
  }

  @override
  String get setNote => 'इस सेट का नोट';

  @override
  String get setNoteHint => 'ग्रिप, दर्द, कोई काम की टिप…';

  @override
  String setNoteLast(String note) {
    return 'पिछली बार: $note';
  }

  @override
  String get lastTimeNotes => 'पिछली बार';

  @override
  String setNoteLine(int n, String note) {
    return 'सेट $n · $note';
  }

  @override
  String get newMeasure => 'नया माप';

  @override
  String get newMeasureHint => 'जो भी ट्रैक करना हो: कलाई, आराम की नब्ज़, शरीर का पानी…';

  @override
  String get measureKindLength => 'लंबाई';

  @override
  String get measureKindLengthHint => 'सेमी या इंच में, बाक़ियों की तरह';

  @override
  String get measureKindOther => 'अन्य';

  @override
  String get measureKindOtherHint => 'अपनी इकाई के साथ';

  @override
  String get measureUnit => 'इकाई';

  @override
  String get measureUnitHint => 'मिमी, bpm, किलो…';

  @override
  String get measureNameHint => 'कलाई, आराम की नब्ज़…';

  @override
  String get measureRename => 'नाम बदलें';

  @override
  String measureDeleteTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get measureDeleteBody => 'इसके लिए दर्ज हर मान भी हट जाएगा।';

  @override
  String get measureDelete => 'यह माप हटाएँ';

  @override
  String get measureEvery => 'मापने की याद दिलाएँ';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n दिन में', one: 'कल', zero: 'आज');
    return '$_temp0';
  }

  @override
  String get measureDueNow => 'मापने का समय';

  @override
  String get notifMeasureChannel => 'शरीर के माप';

  @override
  String get notifMeasureChannelWhy => 'फिर से मापने का समय होने पर याद दिलाता है।';

  @override
  String get notifMeasureTitle => 'मापने का समय';

  @override
  String notifMeasureBody(int n) {
    return 'पिछली बार से $n दिन। वही जगह, दिन का वही समय।';
  }

  @override
  String get healthLinkWrite => 'अपने वर्कआउट सेव करें';

  @override
  String get healthLinkWriteHint =>
      'हर पूरा वर्कआउट अपने समय और प्रकार के साथ Health Connect में जाता है, ताकि दूसरे ऐप भी उसे गिनें। पिछले 30 दिन भी भेजता है।';

  @override
  String get healthWorkoutTitle => 'वर्कआउट';

  @override
  String get circuits => 'समय वाले सर्किट';

  @override
  String get circuitsHint => 'घड़ी के हिसाब से काम और आराम, राउंड दर राउंड';

  @override
  String get newCircuit => 'नया सर्किट';

  @override
  String get editCircuit => 'सर्किट बदलें';

  @override
  String get circuitDefaultName => 'सर्किट';

  @override
  String get circuitNameHint => 'नाम, जैसे कोर फ़िनिशर';

  @override
  String get circuitRounds => 'राउंड';

  @override
  String get circuitRoundRest => 'राउंड के बीच आराम';

  @override
  String get circuitWork => 'काम';

  @override
  String get circuitRest => 'आराम';

  @override
  String get circuitAdd => 'एक्सरसाइज़ जोड़ें';

  @override
  String get circuitEmpty =>
      'एक्सरसाइज़ उसी क्रम में जोड़ें जिसमें करेंगे। एक को दो बार रख सकते हैं, जैसे हर तरफ़ के लिए साइड प्लैंक।';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps एक्सरसाइज़',
      one: '$steps एक्सरसाइज़',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds राउंड',
      one: '$steps राउंड',
    );
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => 'शुरू करें';

  @override
  String get circuitGetReady => 'तैयार हो जाएँ';

  @override
  String circuitRoundOf(int n, int total) {
    return 'राउंड $n / $total';
  }

  @override
  String circuitNext(String name) {
    return 'अगला: $name';
  }

  @override
  String get circuitFinishLine => 'बस यह आख़िरी, फिर ख़त्म';

  @override
  String get circuitDone => 'सर्किट पूरा';

  @override
  String circuitDoneBody(String time) {
    return '$time · इतिहास में सेव';
  }

  @override
  String get circuitStopTitle => 'सर्किट रोकें?';

  @override
  String get circuitStopBody => 'अब तक जो किया वह इतिहास में सेव हो जाएगा।';

  @override
  String get circuitStop => 'रोकें';

  @override
  String get circuitKeepGoing => 'जारी रखें';

  @override
  String circuitDeleteTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get circuitDeleteBody => 'इससे किए गए वर्कआउट इतिहास में बने रहेंगे।';

  @override
  String get circuitPickExercise => 'एक्सरसाइज़ चुनें';

  @override
  String get circuitNoSteps => 'कम से कम एक एक्सरसाइज़ जोड़ें';

  @override
  String get circuitPrevious => 'पिछला';

  @override
  String get circuitUpNext => 'अगला';

  @override
  String get foodGroupNew => 'नई श्रेणी';

  @override
  String get foodGroupHint => 'रेडी मील, फ़्रोज़न…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n खाने',
      one: '$n खाना',
      zero: 'अभी कोई खाना नहीं',
    );
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get foodGroupDeleteBody => 'आपके खाने बने रहेंगे, बस इस श्रेणी के बिना।';

  @override
  String onbHello(String name) {
    return 'नमस्ते, $name';
  }

  @override
  String get onbPlaceHero => 'एक्सरसाइज़ जो आप कर सकते हैं';

  @override
  String get settingsRests => 'आराम';

  @override
  String get settingsDuring => 'ट्रेनिंग के दौरान';

  @override
  String get settingsLook => 'कैसा दिखता है';

  @override
  String get importCardTitle => 'अपने वर्कआउट यहाँ लाएँ';

  @override
  String get importCardBody => 'Hevy, Strong, FitNotes और दूसरों से';

  @override
  String get checkInTitle => 'आप कैसा महसूस कर रहे थे?';

  @override
  String get checkInSleep => 'नींद';

  @override
  String get checkInEnergy => 'ऊर्जा';

  @override
  String get checkInSkip => 'वैकल्पिक';

  @override
  String get checkInLevel1 => 'बहुत बुरा';

  @override
  String get checkInLevel2 => 'ख़राब';

  @override
  String get checkInLevel3 => 'ठीक-ठाक';

  @override
  String get checkInLevel4 => 'अच्छा';

  @override
  String get checkInLevel5 => 'बहुत बढ़िया';

  @override
  String get checkInSetting => 'नींद और ऊर्जा';

  @override
  String get checkInSettingHint => 'वर्कआउट ख़त्म करने पर पूछता है';

  @override
  String get readinessTitle => 'नींद और ऊर्जा';

  @override
  String get readinessWaiting => 'अपने वर्कआउट को रेट करते रहें';

  @override
  String get readinessWaitingHint =>
      'कुछ अच्छे और बुरे दिनों के बाद दिखेगा कि ये आपके लिफ़्ट को कैसे बदलते हैं।';

  @override
  String readinessSleepLess(int n) {
    return 'कम नींद वाले दिनों में आप $n% कम उठाते हैं';
  }

  @override
  String readinessSleepMore(int n) {
    return 'मज़ेदार: कम नींद वाले दिनों में आप $n% ज़्यादा उठाते हैं';
  }

  @override
  String get readinessSleepNone => 'नींद से आपके लिफ़्ट में मुश्किल से फ़र्क़ पड़ता है';

  @override
  String readinessEnergyLess(int n) {
    return 'कम ऊर्जा वाले दिनों में आप $n% कम उठाते हैं';
  }

  @override
  String readinessEnergyMore(int n) {
    return 'कम ऊर्जा वाले दिनों में भी आप $n% ज़्यादा उठाते हैं';
  }

  @override
  String get readinessEnergyNone => 'ऊर्जा से आपके लिफ़्ट में मुश्किल से फ़र्क़ पड़ता है';

  @override
  String get readinessHint => 'हर अनुमानित 1RM की तुलना पिछले 90 दिनों के आपके सबसे अच्छे से करता है।';

  @override
  String get readinessLast30 => 'पिछले 30 दिनों का औसत';

  @override
  String get kindSport => 'खेल';

  @override
  String get clearWorkouts => 'सिर्फ़ वर्कआउट हटाएँ';

  @override
  String get clearWorkoutsNone => 'हटाने को कोई वर्कआउट नहीं';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n वर्कआउट हटाएँ?',
      one: '$n वर्कआउट हटाएँ?',
    );
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      'आपका इतिहास, रिकॉर्ड और मेडल चले जाएँगे। रूटीन, एक्सरसाइज़, फ़ोटो, माप, न्यूट्रिशन और सेटिंग्स बनी रहेंगी। अगर वापस चाहिए हो सकते हैं तो पहले बैकअप एक्सपोर्ट करें।';

  @override
  String get clearWorkoutsConfirm => 'वर्कआउट हटाएँ';

  @override
  String get clearWorkoutsDone => 'वर्कआउट हटाए गए';

  @override
  String get reportTitle => 'रिपोर्ट';

  @override
  String get reportHint => 'तारीख़ें चुनें और PDF या CSV के रूप में शेयर करें';

  @override
  String get reportCustom => 'अन्य';

  @override
  String get reportPickRange => 'तारीख़ें चुनें';

  @override
  String get reportEmpty => 'इन तारीख़ों के बीच कुछ दर्ज नहीं।';

  @override
  String get reportKicker => 'ट्रेनिंग रिपोर्ट';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n दिन', one: '$n दिन');
    return '$_temp0';
  }

  @override
  String get reportWorkouts => 'वर्कआउट';

  @override
  String get reportPerWeek => 'प्रति हफ़्ता';

  @override
  String get reportHours => 'घंटे';

  @override
  String get reportVsPrev => 'प्रतिशत की तुलना ठीक पहले के उतने ही दिनों से होती है।';

  @override
  String get reportRecords => 'नए रिकॉर्ड';

  @override
  String get reportLifts => 'एक्सरसाइज़';

  @override
  String get reportSessionsCol => 'दिन';

  @override
  String get reportBestCol => 'बेस्ट 1RM';

  @override
  String get reportChangeCol => 'बदलाव';

  @override
  String get reportBestHint =>
      'बेस्ट 1RM आपके सेट से अनुमानित है। बदलाव इस रिपोर्ट में एक्सरसाइज़ के पहले और आख़िरी दिन की तुलना करता है।';

  @override
  String get reportMuscles => 'हर मांसपेशी के सेट';

  @override
  String get reportBody => 'शरीर और रिकवरी';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'न्यूट्रिशन · $n दिनों का औसत',
      one: 'न्यूट्रिशन · $n दिन का औसत',
    );
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n नए रिकॉर्ड',
      one: '$n नया रिकॉर्ड',
    );
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n एक्सरसाइज़',
      one: '$n एक्सरसाइज़',
    );
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return 'रोज़ $kcal और $protein g प्रोटीन · $days दिन दर्ज';
  }

  @override
  String get reportSharePdf => 'PDF शेयर करें';

  @override
  String get reportShareCsv => 'CSV एक्सपोर्ट करें';

  @override
  String get reportChooseCsv => 'चुनें कि कौन-सी CSV फ़ाइलें शेयर करनी हैं।';

  @override
  String get reportWeighIns => 'वज़न की एंट्री';

  @override
  String get reportSessionDetails => 'सेशन का विवरण';

  @override
  String get reportShareCsvBoth => 'CSV एक्सपोर्ट करें (वर्कआउट और न्यूट्रिशन)';

  @override
  String fastMinutes(int n) {
    return '$n मिनट';
  }

  @override
  String fastHours(int n) {
    return '$n घं';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h घं $m मिनट';
  }

  @override
  String get fastTracker => 'इंटरमिटेंट फ़ास्टिंग';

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
    return 'फ़ास्टिंग $fast:$eat';
  }

  @override
  String get fastOptions => 'फ़ास्टिंग के विकल्प';

  @override
  String get fastWindowOpen => 'खाने का समय खुला है';

  @override
  String get fastLeft => 'बाक़ी';

  @override
  String get fastDoneLabel => 'लक्ष्य पूरा';

  @override
  String get fastIdle => 'आख़िरी भोजन के बाद शुरू करें';

  @override
  String fastLast(String time) {
    return 'पिछली फ़ास्टिंग: $time';
  }

  @override
  String fastStreak(int n) {
    return 'लगातार $n';
  }

  @override
  String fastReached(String time) {
    return 'लक्ष्य से $time ज़्यादा';
  }

  @override
  String fastEndsAt(String time) {
    return '$time पर ख़त्म';
  }

  @override
  String fastSince(String time) {
    return '$time से';
  }

  @override
  String get fastStartedAt => 'फ़ास्टिंग कब शुरू की?';

  @override
  String get fastStart => 'फ़ास्टिंग शुरू करें';

  @override
  String fastFromMeal(String time) {
    return '$time से';
  }

  @override
  String get fastEnd => 'फ़ास्टिंग ख़त्म करें';

  @override
  String get fastCancel => 'यह फ़ास्टिंग रद्द करें';

  @override
  String get fastPlan => 'फ़ास्टिंग प्लान';

  @override
  String get fastPlanHint => 'फ़ास्टिंग के घंटे : खाने के घंटे';

  @override
  String get fastThisWeek => 'पिछले 7 दिन';

  @override
  String get fastCount => 'फ़ास्टिंग';

  @override
  String get fastReachedCount => 'पूरी';

  @override
  String get fastAverage => 'औसत';

  @override
  String get fastHistory => 'हाल की फ़ास्टिंग';

  @override
  String get notifFastLiveChannel => 'फ़ास्टिंग जारी';

  @override
  String get notifFastLiveChannelWhy => 'फ़ास्टिंग के दौरान एक शांत उल्टी गिनती।';

  @override
  String get notifRecoveryChannel => 'रिकवरी टाइमर';

  @override
  String get notifRecoveryChannelWhy => 'सॉना या ठंडे पानी का चरण ख़त्म होने पर बताता है';

  @override
  String get notifRecoveryLiveChannel => 'रिकवरी चल रही है';

  @override
  String get notifRecoveryLiveChannelWhy => 'चल रहा सॉना या ठंडे पानी का टाइमर दिखाता है।';

  @override
  String notifRecoveryGoalAt(String time) {
    return 'लक्ष्य $time पर';
  }

  @override
  String get notifRecoveryGoal => 'लक्ष्य पूरा';

  @override
  String notifRecoveryPhaseNow(String done, String next) {
    return '$done ख़त्म · अब $next';
  }

  @override
  String get notifFastChannel => 'फ़ास्टिंग';

  @override
  String get notifFastChannelWhy => 'फ़ास्टिंग पूरी होने पर बताता है।';

  @override
  String get notifFastLiveTitle => 'फ़ास्टिंग';

  @override
  String notifFastLiveBody(String time) {
    return 'खाने का समय $time पर खुलेगा';
  }

  @override
  String get notifFastDoneTitle => 'फ़ास्टिंग पूरी';

  @override
  String notifFastDoneBody(int n) {
    return '$n घंटे। खाने का समय खुला है।';
  }

  @override
  String get newExerciseHint => 'सिर्फ़ नाम ज़रूरी है। बाक़ी मदद करता है, पर बाद में जोड़ सकते हैं।';

  @override
  String get supportThanksTitle => 'यहाँ होने के लिए शुक्रिया 🤍';

  @override
  String get supportThanksBody =>
      'StrideLift मुफ़्त है और हमेशा रहेगा, बिना विज्ञापन और बिना कुछ छुपाए।\n\nअगर यह आपकी ट्रेनिंग में मदद करता है, तो मुझे एक कॉफ़ी पिलाना मेरा दिन बना देगा ☕\nऔर अगर नहीं कर सकते, तो कोई बात नहीं: GitHub पर एक स्टार भी बहुत है ⭐';

  @override
  String get perfSetting => 'परफ़ॉर्मेंस';

  @override
  String get perfSheetHint => 'StrideLift आपके फ़ोन का कितना इस्तेमाल करे। नीचे हर हिस्सा बदल सकते हैं।';

  @override
  String get perfLite => 'तेज़';

  @override
  String get perfLiteHint => 'ब्लर नहीं और शांत मोशन। उन फ़ोन के लिए जो मुश्किल से चलते हैं।';

  @override
  String get perfBalanced => 'सामान्य';

  @override
  String get perfBalancedHint => 'बैटरी ख़त्म किए बिना ब्लर और एनिमेशन।';

  @override
  String get perfMax => 'सबसे सुंदर';

  @override
  String perfMaxHint(int hz) {
    return 'बारीक ब्लर और $hz Hz स्क्रीन। हाई-एंड फ़ोन के लिए।';
  }

  @override
  String get perfMaxHintNoHz => 'हर जगह बारीक ब्लर। हाई-एंड फ़ोन के लिए।';

  @override
  String get perfCustom => 'कस्टम';

  @override
  String get perfTweak => 'बारीक समायोजन';

  @override
  String get perfFine => 'बारीक ब्लर';

  @override
  String get perfFineHint => 'पैनलों के पीछे नरम किनारे और साफ़ बैकग्राउंड';

  @override
  String perfHz(int hz) {
    return '$hz Hz स्क्रीन';
  }

  @override
  String get perfHzHint => 'सब कुछ ज़्यादा स्मूद स्क्रॉल होता है, थोड़ी ज़्यादा बैटरी में';

  @override
  String get lowEndLiteBody =>
      'सेवर मोड (ब्लर नहीं, शांत मोशन) इस पर ज़्यादा स्मूद चलेगा। इसे सेटिंग्स → सामान्य → परफ़ॉर्मेंस में बदल सकते हैं।';

  @override
  String get lowEndLiteOn => 'तेज़ मोड चालू करें';

  @override
  String get dayOffHint => 'आपकी स्ट्रीक और याद इस दिन को नहीं छेड़ेंगे';

  @override
  String get dayOffTrained => 'ट्रेनिंग की, बस दर्ज नहीं की';

  @override
  String get dayOffSick => 'बीमारी';

  @override
  String get dayOffTravel => 'यात्रा';

  @override
  String get dayOffInjury => 'चोट';

  @override
  String get dayOffRest => 'आराम';

  @override
  String get altsTitle => 'विकल्प';

  @override
  String get altsHint => 'अगर मशीन किसी के पास हो';

  @override
  String altsPickHint(int count) {
    return '$count तक चुनें। मशीन व्यस्त हो तो एक टैप में बदलें।';
  }

  @override
  String get placeDumbbells => 'डम्बल';

  @override
  String get dumbbellsHint => 'एक डम्बल का वज़न। प्रोग्रेशन और + व − बटन यहाँ सिर्फ़ इन्हीं पर आएँगे।';

  @override
  String get dumbbellOther => 'दूसरा वज़न';

  @override
  String get tuneTitle => 'आज का वॉल्यूम';

  @override
  String get tuneHint => 'बताएँ हर मांसपेशी को कैसा लगा, और अगली बार के सेट उसी हिसाब से ठीक हो जाएँगे।';

  @override
  String get tuneLess => 'बहुत कम';

  @override
  String get tuneRight => 'ठीक';

  @override
  String get tuneMore => 'बहुत ज़्यादा';

  @override
  String tuneNext(String sets, String name) {
    return 'अगली बार: $name के $sets';
  }

  @override
  String get tuneSame => 'अगली बार भी वैसा ही';

  @override
  String get tuneSetting => 'हर मांसपेशी के सेट ठीक करें';

  @override
  String get tuneSettingHint => 'रूटीन के बाद हर मांसपेशी को रेट करें और सेट अपने-आप ठीक होंगे';

  @override
  String insightLoad(int pct) {
    return 'आपके सामान्य हफ़्ते से $pct % ज़्यादा सेट। रिकवरी पर ध्यान दें।';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle: $days दिन से नहीं छुई गई।';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return 'आप खींचने से ज़्यादा धकेलते हैं: चार हफ़्तों में $a सेट बनाम $b।';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return 'आप धकेलने से ज़्यादा खींचते हैं: चार हफ़्तों में $a सेट बनाम $b।';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name: पिछले महीने से $pct % ज़्यादा ताक़तवर।';
  }

  @override
  String recapPull(String month) {
    return 'अपना $month देखने के लिए खींचते रहें';
  }

  @override
  String get recapRelease => 'छोड़ें';

  @override
  String recapHi(String name) {
    return 'नमस्ते, $name';
  }

  @override
  String recapReady(String month) {
    return 'देखें $month में आपने क्या किया?';
  }

  @override
  String get recapGo => 'चलें';

  @override
  String recapEmpty(String month) {
    return '$month में अभी कोई वर्कआउट नहीं। आपका पहला इसे खोलेगा।';
  }

  @override
  String get recapClose => 'बंद करें';

  @override
  String get recapShare => 'शेयर करें';

  @override
  String get recapWorkoutsKicker => 'इस महीने आपने ट्रेनिंग की';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'वर्कआउट', one: 'वर्कआउट');
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n अलग-अलग दिनों में',
      one: 'एक दिन में',
    );
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => 'बार के नीचे बिताया समय';

  @override
  String recapLongest(String time, String date) {
    return 'सबसे लंबा सेशन: $time, $date को';
  }

  @override
  String get recapVolumeKicker => 'आपने उठाया';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'जैसे $count कारें उठाना',
      one: 'जैसे एक कार उठाना',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return 'सबसे ज़्यादा: $name, $volume';
  }

  @override
  String get recapMuscleKicker => 'महीने की मांसपेशी';

  @override
  String get recapRecordsKicker => 'नए रिकॉर्ड';

  @override
  String recapNoRecords(int n) {
    return 'इस बार कोई रिकॉर्ड नहीं, पर $n सेट खाते में गए।';
  }

  @override
  String get recapHabitKicker => 'आपका समय';

  @override
  String recapHabitStart(String time) {
    return 'आप आमतौर पर $time बजे शुरू करते हैं';
  }

  @override
  String get recapShareKicker => 'आपका महीना, शेयर के लिए तैयार';

  @override
  String get recapTickWorkouts => 'वर्कआउट';

  @override
  String get recapTickTime => 'समय';

  @override
  String get recapTickVolume => 'लोड';

  @override
  String get recapTickRecords => 'रिकॉर्ड';

  @override
  String recapAvg(int n) {
    return 'हर वर्कआउट औसतन $n मिनट';
  }

  @override
  String get recapLiftKicker => 'महीने की एक्सरसाइज़';

  @override
  String get recapBest => 'सबसे अच्छा';

  @override
  String get recapTimes => 'दिन';

  @override
  String get recapDaysLabel => 'दिन';

  @override
  String get recapAvgLabel => 'औसत';

  @override
  String recapCalendarLine(int workouts, int days) {
    return '$days दिनों में $workouts वर्कआउट';
  }

  @override
  String get recapFavLabel => 'आपका दिन';

  @override
  String get recapWatermark => 'मुफ़्त जिम लॉग';

  @override
  String get recapTickSteps => 'क़दम';

  @override
  String get recapTickFood => 'खाना';

  @override
  String get recapCardioKicker => 'कार्डियो';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n वर्कआउट', one: 'एक वर्कआउट');
    return '$_temp0 में $minutes मिनट';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n कार्डियो वर्कआउट',
      one: 'एक कार्डियो वर्कआउट',
    );
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return 'आपका पसंदीदा: $name';
  }

  @override
  String get recapStepsKicker => 'आप चले';

  @override
  String get recapStepsWord => 'क़दम';

  @override
  String recapStepsAvg(String value) {
    return 'रोज़ औसतन $value';
  }

  @override
  String recapStepsBest(String value, String date) {
    return 'सबसे अच्छा दिन: $value, $date';
  }

  @override
  String get recapFoodKicker => 'आपकी थाली में';

  @override
  String get recapLiftRest => 'ठीक उसके पीछे';

  @override
  String recapSameAs(String month) {
    return '$month जैसा ही';
  }

  @override
  String recapMoreThan(String value, String month) {
    return '$month से $value ज़्यादा';
  }

  @override
  String recapLessThan(String value, String month) {
    return '$month से $value कम';
  }

  @override
  String get recapTickMedals => 'मेडल';

  @override
  String get recapTickSleep => 'नींद';

  @override
  String get recapMedalsKicker => 'जीते हुए मेडल';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'और $n', one: 'और एक');
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => 'आप सोए';

  @override
  String get recapSleepAvg => 'रात में औसतन';

  @override
  String recapSleepBest(String value, String date) {
    return 'सबसे अच्छी रात: $value, $date';
  }

  @override
  String get recapCardSummary => 'सारांश';

  @override
  String get recapCardCalendar => 'कैलेंडर';

  @override
  String get recapCardLift => 'एक्सरसाइज़';

  @override
  String get recapPeakKicker => 'आपका सबसे कठिन सेशन';

  @override
  String get recapTickPeak => 'सेशन';

  @override
  String get recapFreshKicker => 'इस महीने पहली बार';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'नई एक्सरसाइज़',
      one: 'नई एक्सरसाइज़',
    );
    return '$_temp0';
  }

  @override
  String get recapTickFresh => 'नई';

  @override
  String get recapYearWorkoutsKicker => 'इस साल आपने ट्रेनिंग की';

  @override
  String get recapYearMuscleKicker => 'साल की मांसपेशी';

  @override
  String get recapYearShareKicker => 'आपका साल, शेयर के लिए तैयार';

  @override
  String get recapYearLiftKicker => 'साल की एक्सरसाइज़';

  @override
  String get recapYearFreshKicker => 'इस साल पहली बार';

  @override
  String get recapYearFoodStarKicker => 'साल का आपका खाना';

  @override
  String recapBestMonth(String month, int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n वर्कआउट', one: '$n वर्कआउट');
    return 'सबसे अच्छा महीना: $month, $_temp0 के साथ';
  }

  @override
  String recapStreak(int n) {
    return 'लगातार $n दिन, आपकी सबसे लंबी स्ट्रीक';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n वर्कआउट', one: '$n वर्कआउट');
    return 'एक साल पहले: $_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return 'इस महीने छूट गई: $muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return 'रोज़ प्रोटीन · लक्ष्य $goal g';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'आपकी थाली में $n दिन',
      one: 'आपकी थाली में $n दिन',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => 'प्रोटीन · g/दिन';

  @override
  String get recapFoodGoalDays => 'लक्ष्य पूरा';

  @override
  String get recapFoodWaterLabel => 'पानी/दिन';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n दिन', one: '$n दिन');
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => 'महीने का आपका खाना';

  @override
  String get onbSpeedTitle => 'इसे स्मूद चलाएँ';

  @override
  String get onbSpeedWhy =>
      'लगता है आपका फ़ोन ज़ोर लगा रहा है। इन्हें बंद करें और सब बेहतर चलेगा: आज़माएँ और प्रीव्यू देखें।';

  @override
  String get onbSpeedMotion => 'एनिमेशन';

  @override
  String get onbSpeedBlurHint => 'पैनलों और पट्टियों के पीछे धुंधला काँच';

  @override
  String get onbSpeedMotionHint => 'स्लाइड होकर आती स्क्रीन और पैनल';

  @override
  String get onbSpeedLater => 'इसे सेटिंग्स › सामान्य › परफ़ॉर्मेंस में कभी भी बदल सकते हैं।';

  @override
  String get notifSoundSetting => 'नोटिफ़िकेशन की आवाज़ें';

  @override
  String get notifSoundRowHint => 'हर तरह की याद की आवाज़';

  @override
  String get notifSoundHint =>
      'हर तरह की याद के लिए एक आवाज़ चुनें। फ़ोन से आपके फ़ोन की आवाज़ें खोलता है, और ज़्यादातर फ़ोन में वहाँ अपना गाना भी जोड़ सकते हैं।';

  @override
  String get notifSoundTrain => 'वर्कआउट';

  @override
  String get notifSoundFood => 'खाना, सप्लीमेंट और फ़ास्टिंग';

  @override
  String get notifSoundFoodOnly => 'Food';

  @override
  String get notifSoundOther => 'फ़ोटो और माप';

  @override
  String get notifSoundNormal => 'सामान्य';

  @override
  String get notifSoundPhone => 'फ़ोन से';

  @override
  String get notifSoundSilent => 'साइलेंट';

  @override
  String get notifSoundPhoneHint => 'सुनने के लिए किसी पर टैप करें। तुरंत सेव हो जाता है।';

  @override
  String get notifSoundMore => 'दूसरी फ़ाइल…';

  @override
  String get notifSoundChange => 'बदलें';

  @override
  String get workoutNoteAdd => 'पिन किया नोट: सीट, ग्रिप, मशीन…';

  @override
  String get autoProgressSetting => 'ऑटो प्रोग्रेशन';

  @override
  String get autoProgressRowHint => 'अगली बार के लिए क्या सुझाता है';

  @override
  String get autoProgressOff => 'बंद';

  @override
  String get autoProgressWeight => 'वज़न बढ़ाएँ';

  @override
  String get autoProgressReps => 'रेप्स बढ़ाएँ';

  @override
  String get autoProgressHint =>
      'वर्कआउट शुरू करने पर StrideLift हर एक्सरसाइज़ का अगला क़दम भर देता है। रेप्स बढ़ाएँ से हर सेट में 12 तक एक रेप जुड़ता है, फिर वज़न बढ़ता है और आप फिर से 8 से शुरू करते हैं। हर एक्सरसाइज़ को उसके पेज पर अब भी ठीक कर सकते हैं।';

  @override
  String get noteFolders => 'फ़ोल्डर';

  @override
  String get noteFolderNew => 'नया फ़ोल्डर';

  @override
  String get noteFolderEdit => 'फ़ोल्डर बदलें';

  @override
  String get noteFolderName => 'फ़ोल्डर का नाम';

  @override
  String get noteFolderLabel => 'फ़ोल्डर';

  @override
  String get noteFolderNone => 'कोई फ़ोल्डर नहीं';

  @override
  String get noteFolderDelete => 'फ़ोल्डर हटाएँ?';

  @override
  String get noteFolderDeleteBody => 'नोट बने रहेंगे: बस फ़ोल्डर से बाहर हो जाएँगे।';

  @override
  String get foodArchivedToast => 'खाना आर्काइव हुआ';

  @override
  String get planArchivedToast => 'प्लान आर्काइव हुआ';

  @override
  String get suppArchivedToast => 'सप्लीमेंट आर्काइव हुआ';

  @override
  String get voiceSetting => 'वर्कआउट वॉइस';

  @override
  String get voiceSettingHint => 'फ़ोन की आवाज़ में अगला सेट बताता है और आराम के अंत की उल्टी गिनती करता है';

  @override
  String get voiceHello => 'वॉइस चालू';

  @override
  String voiceRest(String time) {
    return 'आराम $time।';
  }

  @override
  String voiceNext(String name, String load) {
    return 'अगला: $name, $load।';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$weight के साथ $reps रेप्स';
  }

  @override
  String voiceReps(int reps) {
    return '$reps रेप्स';
  }

  @override
  String get voiceGo => 'चलिए!';

  @override
  String get deloadSetting => 'डीलोड हफ़्ता';

  @override
  String get deloadOff => 'कभी नहीं';

  @override
  String deloadEvery(int weeks) {
    return 'हर $weeks हफ़्ते';
  }

  @override
  String get deloadHint =>
      'हर कुछ हफ़्तों में रिकवरी के लिए एक आसान हफ़्ता: आधे सेट और 10 % कम वज़न। वह हफ़्ता प्रोग्रेशन में नहीं गिना जाता।';

  @override
  String get deloadRowHint => 'हर कुछ हफ़्तों में एक हल्का हफ़्ता';

  @override
  String get deloadNow => 'डीलोड हफ़्ता';

  @override
  String get deloadNowHint => 'आज आधे सेट और 10 % कम वज़न';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks हफ़्ते में',
      one: 'अगले हफ़्ते',
      zero: 'इस हफ़्ते',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => 'हमेशा की तरह ट्रेनिंग';

  @override
  String get voiceSheetTitle => 'वॉइस कैसे काम करती है';

  @override
  String get voicePointRest => 'सेट टिक करने पर यह आराम का समय और आगे क्या है बताती है।';

  @override
  String get voicePointCount => 'आराम के अंत में 3, 2, 1 गिनती है और आपको वापस बुलाती है।';

  @override
  String get voicePointPhone => 'यह आपके फ़ोन की आवाज़ इस्तेमाल करती है और आपके संगीत के ऊपर चलती है।';

  @override
  String get voiceTry => 'वॉइस आज़माएँ';

  @override
  String get voiceNoEngine => 'आपके फ़ोन में कोई वॉइस इंजन चालू नहीं है।';

  @override
  String get voiceNoLang => 'आपकी भाषा की आवाज़ नहीं है। इसे फ़ोन की वॉइस सेटिंग्स में डाउनलोड करें।';

  @override
  String get voiceOpenSettings => 'वॉइस सेटिंग्स';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट',
      one: '$count मिनट',
    );
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेकंड',
      one: '$count सेकंड',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnd => 'और';

  @override
  String get repRecordsTitle => 'रेप्स के हिसाब से सबसे अच्छा वज़न';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'कैप्सूल', one: 'कैप्सूल');
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'गोलियाँ', one: 'गोली');
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'स्कूप', one: 'स्कूप');
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'बूँदें', one: 'बूँद');
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'सर्विंग', one: 'सर्विंग');
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'IU';

  @override
  String get suppLeft => 'बचा';

  @override
  String get suppLeftHint => 'वैकल्पिक';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिनों के लिए बचा',
      one: '$n दिन के लिए बचा',
    );
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n दिन', one: '$n दिन');
    return '$_temp0';
  }

  @override
  String get suppRanOut => 'ख़त्म';

  @override
  String get lightSession => 'आसान वर्कआउट';

  @override
  String get lightSessionHint => 'इतिहास और आँकड़ों में सेव होता है, पर आपके अगले लक्ष्य नहीं बदलता।';

  @override
  String get lightSessionNote => 'प्रोग्रेशन में नहीं गिना जाता';

  @override
  String get lightSessionOff => 'बंद करें';

  @override
  String get eachSideRepsHint =>
      'बाएँ और दाएँ के रेप्स अलग दर्ज करें। प्रोग्रेशन कमज़ोर तरफ़ के हिसाब से चलता है।';

  @override
  String get repsLeftCol => 'रेप्स बा';

  @override
  String get repsRightCol => 'रेप्स दा';

  @override
  String get repsLeftTitle => 'बाएँ रेप्स';

  @override
  String get repsRightTitle => 'दाएँ रेप्स';

  @override
  String sidesReps(int l, int r) {
    return 'बा$l दा$r';
  }

  @override
  String get progSchemeTitle => 'वज़न प्रोग्रेशन';

  @override
  String get groupMoveUp => 'समूह ऊपर ले जाएँ';

  @override
  String get groupMoveDown => 'समूह नीचे ले जाएँ';

  @override
  String get mealAiRow => 'AI से पूछें';

  @override
  String get mealAiRowHint => 'अनुरोध कॉपी करें, जवाब पेस्ट करें';

  @override
  String get mealAiTitle => 'AI के साथ भोजन';

  @override
  String get mealAiSubtitle => 'किसी भी चैटबॉट के साथ काम करता है। ऐप खुद किसी से संपर्क नहीं करता।';

  @override
  String get mealAiStepAsk => 'पूछें';

  @override
  String get mealAiStepPaste => 'पेस्ट करें';

  @override
  String get mealAiWholeDay => 'पूरा दिन';

  @override
  String get mealAiTarget => 'लक्ष्य';

  @override
  String mealAiLeft(String kcal, int protein) {
    return 'आज आपके पास $kcal और $protein g प्रोटीन बचा है';
  }

  @override
  String get mealAiStyle => 'आपका स्वाद';

  @override
  String get mealAiTagProtein => 'हाई प्रोटीन';

  @override
  String get mealAiTagVeggie => 'शाकाहारी';

  @override
  String get mealAiTagVegan => 'वीगन';

  @override
  String get mealAiTagNoGluten => 'ग्लूटेन फ़्री';

  @override
  String get mealAiTagNoLactose => 'लैक्टोज़ फ़्री';

  @override
  String get mealAiTagQuick => 'जल्दी';

  @override
  String get mealAiTagNoCook => 'बिना पकाए';

  @override
  String get mealAiTagCheap => 'बजट';

  @override
  String get mealAiNotesHint => 'घर पर है… मुझे पसंद नहीं… एलर्जी…';

  @override
  String get mealAiOptions => 'विकल्प';

  @override
  String get mealAiCopy => 'अनुरोध कॉपी करें';

  @override
  String get mealAiCopied => 'अनुरोध कॉपी हुआ';

  @override
  String get mealAiCopiedHint => 'इसे अपने AI में पेस्ट करें और जवाब लेकर यहाँ लौटें';

  @override
  String get mealAiShowText => 'अनुरोध देखें';

  @override
  String get mealAiHideText => 'अनुरोध छुपाएँ';

  @override
  String get mealAiPasteHint => 'AI का जवाब यहाँ पेस्ट करें';

  @override
  String get mealAiReview => 'जवाब जाँचें';

  @override
  String get mealAiUnreadable => 'उस टेक्स्ट में कोई खाना नहीं मिला';

  @override
  String get mealAiUnreadableHint =>
      'AI से कहें कि सिर्फ़ JSON भेजे, एक कोड ब्लॉक में, अनुरोध के फ़ॉर्मेट में।';

  @override
  String get mealAiCopyFix => 'वह वाक्य कॉपी करें';

  @override
  String mealAiOption(int n) {
    return 'विकल्प $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return 'जोड़ें: $meal';
  }

  @override
  String get mealAiAddDay => 'आज में जोड़ें';

  @override
  String get mealAiAddPick => 'जोड़ें';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n खाने जोड़े गए',
      one: '$n खाना जोड़ा गया',
    );
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => 'रेसिपी के रूप में सेव करें';

  @override
  String get mealAiSavePlan => 'प्लान के रूप में सेव करें';

  @override
  String get mealAiRecipeSaved => 'रेसिपी सेव हुई';

  @override
  String get mealAiPlanSaved => 'प्लान सेव हुआ';

  @override
  String get mealAiFlagEstimated => 'AI का अनुमान';

  @override
  String get mealAiFlagAdjusted => 'कैलोरी मैक्रोज़ के हिसाब से ठीक की गई';

  @override
  String get mealAiFlagDoubtful => 'हिसाब नहीं बैठता, जाँच लें';

  @override
  String get mealAiFlagNoValues => 'पोषण मान नहीं';

  @override
  String get mealAiFlagNoAmount => 'मात्रा नहीं दी';

  @override
  String get mealAiTruncated => 'जवाब अधूरा लगता है। पूरे खाने रख लिए गए।';

  @override
  String get mealAiAmount => 'मात्रा';

  @override
  String mealAiTargetLine(String kcal) {
    return 'लक्ष्य $kcal';
  }

  @override
  String get mealAiNothingChosen => 'कम से कम एक खाना चालू करें';

  @override
  String get cholesterolLabel => 'कोलेस्ट्रॉल';

  @override
  String get mealAiFlagMatched => 'आपके सेव किए खाने जैसा';

  @override
  String get mealAiNotSame => 'वैसा नहीं';

  @override
  String get homeOrderRow => 'हिस्सों का क्रम';

  @override
  String get homeOrderHint => 'होम का क्रम बदलने के लिए दबाकर रखें और खींचें।';

  @override
  String get homeOrderFolders => 'शॉर्टकट';

  @override
  String get equipNew => 'नया';

  @override
  String get equipNewTitle => 'नया उपकरण';

  @override
  String get equipNewHint => 'जैसे वेट बेल्ट';

  @override
  String get homeOrderWeekdays => 'हफ़्ते के टिक';

  @override
  String get repsMaxTitle => 'रेप्स तक';

  @override
  String get repsRangeHint => '8-12 जैसी रेंज तय करने के लिए रेप्स को देर तक दबाएँ।';

  @override
  String get repsRangeClear => 'रेंज हटाएँ';

  @override
  String get noteLinksLabel => 'लिंक';

  @override
  String get noteLinkAdd => 'लिंक जोड़ें';

  @override
  String get noteLinkEdit => 'लिंक बदलें';

  @override
  String get noteLinkNameHint => 'नाम';

  @override
  String get noteLinkUrlHint => 'वेब पता';

  @override
  String get noteLinkInvalid => 'वह पता सही नहीं लगता';

  @override
  String get changeRest => 'एक्सरसाइज़ के बीच आराम';

  @override
  String get changeRestHint => 'आख़िरी सेट के बाद, अगली एक्सरसाइज़ से पहले';

  @override
  String get notifSuppTake => 'ले लिया';

  @override
  String get sideRest => 'दोनों तरफ़ के बीच आराम';

  @override
  String get sideRestHint => 'हर तरफ़ वाली एक्सरसाइज़: पहला ✓ एक तरफ़ ख़त्म करता है';

  @override
  String get gfxCompat => 'संगत ग्राफ़िक्स';

  @override
  String get gfxCompatHint =>
      'उन फ़ोन के लिए जिनमें अक्षर टूटे दिखते हैं। ब्लर रहता है, कुछ इफ़ेक्ट आसान हो जाते हैं';

  @override
  String get gfxRestartTitle => 'StrideLift रीस्टार्ट करें?';

  @override
  String get gfxRestartBody =>
      'स्क्रीन बनाने का तरीक़ा बदलने के लिए यह बंद होकर फिर खुलेगा। आपका सेव किया कुछ नहीं खोएगा।';

  @override
  String get gfxRestart => 'रीस्टार्ट करें';

  @override
  String get webSynced => 'दूसरे डिवाइस के बदलावों से अपडेट हुआ';

  @override
  String get webSyncedPhone => 'आपके फ़ोन के बदलाव आ गए';

  @override
  String get webWelcomeBlurb => 'सब कुछ आपके अपने सर्वर पर रहता है। न अकाउंट, न क्लाउड, न कोई पैसा।';

  @override
  String get webOwnServer => 'आपका सर्वर, आपके नियम';

  @override
  String get webOwnServerWhy =>
      'न अकाउंट, न किसी और का क्लाउड। आपका डेटा वहीं रहता है जहाँ आप इसे चलाते हैं।';

  @override
  String get webServerSaved => 'आपके सर्वर पर सेव';

  @override
  String get webServerOffline => 'आपके सर्वर तक नहीं पहुँच पा रहे';

  @override
  String get webServerLocal => 'इस ब्राउज़र में सेव';

  @override
  String get webServerTitle => 'आपका सर्वर';

  @override
  String webPhoneLast(String date) {
    return 'फ़ोन की आख़िरी कॉपी: $date';
  }

  @override
  String get webPhoneNone => 'अभी फ़ोन से कोई कॉपी नहीं';

  @override
  String get webPhoneScan => 'फ़ोन से लाएँ';

  @override
  String get webPhoneExport => 'फ़ोन पर भेजें';

  @override
  String get webPhoneExportDone => 'साझा फ़ोल्डर में रख दिया। सिंक होने पर आपका फ़ोन इसे ले लेगा';

  @override
  String get webPhoneImported => 'आपके फ़ोन के बदलाव आ गए';

  @override
  String get webPhoneNothing => 'फ़ोन से कुछ नया नहीं';

  @override
  String get webPhoneHow =>
      'फ़ोन पर ऑटो बैकअप ऐसे फ़ोल्डर में चालू करें जिसे Syncthing से सिंक करते हैं। सर्वर और फ़ोन एक-दूसरे के बदलाव अपने-आप ले लेते हैं, और मिलाने पर कभी कुछ नहीं हटता।';

  @override
  String get webPhoneGuide => 'इसे कैसे सेट करें';

  @override
  String get webSignOut => 'साइन आउट';

  @override
  String get wearSyncTitle => 'फ़ोन';

  @override
  String get wearSyncNever => 'अभी सिंक नहीं हुआ';

  @override
  String wearSyncLast(String when) {
    return '$when को सिंक हुआ';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n वर्कआउट फ़ोन पर जाने का इंतज़ार कर रहे हैं',
      one: '$n वर्कआउट फ़ोन पर जाने का इंतज़ार कर रहा है',
    );
    return '$_temp0';
  }

  @override
  String get wearSyncNow => 'अभी सिंक करें';

  @override
  String get wearSyncHow => 'फ़ोन पर सेटिंग्स › Wear OS घड़ी चालू करें और दोनों पर StrideLift खोलें।';

  @override
  String get routinesOrder => 'रूटीन का क्रम बदलें';

  @override
  String get routinesOrderHint => 'दिखने का क्रम बदलने के लिए खींचें।';

  @override
  String get webPhoneOff => 'इस सर्वर पर फ़ोन सिंक बंद है';

  @override
  String get toolGroupBody => 'शरीर';

  @override
  String get toolNameProtein => 'प्रोटीन';

  @override
  String get toolTitleProtein => 'रोज़ का प्रोटीन';

  @override
  String get toolDescProtein => 'रोज़ कितना प्रोटीन';

  @override
  String get toolHintProtein => 'रोज़ के ग्राम, भोजन में बाँटकर';

  @override
  String get proteinGoalLabel => 'लक्ष्य';

  @override
  String get proteinExplain =>
      'ट्रेनिंग करने वालों के लिए ज़्यादातर अध्ययन जिस रेंज पर सहमत हैं, उस पर आधारित: वज़न घटाते समय ज़्यादा, ताकि मसल बनी रहे। इससे ऊपर जाना सुरक्षित है, बस फ़ायदा थोड़ा ही बढ़ता है।';

  @override
  String protToolWhy(String g) {
    return '$g g for each kg of body weight, the same rule as My plan. More when you lose weight or train for muscle. Extra body fat counts only in part.';
  }

  @override
  String get bmiGrowing =>
      'The usual BMI groups are for adults from 18. Under 18, BMI is read by age and with a parent. A nurse or doctor can help you with it.';

  @override
  String get toolNameWater => 'पानी';

  @override
  String get toolTitleWater => 'रोज़ का पानी';

  @override
  String get toolDescWater => 'रोज़ कितना पीना है';

  @override
  String get toolHintWater => 'रोज़ के लीटर, खाने समेत';

  @override
  String get waterTrainingLabel => 'रोज़ की ट्रेनिंग';

  @override
  String get waterExplain =>
      'शरीर के हर किलो पर लगभग 35 मिली, और ट्रेनिंग के हर मिनट के लिए थोड़ा ज़्यादा। गर्म दिनों में ज़्यादा पिएँ।';

  @override
  String get autoBackupSync => 'अभी सिंक करें';

  @override
  String get autoBackupMerged => 'आपके दूसरे डिवाइस के बदलाव आ गए';

  @override
  String get autoBackupShareHint =>
      'यह फ़ोल्डर Syncthing से शेयर करें और हर डिवाइस दूसरों का रखा हुआ डेटा ले आएगा।';

  @override
  String get autoBackupKeepSync => 'डिवाइस सिंक रखें';

  @override
  String get autoBackupKeepSyncHint => 'हर बदलाव के बाद सेव करता है और हर कुछ मिनट में फ़ोल्डर जाँचता है';

  @override
  String get webPhoneFolder => 'साझा फ़ोल्डर';

  @override
  String get webPhoneFolderHow =>
      'सर्वर इंस्टॉल करते समय चुना जाता है। बदलने के लिए सर्वर की .env फ़ाइल में GYMMANE_SYNC सेट करें और उसे रीस्टार्ट करें।';

  @override
  String get webPhoneOffHow =>
      'चालू करने के लिए सर्वर की .env फ़ाइल से GYMMANE_SYNC=off हटाएँ और उसे रीस्टार्ट करें।';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n फ़ोन सिंक हुए',
      one: '$n फ़ोन सिंक हुआ',
      zero: 'अभी किसी फ़ोन ने सिंक नहीं किया',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return 'फ़ोल्डर नहीं पढ़ा जा सका: $error';
  }

  @override
  String get duplicateExercise => 'डुप्लिकेट करें';

  @override
  String exerciseCopyName(String name) {
    return '$name (कॉपी)';
  }

  @override
  String get foodAiRow => 'AI से भरवाएँ';

  @override
  String get foodAiRowHint => 'लेबल, स्क्रीनशॉट या लिंक से';

  @override
  String get foodAiTitle => 'AI से खाना';

  @override
  String get foodAiHow =>
      'अनुरोध कॉपी करें और न्यूट्रिशन लेबल की फ़ोटो, प्रोडक्ट के स्क्रीनशॉट या लिंक के साथ किसी भी चैटबॉट में पेस्ट करें। फिर उसका जवाब यहाँ पेस्ट करें।';

  @override
  String get foodAiCheck => 'फ़ॉर्म अपने आप भर जाता है। सेव करने से पहले मान लेबल से मिला लें।';

  @override
  String get foodAiFill => 'खाना भरें';

  @override
  String get foodAiFilled => 'खाना भर गया';

  @override
  String get foodAiFilledHint => 'सेव करने से पहले मान जाँच लें';

  @override
  String get fastAdd => 'पुराना व्रत जोड़ें';

  @override
  String get fastAddTitle => 'व्रत जोड़ें';

  @override
  String get fastEditTitle => 'व्रत बदलें';

  @override
  String get fastStartRow => 'शुरू';

  @override
  String get fastEndRow => 'अंत';

  @override
  String get fastEndedAt => 'आपने इसे कब ख़त्म किया?';

  @override
  String fastLasted(String time) {
    return '$time चला';
  }

  @override
  String get fastErrFuture => 'अंत अभी से बाद का नहीं हो सकता';

  @override
  String get fastErrOrder => 'अंत शुरू के बाद होना चाहिए';

  @override
  String get fastErrShort => 'व्रत कम से कम 10 मिनट का होता है';

  @override
  String get fastErrOverlap => 'यह किसी दूसरे व्रत से टकराता है';

  @override
  String get fastSaved => 'व्रत सेव हुआ';

  @override
  String get fastAdjust => 'समय बदलें';

  @override
  String get keepCounting => 'गिनती जारी रखें';

  @override
  String get keepCountingHint => 'आपके समय पर बजता है और रोकने तक चलता रहता है';

  @override
  String get holdOvertime => 'अतिरिक्त समय';

  @override
  String get pairSetting => 'डंबल की जोड़ी';

  @override
  String get pairSettingHint => 'एक का वज़न लिखें। वॉल्यूम दोनों को गिनता है।';

  @override
  String get helpCommon => 'आम सवाल';

  @override
  String get helpQuestions => 'सवाल';

  @override
  String get helpNoResults => 'कुछ नहीं मिला। कोई और शब्द आज़माएँ';

  @override
  String get helpLbQ => 'क्या मैं सिर्फ़ एक एक्सरसाइज़ के लिए lb इस्तेमाल कर सकता हूँ?';

  @override
  String helpLbA(String option) {
    return 'हाँ। वर्कआउट के दौरान एक्सरसाइज़ का ⋯ मेन्यू खोलें और “$option” चुनें।';
  }

  @override
  String get helpSupersetQ => 'सुपरसेट कैसे बनाएँ?';

  @override
  String get helpSupersetA => 'रूटीन एडिटर में दो एक्सरसाइज़ के बीच के लिंक पर टैप करके उन्हें जोड़ें।';

  @override
  String get helpRangeQ => '8-12 जैसी रेप रेंज कैसे सेट करें?';

  @override
  String get helpRangeA => 'रूटीन एडिटर में रेप्स को देर तक दबाएँ।';

  @override
  String get helpRestQ => 'क्या हर एक्सरसाइज़ का अपना आराम हो सकता है?';

  @override
  String helpRestA(String settings, String rest, String section) {
    return 'हाँ: एक्सरसाइज़ खोलें › $settings › $rest। आपका डिफ़ॉल्ट आराम सेटिंग्स › $section में है।';
  }

  @override
  String get helpSidesQ => 'बायाँ और दायाँ अलग-अलग कैसे लिखें?';

  @override
  String helpSidesA(String settings, String sides) {
    return 'एक्सरसाइज़ खोलें › $settings › $sides।';
  }

  @override
  String get helpPairQ => 'डंबल: एक लिखूँ या दोनों?';

  @override
  String helpPairA(String pair) {
    return 'एक। एक्सरसाइज़ की सेटिंग्स में “$pair” चालू करें, वॉल्यूम दोनों को गिनेगा।';
  }

  @override
  String get helpKeepQ => 'क्या समय वाला सेट समय से आगे चल सकता है?';

  @override
  String helpKeepA(String keep) {
    return 'हाँ: एक्सरसाइज़ की सेटिंग्स में “$keep” चालू करें। आपके समय पर बजता है और रोकने तक गिनता रहता है।';
  }

  @override
  String get helpDayOffQ => 'आराम, बीमारी या सफ़र का दिन कैसे चिह्नित करें?';

  @override
  String get helpDayOffA =>
      'होम पर अपने हफ़्ते में उस दिन को देर तक दबाएँ। स्ट्रीक और रिमाइंडर उसे नहीं छूते।';

  @override
  String get helpImportQ => 'क्या मैं Hevy, Strong या किसी और ऐप से वर्कआउट ला सकता हूँ?';

  @override
  String helpImportA(String section, String row) {
    return 'हाँ: सेटिंग्स › $section › $row। यह FitNotes, Fitbod, JEFIT, StrongLifts, Liftosaur और Lyfta भी पढ़ता है।';
  }

  @override
  String get helpPhoneQ => 'अपना डेटा नए फ़ोन पर कैसे ले जाएँ?';

  @override
  String helpPhoneA(String section, String import) {
    return 'सेटिंग्स › $section में एक कॉपी एक्सपोर्ट करें और नए फ़ोन पर “$import” से खोलें।';
  }

  @override
  String get helpSlowQ => 'मेरे फ़ोन पर ऐप धीमा है';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return 'सेटिंग्स › $section › $perf › $lite। यह ब्लर बंद करता है, जो सबसे भारी हिस्सा है।';
  }

  @override
  String get helpStreakQ => 'मेरी स्ट्रीक क्यों टूटी?';

  @override
  String helpStreakA(String section, String row) {
    return 'हफ़्ते के प्लान में, तय दिन पर वर्कआउट न हो तो स्ट्रीक टूटती है। होम पर उस दिन को देर तक दबाकर छुट्टी चिह्नित करें, या सेटिंग्स › $section › $row में इसे हफ़्ते या हफ़्ते के लक्ष्य पर सेट करें।';
  }

  @override
  String get helpPlatesQ => 'बार पर कितनी प्लेटें लगेंगी?';

  @override
  String helpPlatesA(String tool, String places) {
    return 'टूल्स में “$tool” इस्तेमाल करें। आपके जिम की प्लेटें और बार “$places” में सेट होते हैं।';
  }

  @override
  String get helpRaceQ => 'पिछले वर्कआउट से तुलना कैसे करें?';

  @override
  String helpRaceA(String race) {
    return 'वर्कआउट के दौरान ऊपर वाली पिल पर टैप करें: “$race”।';
  }

  @override
  String get helpFastQ => 'मैं अपना उपवास ख़त्म करना भूल गया';

  @override
  String helpFastA(String adjust) {
    return 'उसे ख़त्म करें और सूचना पर “$adjust” टैप करें, या समय बदलने के लिए उपवास शीट में उस उपवास पर टैप करें।';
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
  String get helpGo => 'दिखाएँ';

  @override
  String get helpHomeOrderQ => 'क्या मैं होम का क्रम बदल सकता हूँ?';

  @override
  String helpHomeOrderA(String section, String row) {
    return 'हाँ: सेटिंग्स › $section › “$row”। सेक्शन दबाकर खींचें, या जो इस्तेमाल नहीं करते उन्हें बंद करें।';
  }

  @override
  String get helpCustomQ => 'क्या मैं अपनी एक्सरसाइज़ बना सकता हूँ?';

  @override
  String helpCustomA(String button) {
    return 'हाँ: एक्सरसाइज़ में “$button” टैप करें। नाम, मांसपेशियाँ और उपकरण चुनें, और यह बाकी की तरह काम करती है।';
  }

  @override
  String get helpWarmupQ => 'क्या ऐप मेरे लिए वार्म-अप सेट जोड़ सकता है?';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return 'हाँ: एक्सरसाइज़ खोलें › $settings › “$warm”। हाथ से गिनने के लिए टूल्स में “$tool” इस्तेमाल करें।';
  }

  @override
  String get helpPassQ => 'क्या मैं जिम कार्ड ऐप में रख सकता हूँ?';

  @override
  String helpPassA(String row, String section) {
    return 'हाँ: सेटिंग्स › $section में “$row”। यह दरवाज़े पर स्कैन के लिए बारकोड या QR कोड दिखाता है।';
  }

  @override
  String get helpStepsQ => 'मुझे अपने क़दम क्यों नहीं दिखते?';

  @override
  String helpStepsA(String row, String section) {
    return 'क़दम Health Connect से पढ़े जाते हैं, जो Android 14 और बाद के साथ आता है। पुराने फ़ोन पर यह उपलब्ध नहीं है। अगर आपके पास है, तो सेटिंग्स › $section में “$row” चालू करें।';
  }

  @override
  String get helpNfcQ => 'क्या मैं फ़ोन छूकर वर्कआउट शुरू कर सकता हूँ?';

  @override
  String helpNfcA(String row, String section) {
    return 'हाँ, NFC स्टिकर से: सेटिंग्स › $section में “$row”। इसे जिम में चिपकाएँ और छूने पर आज का वर्कआउट खुलता है।';
  }

  @override
  String get helpCleanQ => 'पोषण स्क्रीन को साफ़ कैसे करें?';

  @override
  String helpCleanA(String button) {
    return 'पोषण में ऊपर स्लाइडर वाला बटन (“$button”) टैप करें और जो ट्रैक नहीं करते उसे बंद करें।';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return '$muscles पर भी काम करता है';
  }

  @override
  String get wearSyncAllow => 'ब्लूटूथ की अनुमति दें';

  @override
  String get wearSyncSearching => 'फ़ोन ढूँढ रहे हैं…';

  @override
  String get wearSyncNotFound => 'फ़ोन नहीं मिला';

  @override
  String get wearSyncBluetoothOff => 'ब्लूटूथ बंद है';

  @override
  String get watchRow => 'Wear OS घड़ी';

  @override
  String get watchTitle => 'Wear OS घड़ी';

  @override
  String get watchSubtitle => 'रूटीन कलाई पर, वर्कआउट वापस फ़ोन पर';

  @override
  String get watchPoint1 => 'घड़ी पर StrideLift इंस्टॉल करें';

  @override
  String get watchPoint1Body => 'यह वही ऐप है जो फ़ोन पर है। इंस्टॉल गाइड देखने के लिए टैप करें।';

  @override
  String get watchPoint2 => 'दोनों पर StrideLift खोलें';

  @override
  String get watchPoint2Body =>
      'ये उसी ब्लूटूथ से अपने-आप सिंक होते हैं जो फ़ोन और घड़ी को पहले से जोड़ता है। बिना इंटरनेट।';

  @override
  String get watchPoint3 => 'घड़ी के साथ वर्कआउट करें';

  @override
  String get watchPoint3Body => 'घड़ी पर जो करें वह अगली बार दोनों खुले होने पर फ़ोन पर पहुँच जाता है।';

  @override
  String get watchUse => 'घड़ी से सिंक करें';

  @override
  String get watchUseHint => 'सिर्फ़ अगर आपके पास घड़ी है। ब्लूटूथ की अनुमति माँगता है';

  @override
  String get watchTurnOnBluetooth => 'ब्लूटूथ चालू करें';

  @override
  String get watchSyncNow => 'अभी सिंक करें';

  @override
  String get watchSearching => 'घड़ी ढूँढ रहे हैं…';

  @override
  String get watchSearchingHint => 'अगर अभी नहीं खुला है तो घड़ी पर StrideLift खोलें।';

  @override
  String get watchBluetoothOff => 'ब्लूटूथ बंद है।';

  @override
  String get watchNotFound => 'घड़ी नहीं मिली। उस पर StrideLift खोलें और फिर से कोशिश करें।';

  @override
  String get watchNever => 'अभी सिंक नहीं हुआ।';

  @override
  String watchLast(String when) {
    return '$when को सिंक हुआ।';
  }

  @override
  String watchLastWith(String name, String when) {
    return '$name के साथ $when को सिंक हुआ।';
  }

  @override
  String get watchTip => 'बीटा: अभी हर घड़ी पर नहीं परखा गया। काम न करे तो GitHub पर बताएँ।';

  @override
  String get mineralsTracker => 'आयरन और पोटैशियम';

  @override
  String get ironLabel => 'आयरन';

  @override
  String get potassiumLabel => 'पोटैशियम';

  @override
  String mineralsCoverage(int known, int total) {
    return 'आज के $total में से $known खानों में आयरन और पोटैशियम की जानकारी है';
  }

  @override
  String get mineralsHint =>
      'सूची के कम ही खानों में आयरन और पोटैशियम की जानकारी है, इसलिए कुल में सिर्फ़ वही गिने जाते हैं। अपने खानों में खुद या AI से जोड़ें।';

  @override
  String get qsRow => 'क्विक सेटिंग्स टाइलें';

  @override
  String get qsRowHint => 'आज की वर्कआउट या जिम पास, ऊपर वाले पैनल से';

  @override
  String get qsTitle => 'क्विक सेटिंग्स टाइलें';

  @override
  String get qsSubtitle => 'क्विक सेटिंग्स नीचे खींचें और ऐप ढूँढे बिना एक टैप में पहुँचें';

  @override
  String get qsToday => 'आज की वर्कआउट';

  @override
  String get qsTodayHint => 'NFC स्टिकर की तरह: आज जो तय है वह खुलता है';

  @override
  String get qsPass => 'जिम पास';

  @override
  String qsPassHint(String name) {
    return 'दरवाज़े पर स्कैन करने के लिए $name खुलता है';
  }

  @override
  String get qsPassNone => 'पहले अपना जिम पास जोड़ें';

  @override
  String get qsRest => 'आराम का दिन';

  @override
  String get qsAdd => 'जोड़ें';

  @override
  String get qsAdded => 'जोड़ा गया';

  @override
  String get qsManual =>
      'क्विक सेटिंग्स नीचे खींचें, पेंसिल पर टैप करें और StrideLift की टाइल अपनी टाइलों में खींचें।';

  @override
  String get qsPassUse => 'क्विक सेटिंग्स से खोलें';

  @override
  String get qsPassUseHint => 'क्विक सेटिंग्स की टाइल यह पास खोलती है';

  @override
  String get measureAbdomen => 'पेट';

  @override
  String get bfNeckBelow => 'गर्दन (टेंटुए के नीचे)';

  @override
  String get bfAbdomen => 'पेट (नाभि की ऊँचाई पर)';

  @override
  String get bfWaistNarrow => 'कमर (सबसे पतली जगह)';

  @override
  String get bfHipWide => 'कूल्हे (सबसे चौड़ी जगह)';

  @override
  String get measureBp => 'ब्लड प्रेशर';

  @override
  String get measureLeft => 'बायाँ';

  @override
  String get measureRight => 'दायाँ';

  @override
  String get measureLeftShort => 'बा';

  @override
  String get measureRightShort => 'दा';

  @override
  String get measureOneValue => 'एक मान';

  @override
  String get measureNoteHint => 'नोट (वैकल्पिक)';

  @override
  String get bpHigh => 'सिस्टोलिक';

  @override
  String get bpLow => 'डायस्टोलिक';

  @override
  String get bpPulse => 'नब्ज़';

  @override
  String get bpPulseAdd => '+ नब्ज़';

  @override
  String get autoHold => 'टाइम वाले सेट जोड़ें';

  @override
  String get autoHoldHint => 'आराम के बाद अगला टाइम वाला सेट अपने आप शुरू होता है';

  @override
  String get recoveryTitle => 'रिकवरी';

  @override
  String get recoverySettingHint => 'सॉना, ठंड और साँस, वेट ट्रेनिंग से अलग';

  @override
  String get recoveryKindSauna => 'सॉना';

  @override
  String get recoveryKindCold => 'ठंडा स्नान';

  @override
  String get recoveryKindContrast => 'बारी-बारी गर्म और ठंडा';

  @override
  String get recoveryKindBreath => 'साँस';

  @override
  String get recoveryDescSauna => 'समय, गर्मी और राउंड';

  @override
  String get recoveryDescCold => 'बर्फ़ स्नान या ठंडा शावर';

  @override
  String get recoveryDescContrast => 'गर्म और ठंडा, राउंड दर राउंड';

  @override
  String get recoveryDescBreath => 'गाइड के साथ, सब कुछ धीमा करने के लिए';

  @override
  String get recoveryThisWeek => 'इस हफ़्ते';

  @override
  String get recoveryHeat => 'गर्मी';

  @override
  String get recoveryCold => 'ठंड';

  @override
  String get recoveryLog => 'दर्ज करें';

  @override
  String get recoveryRecent => 'हाल के';

  @override
  String get recoveryEmpty =>
      'अभी कुछ नहीं। सॉना, ठंडा स्नान या कुछ मिनट की साँस दर्ज करें: यह आपके वर्कआउट से अलग रहता है।';

  @override
  String get recoveryMinutes => 'मिनट';

  @override
  String get recoveryTemp => 'तापमान';

  @override
  String get recoveryRounds => 'राउंड';

  @override
  String get recoveryAdd => 'जोड़ें';

  @override
  String get recoveryNoteHint => 'कैसा लगा? (वैकल्पिक)';

  @override
  String get recoveryTimer => 'समय नापें';

  @override
  String get recoveryTimerStop => 'रोकें';

  @override
  String get recoveryDeleteTitle => 'यह एंट्री हटाएँ?';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n राउंड', one: '$n राउंड');
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return 'इस हफ़्ते $min मिनट';
  }

  @override
  String get breathIn => 'साँस लें';

  @override
  String get breathHold => 'रोकें';

  @override
  String get breathOut => 'साँस छोड़ें';

  @override
  String get breathRest => 'विराम';

  @override
  String get breathBox => 'बॉक्स';

  @override
  String get breathRelax => 'आराम';

  @override
  String get breathEven => 'बराबर';

  @override
  String get breathStart => 'शुरू करें';

  @override
  String get breathAgain => 'फिर से';

  @override
  String get breathDone => 'हो गया';

  @override
  String get mealAiNoData => 'AI ने शब्दों में जवाब दिया, कोई डेटा नहीं';

  @override
  String get mealAiNoDataHint =>
      'पूरा अनुरोध दोबारा पेस्ट करें। कुछ असिस्टेंट फ़ोटो न दिखने या खाना साफ़ न होने पर मना कर देते हैं: उसे एक वाक्य में बताएँ।';

  @override
  String get mealAiCutOff => 'जवाब बीच में कट गया';

  @override
  String get mealAiCutOffHint => 'उससे बाक़ी भेजने को कहें, या कम खानों के साथ जवाब देने को।';

  @override
  String get recoveryGoal => 'लक्ष्य';

  @override
  String get recoveryRest => 'आराम';

  @override
  String get recoveryStart => 'टाइमर शुरू करें';

  @override
  String get recoveryJustLog => 'टाइमर के बिना दर्ज करें';

  @override
  String get recoveryWhen => 'कब';

  @override
  String get recoveryWhenHelp => 'सेशन कब था?';

  @override
  String get recoveryErrFuture => 'वह समय अभी आया नहीं है';

  @override
  String recoveryRoundOf(int n, int total) {
    return 'राउंड $n / $total';
  }

  @override
  String get recoveryPause => 'रोकें';

  @override
  String get recoveryResume => 'जारी रखें';

  @override
  String get recoveryNext => 'अगला';

  @override
  String get recoveryFinish => 'ख़त्म करें';

  @override
  String get recoveryOvertime => 'अतिरिक्त';

  @override
  String get recoveryFeel => 'कैसा लगा?';

  @override
  String get recoveryFeelLow => 'बदतर';

  @override
  String get recoveryFeelHigh => 'बेहतर';

  @override
  String get recoveryGoalHeat => 'गर्मी का लक्ष्य (हफ़्ते में मिनट)';

  @override
  String get recoveryGoalCold => 'ठंड का लक्ष्य (हफ़्ते में मिनट)';

  @override
  String recoveryOfGoal(int min) {
    return 'इस हफ़्ते $min मिनट में से';
  }

  @override
  String recoveryBestCold(String time) {
    return 'सबसे लंबी ठंड: $time';
  }

  @override
  String recoveryBestHold(String time) {
    return 'सबसे लंबा रोकना: $time';
  }

  @override
  String get recoveryMobility => 'मोबिलिटी और स्ट्रेचिंग';

  @override
  String get recoveryMobilityHint => 'लाइब्रेरी में स्ट्रेच खोलें';

  @override
  String get recoveryTipTitle => 'शुरू करने से पहले';

  @override
  String get recoveryTipBody =>
      'पानी पिएँ, चक्कर आए तो बाहर निकलें और तेज़ ठंड कभी अकेले न करें। दिल या ब्लड प्रेशर की समस्या हो तो पहले डॉक्टर से पूछें।';

  @override
  String get recoveryMinor => 'Under 18? Talk with a parent and your doctor first, and never do this alone.';

  @override
  String get recoveryTipOk => 'समझ गया';

  @override
  String get breathRetention => 'साँस रोकना';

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
    return '$breaths गहरी साँसें, फिर साँस छोड़ें और जब तक आराम रहे रोकें। $rounds राउंड।';
  }

  @override
  String get breathRetentionSafe => 'बैठकर या लेटकर, कभी पानी में या गाड़ी चलाते समय नहीं।';

  @override
  String get breathFast => 'गहरी साँस लें';

  @override
  String get breathHoldOut => 'साँस छोड़ें और रोकें';

  @override
  String get breathRelease => 'साँस लें';

  @override
  String get breathRecover => 'साँस लें और रोकें';

  @override
  String get bodyLoadSetting => 'अपना शरीर का वज़न गिनें';

  @override
  String get bodyLoadSettingHint =>
      'वॉल्यूम उस दिन के आपके वज़न और जोड़े गए वज़न का इस्तेमाल करता है (असिस्टेड में मदद घटाकर)। रिकॉर्ड अब भी जोड़ा गया वज़न ही लेते हैं।';

  @override
  String get lengthUnitsLabel => 'शरीर के माप';

  @override
  String get workoutFullView => 'पूरा दृश्य';

  @override
  String routineRepeatTag(int n, int total) {
    return 'ब्लॉक $n / $total';
  }

  @override
  String get routineAddAgain => 'फिर से जोड़ें';

  @override
  String get routineAddAgainHint => 'इस वर्कआउट में बाद में फिर से करें, अपने सेट के साथ';

  @override
  String get routineAddedAgain => 'अंत में फिर से जोड़ा गया';

  @override
  String get routineAddedAgainHint => 'इसे वहाँ खींचें जहाँ आप करते हैं';

  @override
  String get restGlowSetting => 'आराम के अंत में रोशनी';

  @override
  String get restGlowHint =>
      'आराम ख़त्म होने पर स्क्रीन के किनारे चमकते हैं, ताकि बीप न सुनें तब भी पता चल जाए';

  @override
  String bodyweightRatio(String x) {
    return 'आपकी सबसे भारी सिंगल लिफ़्ट आपके वज़न का लगभग $x× है';
  }

  @override
  String get healthAddReading => 'रीडिंग जोड़ें';

  @override
  String get healthFromYours => 'Health Connect और आपकी अपनी रीडिंग से · पिछले 30 दिन';

  @override
  String get reportKindSummary => 'सारांश';

  @override
  String get reportKindSummaryHint => 'एक नज़र में अवधि: कुल, रिकॉर्ड और औसत';

  @override
  String get reportKindTraining => 'ट्रेनिंग';

  @override
  String get reportKindTrainingHint => 'आपके कोच के लिए: हर वर्कआउट उसके सेट, RPE और नोट्स के साथ';

  @override
  String get reportKindNutrition => 'पोषण';

  @override
  String get reportKindNutritionHint => 'आपके न्यूट्रिशनिस्ट के लिए: लक्ष्य, रोज़ का कुल और हर भोजन';

  @override
  String get reportKindFull => 'सब कुछ';

  @override
  String get reportKindFullHint => 'ट्रेनिंग, पोषण, शरीर और सेहत, दिन-ब-दिन';

  @override
  String get reportKindFullNoFoodHint => 'ट्रेनिंग, शरीर और सेहत, दिन-ब-दिन';

  @override
  String get reportKickerTraining => 'विस्तृत ट्रेनिंग रिपोर्ट';

  @override
  String get reportKickerNutrition => 'पोषण रिपोर्ट';

  @override
  String get reportKickerFull => 'पूरी रिपोर्ट';

  @override
  String get reportWorkoutLog => 'वर्कआउट लॉग';

  @override
  String get reportFoodLog => 'भोजन लॉग';

  @override
  String get reportDayByDay => 'दिन-ब-दिन';

  @override
  String get reportGoalsLabel => 'रोज़ का लक्ष्य';

  @override
  String get reportGoalsRest => 'आराम के दिनों का लक्ष्य';

  @override
  String get reportKcalOnTarget => 'कैलोरी लक्ष्य के 10 % के भीतर दिन';

  @override
  String get reportProteinMet => 'प्रोटीन लक्ष्य पूरा करने वाले दिन';

  @override
  String get reportDailyTotals => 'रोज़ का कुल';

  @override
  String get reportDateCol => 'तारीख़';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n रीडिंग', one: '$n रीडिंग');
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => 'सेहत · रोज़ का औसत';

  @override
  String get reportBodyHealth => 'शरीर और सेहत';

  @override
  String get reportCopyMarkdown => 'Markdown के रूप में कॉपी करें';

  @override
  String reportDetailCap(int n) {
    return 'विस्तृत रिपोर्ट $n दिनों तक की होती है, आपके चुने आख़िरी दिन तक।';
  }

  @override
  String get nutritionCopyDay => 'दिन कॉपी करें';

  @override
  String get nutritionCopyFood => 'सिर्फ़ खाना';

  @override
  String get nutritionCopyFoodHint => 'भोजन, खाद्य पदार्थ, कैलोरी और मैक्रो';

  @override
  String get nutritionCopyAll => 'पूरा दिन';

  @override
  String get nutritionCopyAllHint => 'आपका वर्कआउट, वज़न और सेहत का डेटा भी';

  @override
  String get routineGroupHint =>
      'ग्रुप आपके रूटीन व्यवस्थित करने का फ़ोल्डर है। एक्सरसाइज़ रूटीन में ही रहती हैं।';

  @override
  String get ramadanSuhoor => 'सहरी';

  @override
  String get ramadanIftar => 'इफ़्तार';

  @override
  String get ramadanMode => 'रमज़ान मोड';

  @override
  String get ramadanModeHint =>
      'हर दिन सहरी से इफ़्तार तक रोज़ा, अपने रोज़े और क़ज़ा के दिन गिनें। नाश्ता और रात का खाना सहरी और इफ़्तार बन जाते हैं।';

  @override
  String get ramadanTimesHint => 'अपने शहर का समय रखें और कुछ-कुछ दिन में बदलते रहें।';

  @override
  String ramadanDay(int n) {
    return 'रमज़ान · दिन $n';
  }

  @override
  String get ramadanUntilIftar => 'इफ़्तार तक';

  @override
  String get ramadanEatWindow => 'आप खा सकते हैं';

  @override
  String ramadanIftarAt(String time) {
    return 'इफ़्तार $time पर';
  }

  @override
  String ramadanSuhoorUntil(String time) {
    return 'सहरी $time तक';
  }

  @override
  String get ramadanSkippedToday => 'आज रोज़ा नहीं';

  @override
  String get ramadanSkippedHint => 'यह क़ज़ा के दिन में गिना जाएगा';

  @override
  String ramadanFasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n रोज़े', one: '$n रोज़ा');
    return '$_temp0';
  }

  @override
  String ramadanOwed(int n) {
    return '$n क़ज़ा बाक़ी';
  }

  @override
  String get ramadanSkip => 'आज रोज़ा नहीं';

  @override
  String get ramadanSkipUndo => 'आज रोज़ा है';

  @override
  String get ramadanRestart => 'नया रमज़ान शुरू करें';

  @override
  String get ramadanRestartBody => 'आपके रोज़े और क़ज़ा के दिन फिर से शून्य हो जाएँगे।';

  @override
  String get trendFullView => 'पूरा दृश्य';

  @override
  String get trendTop => 'सबसे भारी सेट';

  @override
  String get trendTopAssisted => 'सबसे कम मदद';

  @override
  String get trendReps => 'सबसे ज़्यादा रेप्स';

  @override
  String get trendVolume => 'वॉल्यूम';

  @override
  String get trendTotalReps => 'कुल रेप्स';

  @override
  String get trendSlope => 'रुझान';

  @override
  String get trendFlat => 'स्थिर';

  @override
  String trendUpMonth(String v) {
    return 'हर महीने लगभग $v बढ़त';
  }

  @override
  String trendDownMonth(String v) {
    return 'हर महीने लगभग $v गिरावट';
  }

  @override
  String trendUpWeek(String v) {
    return 'हर हफ़्ते लगभग $v बढ़त';
  }

  @override
  String trendDownWeek(String v) {
    return 'हर हफ़्ते लगभग $v गिरावट';
  }

  @override
  String get trendFlatLine => 'इस अवधि में स्थिर';

  @override
  String trendPerMonth(String v) {
    return '$v/माह';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/हफ़्ता';
  }

  @override
  String get trendLineHint => 'डैश वाली लाइन आपका रुझान है। हर दिन देखने के लिए चार्ट पर उँगली फेरें।';

  @override
  String get trendNeedMore => 'रुझान देखने के लिए इस अवधि में कुछ बार और दर्ज करें।';

  @override
  String get muscleGoalsHint =>
      'हर मांसपेशी के लिए आप कितने कठिन सेट चाहते हैं। सबके लिए एक स्तर चुनें, फिर किसी भी मांसपेशी को अलग से बदलें।';

  @override
  String get muscleGoalsAll => 'सभी मांसपेशियाँ';

  @override
  String get muscleLevelKeep => 'बनाए रखें';

  @override
  String get muscleLevelLight => 'हल्का';

  @override
  String get muscleLevelStandard => 'मानक';

  @override
  String get muscleLevelHigh => 'ज़्यादा';

  @override
  String get muscleLevelMax => 'बहुत ज़्यादा';

  @override
  String get muscleGoalsWeek => 'प्रति हफ़्ता';

  @override
  String get muscleGoalsMonth => 'प्रति माह';

  @override
  String get muscleGoalOff => 'इसकी ट्रेनिंग नहीं करता';

  @override
  String get muscleGoalReset => 'सबके जैसा';

  @override
  String get muscleGoalsEdit => 'लक्ष्य';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$goal में से $done';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$total में से $n मांसपेशियाँ लक्ष्य पर';
  }

  @override
  String get addMusclesWidget => 'प्रति मांसपेशी सेट विजेट जोड़ें';

  @override
  String get widgetHintMuscles => 'इस हफ़्ते हर मांसपेशी के आपके सेट, सूची के रूप में';

  @override
  String get bodyShareSetting => 'शरीर के वज़न का हिस्सा';

  @override
  String get bodyShareHint =>
      'आप अपने वज़न का कितना हिस्सा उठाते हैं। पुश-अप लगभग 65 %, पुल-अप और स्क्वैट 100 %।';

  @override
  String bodyShareCustom(int percent) {
    return 'आपका अपना मान · $percent % पर लौटने के लिए टैप करें';
  }

  @override
  String get recoveryAdjust => 'समायोजित करें';

  @override
  String get recoverySpeedTitle => 'आपकी रिकवरी';

  @override
  String get recoverySpeedHint => 'अगर मैप कहे कि मांसपेशी तैयार है पर अब भी दर्द है, तो धीमी चुनें।';

  @override
  String get recoverySpeedLabel => 'आप कितनी जल्दी रिकवर होते हैं';

  @override
  String get recoverySpeedFast => 'तेज़';

  @override
  String get recoverySpeedNormal => 'सामान्य';

  @override
  String get recoverySpeedSlow => 'धीमी';

  @override
  String get recoveryHowItWorks =>
      'यह हर सेट को उसके रेप्स, आपके लिए वह कितना भारी था (उस एक्सरसाइज़ में आपके बेस्ट की तुलना में) और दर्ज की गई मेहनत के साथ गिनता है: फ़ेलियर तक का सेट 3 रेप्स बाकी रखने वाले सेट से ज़्यादा थकाता है, और लंबा सेशन उतरने में ज़्यादा समय लेता है।';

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
  String get trendChange => 'इस अवधि में बदलाव';

  @override
  String get trendCount => 'एंट्री';

  @override
  String get trendLow => 'सबसे कम';

  @override
  String get dayTapHint => 'ठीक करने के लिए किसी एक्सरसाइज़ या समय पर टैप करें।';

  @override
  String get forgotEndTitle => 'ख़त्म करना भूल गए?';

  @override
  String forgotEndBody(String time) {
    return 'आपका आख़िरी सेट $time पर था। अगर आप वहीं रुके थे, तो वर्कआउट उसी समय ख़त्म करें ताकि अवधि सही रहे।';
  }

  @override
  String forgotEndAction(String time) {
    return '$time पर ख़त्म करें';
  }

  @override
  String get suppProgressTitle => 'सप्लीमेंट स्ट्रीक';

  @override
  String get suppProgressAll => 'सभी सप्लीमेंट';

  @override
  String get suppStreakNow => 'स्ट्रीक';

  @override
  String get suppStreakBest => 'सबसे लंबी स्ट्रीक';

  @override
  String get suppThisMonth => 'इस महीने';

  @override
  String suppDaysN(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n दिन', one: '$n दिन');
    return '$_temp0';
  }

  @override
  String get suppLegendAll => 'सब लिए';

  @override
  String get suppLegendSome => 'कुछ';

  @override
  String get suppLegendNone => 'छूटे';

  @override
  String get suppEachOne => 'हर एक, पिछले 30 दिन';

  @override
  String get suppSince => 'कब से ले रहे हैं';

  @override
  String get suppTotalTakes => 'कितनी बार लिया';

  @override
  String get suppLast30 => 'पिछले 30 दिन';

  @override
  String get suppNotDueYet => 'अभी कुछ लेना बाक़ी नहीं';

  @override
  String get scanRow => 'बारकोड स्कैन करें';

  @override
  String get scanRowHint => 'GymMane Scanner के साथ';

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
  String get scannerKicker => 'कम्युनिटी ऐप · StrideLift का हिस्सा नहीं';

  @override
  String get scannerBody => 'बारकोड स्कैन करें और वह खाना आपको भेज देता है, जाँचने के लिए तैयार।';

  @override
  String get scannerBody2 => 'यह प्रोडक्ट ऑनलाइन ढूँढता है, इसलिए अलग ऐप में है।';

  @override
  String get scannerGet => 'GymMane Scanner पाएँ';

  @override
  String get routeDistanceCaps => 'दूरी';

  @override
  String get routeSplits => 'स्प्लिट';

  @override
  String get routePaceCaps => 'पेस';

  @override
  String get routeLabel => 'रूट';

  @override
  String get routeMoving => 'चलने का समय';

  @override
  String get routeClimb => 'कुल चढ़ाई';

  @override
  String get routeHeart => 'औसत हार्ट रेट';

  @override
  String get routeSpeed => 'औसत रफ़्तार';

  @override
  String get routeEnergy => 'कैलोरी';

  @override
  String get routeBpm => 'bpm';

  @override
  String get routeLook => 'रूट का स्टाइल';

  @override
  String get routeLookNormal => 'सामान्य';

  @override
  String get routeLook3d => '3D';

  @override
  String get routeLookLed => 'LED';

  @override
  String get routeLineColor => 'लाइन का रंग';

  @override
  String get importRoute => 'रूट इंपोर्ट करें';

  @override
  String get importRouteHint => 'GPX या FIT · Strava, Garmin, Komoot';

  @override
  String get routeNoneFound => 'उस फ़ाइल में कोई रूट नहीं';

  @override
  String get routeAlreadyHere => 'वे रूट पहले से यहाँ थे';

  @override
  String routesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n रूट जुड़े', one: 'रूट जुड़ गया');
    return '$_temp0';
  }

  @override
  String get routeAdd => 'रूट जोड़ें';

  @override
  String get routeAddHint => 'आपकी घड़ी, Strava या Komoot से GPX या FIT';

  @override
  String get useRuler => 'स्केल इस्तेमाल करें';

  @override
  String get aiSetting => 'AI वाले फ़ीचर';

  @override
  String get importPasteHintNoAi => 'यहाँ रूटीन पेस्ट करें: StrideLift से शेयर किया हुआ, JSON या CSV।';

  @override
  String get momentAddNote => 'नोट जोड़ें';

  @override
  String get momentNoteTitle => 'फ़ोटो का नोट';

  @override
  String get momentNoteHint => 'पंप, रोशनी, दिन का समय…';

  @override
  String get saveChangesPickBody => 'जो बदलाव रखने हैं चुनें। अगली बार रूटीन शुरू करने पर वे होंगे।';

  @override
  String get stretchStartNow => 'अभी शुरू करें';

  @override
  String get stretchStartHint => 'सिर्फ़ इस स्ट्रेच का सेशन, दर्ज करने के लिए';

  @override
  String get stretchAddToSession => 'वर्कआउट में जोड़ें';

  @override
  String get stretchAddHint => 'यह आपके खुले वर्कआउट में जुड़ता है';

  @override
  String get hevyPasteRow => 'Hevy से वर्कआउट पेस्ट करें';

  @override
  String get hevyPasteHint =>
      'Hevy में वर्कआउट को टेक्स्ट के रूप में शेयर करें, कॉपी करें और यहाँ पेस्ट करें। एक्सरसाइज़ नाम से लाइब्रेरी से मिलाई जाती हैं।';

  @override
  String get hevyPasteNothing => 'इस टेक्स्ट में अभी कोई सेट नहीं।';

  @override
  String get hevyImport => 'इतिहास में जोड़ें';

  @override
  String get routesBeta => 'रूट';

  @override
  String get routesBetaHint => 'GPX या FIT फ़ाइलों से दौड़, साइकिलिंग और हाइक';

  @override
  String get routesEmpty =>
      'Strava, Garmin, Komoot या अपनी घड़ी (GPX या FIT) से कोई दौड़, साइकिलिंग या हाइक इंपोर्ट करें और वह नक्शे, स्प्लिट और बेस्ट के साथ यहाँ दिखेगी।';

  @override
  String routesHomeDetail(int n, String distance) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n रूट', one: '$n रूट');
    return 'इस महीने $_temp0 · $distance';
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
  String get routeBestsCaps => 'बेस्ट';

  @override
  String get routeRecord => 'रिकॉर्ड';

  @override
  String get routeLongest => 'सबसे लंबा';

  @override
  String routeYourBest(String time) {
    return 'आपका बेस्ट $time';
  }

  @override
  String get widgetGlassSetting => 'आर-पार दिखने वाला बैकग्राउंड';

  @override
  String get widgetGlassHint =>
      'विजेट के पीछे आपका वॉलपेपर दिखता है। One UI 7 या नए वाले Samsung पर धुंधला दिखता है।';

  @override
  String get widgetOpacity => 'गाढ़ापन';

  @override
  String get saveToMyFoods => 'मेरे खाने में सेव करें';

  @override
  String get savedToMyFoods => 'मेरे खाने में सेव हुआ';

  @override
  String get feelTitle => 'कैसा रहा?';

  @override
  String get feelStars => 'रेटिंग';

  @override
  String get feelStrain => 'मेहनत';

  @override
  String get strainLevel1 => 'आसान';

  @override
  String get strainLevel2 => 'आराम से';

  @override
  String get strainLevel3 => 'कठिन';

  @override
  String get strainLevel4 => 'बहुत कठिन';

  @override
  String get strainLevel5 => 'पूरा ज़ोर';

  @override
  String get stickerAdd => 'एक और जोड़ें';

  @override
  String get inYourRoutines => 'आपके रूटीन में';

  @override
  String get progEffortCap => 'अधिकतम मेहनत';

  @override
  String nextTough(String cap) {
    return 'वही वज़न: पिछली बार $cap से आगे गया था';
  }

  @override
  String get colorPickTitle => 'आपका रंग';

  @override
  String get colorPickUse => 'यह रंग लें';

  @override
  String get tplCalisPush => 'निगेटिव से एक हाथ वाले पुश-अप तक, बॉडीवेट पुश के 5 लेवल';

  @override
  String get tplCalisPull => 'वार्म-अप, फिर रो और लटकने से सख़्त पुल-अप तक 5 लेवल';

  @override
  String get tplCalisSquat => 'वार्म-अप, फिर डीप स्क्वाट से बिना सहारे पिस्टल स्क्वाट तक 5 लेवल';

  @override
  String get holdToFinish => 'ख़त्म करने के लिए दबाए रखें';

  @override
  String get arrangeAction => 'क्रम सजाएँ';

  @override
  String get arrangeTitle => 'इस रूटीन का क्रम सजाएँ';

  @override
  String get arrangeSpread => 'मांसपेशियाँ फैलाएँ';

  @override
  String get arrangeSpreadHint => 'क्रम ऐसे बदलता है कि एक ही मांसपेशी लगातार दो बार न आए';

  @override
  String get arrangePair => 'सुपरसेट बनाएँ';

  @override
  String get arrangePairHint => 'आगे-पीछे की उन एक्सरसाइज़ को जोड़ता है जिनमें कोई मांसपेशी एक जैसी नहीं';

  @override
  String get arrangeSpreadDone => 'रूटीन का क्रम बदल गया';

  @override
  String arrangePairDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n सुपरसेट बने',
      one: '$n सुपरसेट बना',
    );
    return '$_temp0';
  }

  @override
  String get arrangeNothing => 'क्रम पहले से सही है';

  @override
  String get wearHeartLive => 'वर्कआउट के दौरान हार्ट रेट';

  @override
  String bpReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रीडिंग',
      one: '$n रीडिंग',
      zero: 'अभी कोई रीडिंग नहीं',
    );
    return '$_temp0';
  }

  @override
  String get bpNormal => 'सामान्य';

  @override
  String get bpElevated => 'थोड़ा बढ़ा हुआ';

  @override
  String get bpStage1 => 'हाई · स्टेज 1';

  @override
  String get bpStage2 => 'हाई · स्टेज 2';

  @override
  String get bpCrisis => 'बहुत ज़्यादा';

  @override
  String get bpInNormal => 'सामान्य रीडिंग';

  @override
  String bpShare(int a, int b) {
    return '$b में से $a';
  }

  @override
  String get bpAvgPulse => 'औसत पल्स';

  @override
  String get bpGuide => 'श्रेणियाँ AHA गाइड के हिसाब से हैं: 120/80 से कम सामान्य है।';

  @override
  String get bpEmpty => 'अपना ब्लड प्रेशर दर्ज करें और यहाँ देखें: ताज़ा रीडिंग, बदलाव और हर एंट्री।';

  @override
  String get bpDeleteTitle => 'यह रीडिंग हटाएँ?';

  @override
  String get historyAsRoutine => 'रूटीन के रूप में सेव करें';

  @override
  String get historyAllWarmup => 'सब को वार्म-अप चिह्नित करें';

  @override
  String get historyUnmarkWarmup => 'वार्म-अप हटाएँ';

  @override
  String get openExerciseSettings => 'एक्सरसाइज़ सेटिंग्स';

  @override
  String get suppOrderTitle => 'सप्लीमेंट का क्रम';

  @override
  String get suppOrderHint => 'उन्हें खींचकर उसी क्रम में रखें जिसमें आप लेते हैं।';

  @override
  String get suppOrderByTime => 'समय के हिसाब से';

  @override
  String suppHistoryTitle(String date) {
    return '$date से हर दिन लिया?';
  }

  @override
  String suppHistoryBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'जिन $count दिनों में लेना था उन पर टिक लगेगा, ताकि आपके आँकड़े आपके इतिहास से शुरू हों।',
      one: 'जिस $count दिन लेना था उस पर टिक लगेगा, ताकि आपके आँकड़े आपके इतिहास से शुरू हों।',
    );
    return '$_temp0 बाद में किसी भी दिन का टिक हटा सकते हैं।';
  }

  @override
  String get suppHistoryYes => 'टिक लगाएँ';

  @override
  String get suppHistoryNo => 'खाली से शुरू करें';

  @override
  String suppHistoryDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिनों पर टिक लगा',
      one: '$count दिन पर टिक लगा',
    );
    return '$_temp0';
  }

  @override
  String get hcSection => 'Health Connect';

  @override
  String get hcFoodWrite => 'अपने भोजन सेव करें';

  @override
  String get hcFoodWriteHint =>
      'आपका दर्ज किया हर खाना कैलोरी और पोषक तत्वों के साथ Health Connect में जाता है, ताकि दूसरे ऐप भी उसे गिनें। पिछले 30 दिन भी भेजे जाते हैं।';

  @override
  String get monthlyAvgTitle => 'महीने का औसत';

  @override
  String get yearlyAvgTitle => 'साल का औसत';

  @override
  String get weightDeleteTitle => 'यह वज़न एंट्री हटाएँ?';

  @override
  String get filterPinHint => 'बार पर पिन करने के लिए फ़िल्टर को दबाए रखें';

  @override
  String get filterUnpinned => 'बार से अनपिन हुआ';

  @override
  String get voicePointStart => 'शुरू करने पर यह पहला सेट बताता है। आप आराम न करें तो तुरंत अगला बताता है।';

  @override
  String get dayStartSetting => 'दिन की शुरुआत';

  @override
  String get dayStartMidnight => 'आधी रात';

  @override
  String get dayStartHint =>
      'इस समय से पहले दर्ज की हर चीज़ (वर्कआउट, भोजन, पानी) पिछले दिन में गिनी जाती है। देर से सोते हों तो काम की है।';

  @override
  String get voiceLangLabel => 'आवाज़ की भाषा';

  @override
  String get voiceLangSame => 'ऐप वाली ही';

  @override
  String get voiceLangHint => 'यह ऐप की भाषा से अलग हो सकती है';

  @override
  String platesFrom(String gym) {
    return '$gym की प्लेटें';
  }

  @override
  String get platesStandard => 'स्टैंडर्ड प्लेटें';

  @override
  String get platesSetYours => 'अपनी सेट करें';

  @override
  String get progScheme => 'सेट का तरीक़ा';

  @override
  String get progSchemeStraight => 'एक जैसे';

  @override
  String get progSchemeTop => 'टॉप सेट';

  @override
  String get progSchemePyramid => 'पिरामिड';

  @override
  String get progSchemeTopHint => 'एक भारी सेट, फिर हल्के। भारी वाले से तय होता है कि वज़न कब बढ़ेगा।';

  @override
  String get progSchemePyramidHint =>
      'हर सेट हल्का, 2 रेप्स ज़्यादा। पहले वाले से तय होता है कि वज़न कब बढ़ेगा।';

  @override
  String get progSchemeDrop => 'हल्के सेट';

  @override
  String get progSchemeNext => 'अगली बार';

  @override
  String get shareInstagramStory => 'अपनी Instagram स्टोरी पर शेयर करें';

  @override
  String get progWave => '5/3/1';

  @override
  String get progWaveHint =>
      '4 हफ़्ते: 5, 3, 5/3/1 और एक हल्का, ट्रेनिंग मैक्स के आधार पर। आख़िरी सेट पूरा करें तो वज़न बढ़ता है।';

  @override
  String get progWaveTm => 'ट्रेनिंग मैक्स';

  @override
  String get progWaveStep => 'हर साइकल में बढ़ाएँ';

  @override
  String get progWaveExtra => 'हल्के एक्स्ट्रा सेट';

  @override
  String get progWaveFail => 'चूक गए? इतना घटाएँ';

  @override
  String progWaveWeek(int n) {
    return '4 में से हफ़्ता $n';
  }

  @override
  String get progWaveNoTm => 'शुरू करने के लिए ट्रेनिंग मैक्स डालें: आपके सबसे भारी सिंगल का लगभग 90 %।';

  @override
  String nextWave(int n) {
    return '4 में से हफ़्ता $n · आख़िरी सेट में जितने हो सकें';
  }

  @override
  String get nextWaveLight => 'हल्का हफ़्ता: साइकल यहाँ पूरा होता है';

  @override
  String repOfN(int n, int total) {
    return 'रेप $n / $total';
  }

  @override
  String get repHold => 'हर रेप रोककर रखें';

  @override
  String get repHoldHint => 'रिहैब और कंट्रोल के लिए';

  @override
  String get repHoldOn => 'आपके लिए हर होल्ड गिनता है';

  @override
  String startRepHold(int reps, int s) {
    return 'शुरू करें · $reps × $s सेकंड';
  }

  @override
  String get rampUsed => 'आपके ऑटो वार्म-अप इसे इस्तेमाल करते हैं';

  @override
  String get rampAdd => 'स्टेप जोड़ें';

  @override
  String rampStep(int n) {
    return 'वार्म-अप स्टेप $n';
  }

  @override
  String get rampPct => 'आपके वर्किंग वज़न का';

  @override
  String get rampReps => 'रेप्स';

  @override
  String get rampRemove => 'स्टेप हटाएँ';

  @override
  String get rampReset => 'आम रैंप पर लौटें';

  @override
  String get detailTargetPectoralisMajor => 'पेक्टोरेलिस मेजर';

  @override
  String get detailTargetPectoralisMajorClavicular => 'पेक्टोरेलिस मेजर (क्लैविकुलर भाग)';

  @override
  String get detailTargetPectoralisMajorSternocostal => 'पेक्टोरेलिस मेजर (स्टर्नोकोस्टल भाग)';

  @override
  String get detailTargetPectoralisMajorAbdominal => 'पेक्टोरेलिस मेजर (एब्डॉमिनल भाग)';

  @override
  String get detailTargetPectoralisMinor => 'पेक्टोरेलिस माइनर';

  @override
  String get detailTargetDeltoidAnterior => 'एंटीरियर डेल्टॉइड';

  @override
  String get detailTargetDeltoidLateral => 'लैटरल डेल्टॉइड';

  @override
  String get detailTargetDeltoidPosterior => 'पोस्टीरियर डेल्टॉइड';

  @override
  String get detailTargetTrapeziusUpper => 'अपर ट्रैपीज़ियस';

  @override
  String get detailTargetTrapeziusMiddle => 'मिडल ट्रैपीज़ियस';

  @override
  String get detailTargetTrapeziusLower => 'लोअर ट्रैपीज़ियस';

  @override
  String get detailTargetSerratusAnterior => 'सेरेटस एंटीरियर';

  @override
  String get detailTargetRhomboids => 'रॉम्बॉइड्स';

  @override
  String get detailTargetRhomboidMajor => 'रॉम्बॉइड मेजर';

  @override
  String get detailTargetRhomboidMinor => 'रॉम्बॉइड माइनर';

  @override
  String get detailTargetLevatorScapulae => 'लेवेटर स्कैप्युली';

  @override
  String get detailTargetLatissimusDorsi => 'लैटिसिमस डॉर्साई';

  @override
  String get detailTargetTeresMajor => 'टेरीज़ मेजर';

  @override
  String get detailTargetSupraspinatus => 'सुप्रास्पाइनेटस';

  @override
  String get detailTargetInfraspinatus => 'इन्फ्रास्पाइनेटस';

  @override
  String get detailTargetTeresMinor => 'टेरीज़ माइनर';

  @override
  String get detailTargetSubscapularis => 'सबस्कैप्युलैरिस';

  @override
  String get detailTargetBicepsBrachii => 'बाइसेप्स ब्रेकाई';

  @override
  String get detailTargetBicepsBrachiiLong => 'बाइसेप्स ब्रेकाई (लॉन्ग हेड)';

  @override
  String get detailTargetBicepsBrachiiShort => 'बाइसेप्स ब्रेकाई (शॉर्ट हेड)';

  @override
  String get detailTargetBrachialis => 'ब्रेकियैलिस';

  @override
  String get detailTargetBrachioradialis => 'ब्रेकियोरेडियैलिस';

  @override
  String get detailTargetTricepsBrachii => 'ट्राइसेप्स ब्रेकाई';

  @override
  String get detailTargetTricepsBrachiiLong => 'ट्राइसेप्स ब्रेकाई (लॉन्ग हेड)';

  @override
  String get detailTargetTricepsBrachiiLateral => 'ट्राइसेप्स ब्रेकाई (लैटरल हेड)';

  @override
  String get detailTargetTricepsBrachiiMedial => 'ट्राइसेप्स ब्रेकाई (मीडियल हेड)';

  @override
  String get detailTargetAnconeus => 'एन्कोनियस';

  @override
  String get detailTargetForearmPronators => 'फ़ोरआर्म प्रोनेटर';

  @override
  String get detailTargetPronatorTeres => 'प्रोनेटर टेरीज़';

  @override
  String get detailTargetPronatorQuadratus => 'प्रोनेटर क्वाड्रेटस';

  @override
  String get detailTargetForearmSupinators => 'फ़ोरआर्म सुपिनेटर';

  @override
  String get detailTargetSupinator => 'सुपिनेटर';

  @override
  String get detailTargetWristFlexors => 'रिस्ट फ्लेक्सर';

  @override
  String get detailTargetFlexorCarpiRadialis => 'फ्लेक्सर कार्पी रेडियैलिस';

  @override
  String get detailTargetFlexorCarpiUlnaris => 'फ्लेक्सर कार्पी अल्नैरिस';

  @override
  String get detailTargetPalmarisLongus => 'पाल्मैरिस लॉन्गस';

  @override
  String get detailTargetWristExtensors => 'रिस्ट एक्सटेंसर';

  @override
  String get detailTargetExtensorCarpiRadialisLongus => 'एक्सटेंसर कार्पी रेडियैलिस लॉन्गस';

  @override
  String get detailTargetExtensorCarpiRadialisBrevis => 'एक्सटेंसर कार्पी रेडियैलिस ब्रेविस';

  @override
  String get detailTargetExtensorCarpiUlnaris => 'एक्सटेंसर कार्पी अल्नैरिस';

  @override
  String get detailTargetExtrinsicFingerFlexors => 'एक्सट्रिंसिक फ़िंगर फ्लेक्सर';

  @override
  String get detailTargetFlexorDigitorumSuperficialis => 'फ्लेक्सर डिजिटोरम सुपरफ़िशियैलिस';

  @override
  String get detailTargetFlexorDigitorumProfundus => 'फ्लेक्सर डिजिटोरम प्रोफ़ंडस';

  @override
  String get detailTargetFlexorPollicisLongus => 'फ्लेक्सर पॉलिसिस लॉन्गस';

  @override
  String get detailTargetExtrinsicFingerExtensors => 'एक्सट्रिंसिक फ़िंगर एक्सटेंसर';

  @override
  String get detailTargetExtensorDigitorum => 'एक्सटेंसर डिजिटोरम';

  @override
  String get detailTargetExtensorIndicis => 'एक्सटेंसर इंडिसिस';

  @override
  String get detailTargetExtensorDigitiMinimi => 'एक्सटेंसर डिजिटी मिनिमी';

  @override
  String get detailTargetExtensorPollicisLongus => 'एक्सटेंसर पॉलिसिस लॉन्गस';

  @override
  String get detailTargetExtensorPollicisBrevis => 'एक्सटेंसर पॉलिसिस ब्रेविस';

  @override
  String get detailTargetThenarMuscles => 'थीनर मांसपेशियाँ';

  @override
  String get detailTargetHypothenarMuscles => 'हाइपोथीनर मांसपेशियाँ';

  @override
  String get detailTargetHandInterossei => 'हाथ की इंटरऑसाई';

  @override
  String get detailTargetHandLumbricals => 'हाथ की लम्ब्रिकल';

  @override
  String get detailTargetAdductorPollicis => 'एडक्टर पॉलिसिस';

  @override
  String get detailTargetRectusAbdominis => 'रेक्टस एब्डॉमिनिस';

  @override
  String get detailTargetAbdominalObliques => 'एब्डॉमिनल ऑब्लीक';

  @override
  String get detailTargetExternalOblique => 'एक्सटर्नल ऑब्लीक';

  @override
  String get detailTargetInternalOblique => 'इंटर्नल ऑब्लीक';

  @override
  String get detailTargetTransversusAbdominis => 'ट्रांसवर्सस एब्डॉमिनिस';

  @override
  String get detailTargetErectorSpinae => 'इरेक्टर स्पाइनी';

  @override
  String get detailTargetIliocostalis => 'इलियोकोस्टैलिस (इरेक्टर स्पाइनी का हिस्सा)';

  @override
  String get detailTargetLongissimus => 'लॉन्गिसिमस (इरेक्टर स्पाइनी का हिस्सा)';

  @override
  String get detailTargetSpinalis => 'स्पाइनैलिस (इरेक्टर स्पाइनी का हिस्सा)';

  @override
  String get detailTargetLumbarMultifidus => 'लम्बर मल्टीफ़िडस';

  @override
  String get detailTargetSemispinalisThoracis => 'सेमीस्पाइनैलिस थोरैसिस';

  @override
  String get detailTargetQuadratusLumborum => 'क्वाड्रेटस लम्बोरम';

  @override
  String get detailTargetQuadriceps => 'क्वाड्रिसेप्स';

  @override
  String get detailTargetVasti => 'वैस्टाई';

  @override
  String get detailTargetRectusFemoris => 'रेक्टस फ़ीमोरिस';

  @override
  String get detailTargetVastusLateralis => 'वैस्टस लैटरैलिस';

  @override
  String get detailTargetVastusMedialis => 'वैस्टस मीडियैलिस';

  @override
  String get detailTargetVastusIntermedius => 'वैस्टस इंटरमीडियस';

  @override
  String get detailTargetHipExtendingHamstrings => 'कूल्हा सीधा करने वाली हैमस्ट्रिंग';

  @override
  String get detailTargetKneeFlexingHamstrings => 'घुटना मोड़ने वाली हैमस्ट्रिंग';

  @override
  String get detailTargetBicepsFemorisLong => 'बाइसेप्स फ़ीमोरिस (लॉन्ग हेड)';

  @override
  String get detailTargetBicepsFemorisShort => 'बाइसेप्स फ़ीमोरिस (शॉर्ट हेड)';

  @override
  String get detailTargetSemitendinosus => 'सेमीटेंडिनोसस';

  @override
  String get detailTargetSemimembranosus => 'सेमीमेम्ब्रेनोसस';

  @override
  String get detailTargetGluteusMaximus => 'ग्लूटियस मैक्सिमस';

  @override
  String get detailTargetGluteusMedius => 'ग्लूटियस मीडियस';

  @override
  String get detailTargetGluteusMinimus => 'ग्लूटियस मिनिमस';

  @override
  String get detailTargetGlutealAbductors => 'ग्लूटियल एबडक्टर';

  @override
  String get detailTargetTricepsSurae => 'ट्राइसेप्स सूरी';

  @override
  String get detailTargetGastrocnemiusMedial => 'गैस्ट्रोक्नीमियस (मीडियल हेड)';

  @override
  String get detailTargetGastrocnemiusLateral => 'गैस्ट्रोक्नीमियस (लैटरल हेड)';

  @override
  String get detailTargetSoleus => 'सोलियस';

  @override
  String get detailRegionChest => 'छाती';

  @override
  String get detailRegionShoulders => 'कंधे और ऊपरी पीठ';

  @override
  String get detailRegionArms => 'बाँहें और हाथ';

  @override
  String get detailRegionTrunk => 'धड़ और रीढ़';

  @override
  String get detailRegionLegs => 'ग्लूट्स और पैर';

  @override
  String get detailTargets => 'मांसपेशियाँ विस्तार से';

  @override
  String get detailSets => 'मांसपेशियाँ विस्तार से';

  @override
  String get detailEmptySelection => 'अभी कोई नहीं';

  @override
  String get detailSearchTargets => 'मांसपेशी खोजें';

  @override
  String get detailClear => 'सब हटाएँ';

  @override
  String get detailReset => 'डिफ़ॉल्ट वापस लाएँ';

  @override
  String get detailCreate => 'आपका अपना लेबल';

  @override
  String get detailLabelName => 'नया लेबल';

  @override
  String get detailDuplicateLabel => 'यह नाम पहले से है';

  @override
  String get detailUnavailable => 'हटाया गया लेबल';

  @override
  String get detailExplain => 'एक सेट उन सभी मांसपेशियों में गिना जाता है जिन पर वह काम करता है।';

  @override
  String get detailAnatomy => 'मांसपेशियाँ';

  @override
  String get detailGroups => 'ग्रुप';

  @override
  String get detailCustom => 'आपके लेबल';

  @override
  String get detailNoSets => 'इस अवधि में अभी कोई सेट नहीं';

  @override
  String get detailNoAssigned => 'इन सेट को छाँटने के लिए अपनी एक्सरसाइज़ एडिट करें';

  @override
  String get detailShowZero => 'बिना ट्रेनिंग वाली दिखाएँ';

  @override
  String get detailZero => 'कोई सेट नहीं';

  @override
  String get detailTargetNeckFlexors => 'गर्दन के फ्लेक्सर';

  @override
  String get detailTargetNeckExtensors => 'गर्दन के एक्सटेंसर';

  @override
  String get detailTargetNeckLateralFlexors => 'गर्दन के लैटरल फ्लेक्सर';

  @override
  String get detailTargetSternocleidomastoid => 'स्टर्नोक्लीडोमैस्टॉइड';

  @override
  String get detailTargetScaleneAnterior => 'एंटीरियर स्केलीन';

  @override
  String get detailTargetScaleneMiddle => 'मिडल स्केलीन';

  @override
  String get detailTargetScalenePosterior => 'पोस्टीरियर स्केलीन';

  @override
  String get detailTargetLongusColli => 'लॉन्गस कोलाई';

  @override
  String get detailTargetLongusCapitis => 'लॉन्गस कैपिटिस';

  @override
  String get detailTargetSpleniusCapitis => 'स्प्लीनियस कैपिटिस';

  @override
  String get detailTargetSpleniusCervicis => 'स्प्लीनियस सर्विसिस';

  @override
  String get detailTargetSemispinalisCapitis => 'सेमीस्पाइनैलिस कैपिटिस';

  @override
  String get detailTargetSemispinalisCervicis => 'सेमीस्पाइनैलिस सर्विसिस';

  @override
  String get detailTargetCervicalMultifidus => 'सर्वाइकल मल्टीफ़िडस';

  @override
  String get detailTargetHipAdductors => 'हिप एडक्टर';

  @override
  String get detailTargetAdductorMagnus => 'एडक्टर मैग्नस';

  @override
  String get detailTargetAdductorMagnusAdductor => 'एडक्टर मैग्नस (एडक्टर भाग)';

  @override
  String get detailTargetAdductorMagnusIschiocondylar => 'एडक्टर मैग्नस (इस्कियोकॉन्डिलर भाग)';

  @override
  String get detailTargetAdductorLongus => 'एडक्टर लॉन्गस';

  @override
  String get detailTargetAdductorBrevis => 'एडक्टर ब्रेविस';

  @override
  String get detailTargetGracilis => 'ग्रेसिलिस';

  @override
  String get detailTargetPectineus => 'पेक्टिनियस';

  @override
  String get detailTargetHipFlexors => 'हिप फ्लेक्सर';

  @override
  String get detailTargetIliopsoas => 'इलियोसोएस';

  @override
  String get detailTargetIliacus => 'इलियेकस';

  @override
  String get detailTargetPsoasMajor => 'सोएस मेजर';

  @override
  String get detailTargetSartorius => 'सार्टोरियस';

  @override
  String get detailTargetTensorFasciaeLatae => 'टेंसर फ़ेशी लेटी';

  @override
  String get detailTargetDeepHipRotators => 'गहरे हिप रोटेटर';

  @override
  String get detailTargetPiriformis => 'पिरिफ़ॉर्मिस';

  @override
  String get detailTargetObturatorInternus => 'ऑब्ट्यूरेटर इंटर्नस';

  @override
  String get detailTargetObturatorExternus => 'ऑब्ट्यूरेटर एक्सटर्नस';

  @override
  String get detailTargetGemellusSuperior => 'सुपीरियर जेमेलस';

  @override
  String get detailTargetGemellusInferior => 'इन्फ़ीरियर जेमेलस';

  @override
  String get detailTargetQuadratusFemoris => 'क्वाड्रेटस फ़ीमोरिस';

  @override
  String get detailTargetAnkleDorsiflexors => 'टखने के डॉर्सीफ्लेक्सर';

  @override
  String get detailTargetLateralFibularis => 'लैटरल फ़िब्युलैरिस मांसपेशियाँ';

  @override
  String get detailTargetTibialisAnterior => 'टिबियैलिस एंटीरियर';

  @override
  String get detailTargetTibialisPosterior => 'टिबियैलिस पोस्टीरियर';

  @override
  String get detailTargetFibularisLongus => 'फ़िब्युलैरिस लॉन्गस';

  @override
  String get detailTargetFibularisBrevis => 'फ़िब्युलैरिस ब्रेविस';

  @override
  String get detailTargetFibularisTertius => 'फ़िब्युलैरिस टर्शियस';

  @override
  String get detailTargetExtrinsicToeFlexors => 'एक्सट्रिंसिक टो फ्लेक्सर';

  @override
  String get detailTargetExtrinsicToeExtensors => 'एक्सट्रिंसिक टो एक्सटेंसर';

  @override
  String get detailTargetFlexorHallucisLongus => 'फ्लेक्सर हैल्यूसिस लॉन्गस';

  @override
  String get detailTargetFlexorDigitorumLongus => 'फ्लेक्सर डिजिटोरम लॉन्गस';

  @override
  String get detailTargetExtensorHallucisLongus => 'एक्सटेंसर हैल्यूसिस लॉन्गस';

  @override
  String get detailTargetExtensorDigitorumLongus => 'एक्सटेंसर डिजिटोरम लॉन्गस';

  @override
  String get detailTargetIntrinsicFootMuscles => 'पैर के अंदरूनी मसल';

  @override
  String get detailTargetAbductorHallucis => 'एबडक्टर हैल्यूसिस';

  @override
  String get detailTargetFlexorHallucisBrevis => 'फ्लेक्सर हैल्यूसिस ब्रेविस';

  @override
  String get detailTargetAdductorHallucis => 'एडक्टर हैल्यूसिस';

  @override
  String get detailTargetAbductorDigitiMinimiFoot => 'एबडक्टर डिजिटी मिनिमी (पैर)';

  @override
  String get detailTargetFlexorDigitiMinimiBrevisFoot => 'फ्लेक्सर डिजिटी मिनिमी ब्रेविस (पैर)';

  @override
  String get detailTargetFlexorDigitorumBrevis => 'फ्लेक्सर डिजिटोरम ब्रेविस';

  @override
  String get detailTargetQuadratusPlantae => 'क्वाड्रेटस प्लांटी';

  @override
  String get detailTargetFootLumbricals => 'पैर की लम्ब्रिकल';

  @override
  String get detailTargetPlantarInterossei => 'प्लांटर इंटरऑसाई';

  @override
  String get detailTargetDorsalFootInterossei => 'पैर की डॉर्सल इंटरऑसाई';

  @override
  String get detailTargetExtensorDigitorumBrevis => 'एक्सटेंसर डिजिटोरम ब्रेविस';

  @override
  String get detailTargetExtensorHallucisBrevis => 'एक्सटेंसर हैल्यूसिस ब्रेविस';

  @override
  String get detailRegionNeck => 'गर्दन';

  @override
  String get detailRegionHip => 'कूल्हा';

  @override
  String get detailRegionFoot => 'पिंडली और पैर';

  @override
  String get detailNoMatches => 'कुछ नहीं मिला';

  @override
  String get detailSelected => 'चुना हुआ';

  @override
  String get detailTargetGastrocnemius => 'गैस्ट्रोक्नीमियस';

  @override
  String get detailManageLabel => 'नाम बदलें या हटाएँ';

  @override
  String get detailDeleteLabel => 'लेबल हटाएँ?';

  @override
  String detailDeleteLabelBody(String name) {
    return '$name इसे इस्तेमाल करने वाली हर एक्सरसाइज़ से हट जाएगा। आपके वर्कआउट वैसे ही रहेंगे।';
  }

  @override
  String detailCustomName(String name) {
    return '$name (आपका)';
  }

  @override
  String detailDuplicateName(String name, String index) {
    return '$name ($index)';
  }

  @override
  String get detailLabelHint => 'ग्रिप, मोबिलिटी…';

  @override
  String detailCreateNamed(String name) {
    return '“$name” जोड़ें';
  }

  @override
  String detailUnclassifiedSets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेट का अभी कोई विवरण नहीं।',
      one: '$count सेट का अभी कोई विवरण नहीं।',
    );
    return '$_temp0';
  }

  @override
  String get runTitle => 'दौड़ और खेल';

  @override
  String get runHomeStart => 'GPS के साथ दौड़, सैर, हाइक या साइकिल';

  @override
  String runHomeWeek(String distance) {
    return 'पिछले 7 दिनों में $distance';
  }

  @override
  String get runStart => 'शुरू करें';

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
  String get runPause => 'रोकें';

  @override
  String get runResume => 'जारी रखें';

  @override
  String get runFinish => 'ख़त्म करने के लिए दबाए रखें';

  @override
  String get runDiscard => 'हटाएँ';

  @override
  String get runDiscardTitle => 'यह गतिविधि हटाएँ?';

  @override
  String get runDiscardBody => 'अब तक रिकॉर्ड हुआ रूट और समय हट जाएगा।';

  @override
  String get runRun => 'दौड़';

  @override
  String get runWalk => 'सैर';

  @override
  String get runHike => 'हाइक';

  @override
  String get runRide => 'साइकिल';

  @override
  String get runDistance => 'दूरी';

  @override
  String get runTime => 'समय';

  @override
  String get runPaceNow => 'अभी का पेस';

  @override
  String get runPaceAvg => 'औसत पेस';

  @override
  String get runSpeedNow => 'अभी की रफ़्तार';

  @override
  String get runSpeedAvg => 'औसत रफ़्तार';

  @override
  String get runSplit => 'पिछला किमी';

  @override
  String get runSearching => 'GPS खोज रहे हैं';

  @override
  String get runGpsGood => 'GPS तैयार';

  @override
  String get runGpsWeak => 'कमज़ोर GPS सिग्नल';

  @override
  String get runPaused => 'रुका हुआ';

  @override
  String get runRecording => 'रिकॉर्ड हो रहा है';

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
  String get runRecovered => 'हमने आपकी गतिविधि सेव रखी थी। इसे जारी रखें या अभी ख़त्म करें।';

  @override
  String get runDenied => 'अपना रूट रिकॉर्ड करने के लिए लोकेशन की अनुमति दें।';

  @override
  String get runBlocked => 'लोकेशन ब्लॉक है। ऐप की सेटिंग्स में चालू करें।';

  @override
  String get runServiceOff => 'शुरू करने के लिए फ़ोन की लोकेशन चालू करें।';

  @override
  String get runOpenSettings => 'सेटिंग्स खोलें';

  @override
  String get runTooShort => 'सेव करने के लिए बहुत छोटा है';

  @override
  String get runIntro => 'स्क्रीन बंद होने पर भी आपका रूट रिकॉर्ड होता है। यह आपके फ़ोन पर रहता है।';

  @override
  String get runNotifText => 'आपका रूट रिकॉर्ड हो रहा है';

  @override
  String get runLogSport => 'दूसरा खेल दर्ज करें';

  @override
  String get sportAll => 'All sports';

  @override
  String get runLogHint => 'जो भी आपने बिना GPS के किया';

  @override
  String get runLogDuration => 'कितनी देर';

  @override
  String get runLogDistance => 'दूरी (वैकल्पिक)';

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
  String get runLogWhen => 'ख़त्म हुआ';

  @override
  String get runLogSave => 'गतिविधि सेव करें';

  @override
  String get runLogged => 'गतिविधि सेव हुई';

  @override
  String get rpTitle => 'रनिंग प्लान';

  @override
  String get rpHint => 'पहली दौड़ से मैराथन तक';

  @override
  String get rpAsk => 'आप किसके लिए दौड़ रहे हैं?';

  @override
  String get rpGoal5k => 'बिना रुके 5 किमी दौड़ें';

  @override
  String get rpGoal5kHint =>
      'नए लोगों के लिए। 9 हफ़्ते, हफ़्ते में 3 दौड़, पैदल ब्रेक धीरे-धीरे ख़त्म होते हैं।';

  @override
  String rpGoalWeeks(int weeks) {
    return '$weeks हफ़्ते, हफ़्ते में 3 से 5 दौड़';
  }

  @override
  String get rpHalf => 'हाफ़ मैराथन';

  @override
  String get rpMarathon => 'मैराथन';

  @override
  String get rpPerWeek => 'हफ़्ते में दौड़';

  @override
  String get rpRaceDate => 'रेस की तारीख़';

  @override
  String get rpRaceNone => 'अभी तारीख़ नहीं';

  @override
  String get rpDays => 'आपके दिन';

  @override
  String get rpDaysHint => 'जो दिन ठीक लगें चुनें। तेज़ और लंबी दौड़ के बीच आराम का दिन मदद करता है।';

  @override
  String rpBaseAsk(String distance) {
    return 'क्या पिछले महीने आपने एक बार में $distance या ज़्यादा दौड़ा है?';
  }

  @override
  String get rpYes => 'हाँ';

  @override
  String get rpNotYet => 'अभी नहीं';

  @override
  String rpBaseMissing(String goal) {
    return 'तो पहले आधार बनाएँ। $goal अच्छा अगला क़दम है, इस लक्ष्य पर बाद में लौट सकते हैं।';
  }

  @override
  String rpChooseGoal(String goal) {
    return 'चुनें: $goal';
  }

  @override
  String rpStartsOn(String date) {
    return 'काफ़ी समय है। प्लान $date से शुरू होगा। तब तक आराम से दौड़ते रहें।';
  }

  @override
  String rpStartsLate(int weeks, int week) {
    return 'आपकी रेस $weeks हफ़्ते दूर है, इसलिए आप प्लान में हफ़्ता $week से जुड़ेंगे।';
  }

  @override
  String rpBigStep(int minutes) {
    return 'आपकी पहली लंबी दौड़ लगभग $minutes मिनट की होगी, जो हाल की सबसे लंबी दौड़ से काफ़ी ज़्यादा है। छोटा लक्ष्य या बाद की रेस ज़्यादा सुरक्षित है।';
  }

  @override
  String rpTooShort(int weeks, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks हफ़्ते',
      one: '$weeks हफ़्ता',
    );
    return '$_temp0 सुरक्षित तैयारी के लिए बहुत कम है। पूरा प्लान $date से वाली रेस में फ़िट होता है, या छोटा लक्ष्य चुनें।';
  }

  @override
  String rpPreview(int runs, int first, int peak) {
    return 'पहला हफ़्ता: $runs दौड़, सबसे लंबी $first मिनट। सबसे ऊँचे पड़ाव पर लंबी दौड़ $peak मिनट की।';
  }

  @override
  String get rpPreview5k =>
      'शुरुआत 1 मिनट दौड़ और 90 सेकंड सैर से, 8 बार। 9वें हफ़्ते में आप एक बार में 30 मिनट दौड़ते हैं, जो कई लोगों के लिए लगभग 5 किमी होता है।';

  @override
  String get rpStart => 'यह प्लान शुरू करें';

  @override
  String get rpStartAnyway => 'फिर भी शुरू करें';

  @override
  String get rpCalm =>
      'व्यायाम नया है, आप गर्भवती हैं, या दिल की कोई बीमारी है? शुरू करने से पहले डॉक्टर से पूछें।';

  @override
  String rpWeekOf(int week, int weeks) {
    return '$weeks में से हफ़्ता $week';
  }

  @override
  String rpNotStarted(String date) {
    return '$date से शुरू';
  }

  @override
  String get rpFinished => 'आपने प्लान पूरा किया';

  @override
  String get rpFinishedBody => 'कुछ दिन आराम से रहें, फिर अगला चुनें।';

  @override
  String rpToday(String run) {
    return 'आज: $run';
  }

  @override
  String rpNext(String day, String run) {
    return 'अगली: $day, $run';
  }

  @override
  String get rpNoneToday => 'आज कोई दौड़ नहीं';

  @override
  String get rpRanToday => 'You ran today';

  @override
  String get rpThisWeek => 'इस हफ़्ते';

  @override
  String rpDoneOf(int done, int runs) {
    return '$runs में से $done दौड़';
  }

  @override
  String rpMinutesOf(int done, int planned) {
    return '$planned में से $done मिनट';
  }

  @override
  String get rpAllWeeks => 'हफ़्ते दर हफ़्ते';

  @override
  String get rpPlanned => 'तय';

  @override
  String get rpOpen => 'Open';

  @override
  String get rpDone => 'हो गया';

  @override
  String rpStepDone(int week) {
    return 'हफ़्ता $week पूरा';
  }

  @override
  String get rpStepDoneBody =>
      'तीन दौड़। अच्छा लगा तो आगे बढ़ें। नहीं तो ऐसा एक और हफ़्ता भी अच्छा विकल्प है।';

  @override
  String rpStepNext(int week) {
    return 'हफ़्ता $week पर जाएँ';
  }

  @override
  String get rpStepRepeat => 'यह हफ़्ता दोहराएँ';

  @override
  String get rpStepLast => 'आप बिना रुके 30 मिनट दौड़ सकते हैं';

  @override
  String get rpStepLastBody =>
      'यह सच में बड़ी उपलब्धि है। हफ़्ते में तीन बार दौड़ते रहें और 5 किमी तक पहुँचने के लिए कुछ मिनट जोड़ें, या 10 किमी वाला प्लान शुरू करें।';

  @override
  String rpSwitchTitle(int week) {
    return 'हफ़्ता $week पर जाएँ?';
  }

  @override
  String get rpSwitchBody => 'जिस हफ़्ते में हैं, उसकी दौड़ दोबारा गिनी जाने लगेंगी।';

  @override
  String get rpSwitch => 'जाएँ';

  @override
  String get rpChangeDays => 'दिन बदलें';

  @override
  String get rpChange => 'दूसरा प्लान चुनें';

  @override
  String get rpEnd => 'यह प्लान ख़त्म करें';

  @override
  String get rpEndBody => 'आपकी दौड़ बनी रहेंगी। सिर्फ़ तय वाली हटेंगी।';

  @override
  String get rpSick => 'कैलेंडर में बीमारी का दिन चिह्नित करें, प्लान उसके लिए जगह बना लेगा।';

  @override
  String get rpKindEasy => 'आसान दौड़';

  @override
  String get rpKindLong => 'लंबी दौड़';

  @override
  String get rpKindFast => 'तेज़ दौड़';

  @override
  String get rpKindSteady => 'स्थिर दौड़';

  @override
  String get rpKindRecovery => 'धीमी रिकवरी दौड़';

  @override
  String get rpKindRace => 'रेस का दिन';

  @override
  String get rpKindWalkRun => 'दौड़ और सैर';

  @override
  String get rpKindRun => 'दौड़';

  @override
  String get rpEasyHint => 'इतनी धीमी कि पूरे रास्ते बातें कर सकें।';

  @override
  String rpFastSteps(int reps, String push, String easy) {
    return '$reps x $push तेज़, बीच में $easy आराम से';
  }

  @override
  String rpSteadySteps(int reps, String push) {
    return '$reps x $push फुर्ती से, पर काबू में';
  }

  @override
  String rpWalkSteps(int reps, String push, String easy) {
    return '$reps x $push दौड़, बीच में $easy सैर';
  }

  @override
  String rpRunSteps(String time) {
    return '$time दौड़, पहले और बाद में सैर';
  }

  @override
  String rpRunMinutes(String run, int minutes) {
    return '$run, $minutes मिनट';
  }

  @override
  String get rpTodayPlan => 'आज की तय दौड़';

  @override
  String rpRunRep(int rep, int reps) {
    return 'दौड़ $rep / $reps';
  }

  @override
  String get rpRun => 'दौड़ें';

  @override
  String get rpWalk => 'चलें';

  @override
  String get rpRunDone => 'आज की दौड़ पूरी';

  @override
  String get rpRunDoneSpoken => 'आज की दौड़ पूरी हुई। शाबाश।';

  @override
  String rpSpokenStep(String step, String size) {
    return '$step। $size।';
  }

  @override
  String rpCap(String longest, String cap) {
    return 'हाल की आपकी सबसे लंबी दौड़ $longest है। आज $cap से कम रहें।';
  }

  @override
  String rpCapPassed(String cap) {
    return 'आप $cap पार कर चुके हैं। आज यहीं रुकना अच्छा है।';
  }

  @override
  String get rpJumped => 'आपकी पिछली दौड़ आम से लंबी थी। आज आराम से।';

  @override
  String get grTitle => 'लक्ष्य रेस';

  @override
  String get grAdd => 'लक्ष्य रेस जोड़ें';

  @override
  String get grAddHint => 'इंतज़ार करने लायक एक तारीख़';

  @override
  String get grName => 'नाम, जैसे City 10K';

  @override
  String get grDistance => 'दूरी';

  @override
  String get grOther => 'अन्य';

  @override
  String get grDate => 'तारीख़';

  @override
  String get grGoal => 'लक्ष्य समय';

  @override
  String get grGoalNone => 'वैकल्पिक';

  @override
  String get grGoalHint => 'घंटे और मिनट, जैसे 1:55। एक घंटे से कम के लिए, 0:52।';

  @override
  String grGoalLine(String time) {
    return 'लक्ष्य $time';
  }

  @override
  String grIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days दिन में', one: 'कल');
    return '$_temp0';
  }

  @override
  String get grToday => 'आपने मेहनत कर ली है। अब इसका मज़ा लें।';

  @override
  String grTodayTitle(String race) {
    return 'आज $race है';
  }

  @override
  String get grHide => 'यह कार्ड छुपाएँ';

  @override
  String get grDelete => 'यह रेस हटाएँ';

  @override
  String grResult(String time, String distance) {
    return '$distance के लिए $time';
  }

  @override
  String get grPast => 'पिछली रेस';

  @override
  String get grNoResult => 'उस दिन कोई दौड़ सेव नहीं';

  @override
  String grWas(String race) {
    return 'लक्ष्य रेस: $race';
  }

  @override
  String get rfHard => 'कितना कठिन था?';

  @override
  String get rfHardHint => 'इससे आपका ट्रेनिंग लोड ज़्यादा सटीक होता है।';

  @override
  String get rfLaps => 'इंटरवल के नतीजे';

  @override
  String get rfLapsAverage => 'औसत';

  @override
  String get rfLapsAverageWalk => 'औसत दौड़';

  @override
  String get beTitle => 'सबसे तेज़ समय';

  @override
  String get beHint => 'किसी भी दौड़ का सबसे तेज़ हिस्सा, रुकने का समय भी गिनकर।';

  @override
  String beAbout(String time) {
    return 'लगभग $time';
  }

  @override
  String get beAboutNote => '\"लगभग\" वाले समय कम पॉइंट वाली पुरानी या इंपोर्ट की गई दौड़ से हैं।';

  @override
  String get beCheck => 'जाँच लें';

  @override
  String beCheckBody(String time, String distance) {
    return '$distance के लिए $time पहले से काफ़ी तेज़ है। GPS उछल सकता है। क्या यह सही है?';
  }

  @override
  String get beKeep => 'सही लगता है';

  @override
  String get beLeave => 'इसे बाहर रखें';

  @override
  String beLeftOut(String distance) {
    return '$distance आपके सबसे तेज़ समय से बाहर रखा गया है।';
  }

  @override
  String get beBack => 'दोबारा गिनें';

  @override
  String get tpTitle => 'आपके ट्रेनिंग पेस';

  @override
  String tpFrom(String distance, String time, String date) {
    return '$date को $time में $distance से। ये अनुमान हैं।';
  }

  @override
  String get tpEasy => 'आसान';

  @override
  String get tpEasyHint => 'आपकी ज़्यादातर दौड़';

  @override
  String get tpThreshold => 'आराम से कठिन';

  @override
  String get tpThresholdHint => '8 से 10 मिनट के ब्लॉक';

  @override
  String get tpInterval => 'तेज़ रिपीट';

  @override
  String get tpIntervalHint => 'एक बार में 3 से 5 मिनट';

  @override
  String get tpRaces => 'रेस के संभावित समय';

  @override
  String get tpRacesHint => 'अनुमान, अगर आप उस दूरी की ट्रेनिंग करें।';

  @override
  String tpRange(String low, String high) {
    return '$low से $high';
  }

  @override
  String get shTitle => 'जूते';

  @override
  String get shHint => 'देखें हर जोड़ी कितनी दूर चली';

  @override
  String get shAdd => 'जोड़ी जोड़ें';

  @override
  String get shName => 'नाम, जैसे नीले ट्रेनर';

  @override
  String get shFor => 'किसके लिए';

  @override
  String get shMain => 'यह जोड़ी अपने-आप चुनें';

  @override
  String get shRemind => 'इतनी दूरी पर बताएँ';

  @override
  String get shRetire => 'यह जोड़ी रिटायर करें';

  @override
  String get shRetireHint => 'इसकी दौड़ और दूरी बनी रहती हैं';

  @override
  String get shUnretire => 'यह जोड़ी फिर इस्तेमाल करें';

  @override
  String get shRetired => 'रिटायर';

  @override
  String get shDelete => 'यह जोड़ी हटाएँ';

  @override
  String shWorn(String name, String distance) {
    return '$name ने $distance पूरे किए। आपने बताने को कहा था।';
  }

  @override
  String get shNone => 'कोई जूते नहीं';

  @override
  String get shWhich => 'कौन से जूते?';

  @override
  String shWorks(String name, String distance) {
    return '$name, $distance';
  }

  @override
  String get runPhoto => 'फ़ोटो';

  @override
  String get runPhotoTake => 'फ़ोटो लें';

  @override
  String runPhotoCount(int n) {
    return 'फ़ोटो लें। अब तक $n ली गईं';
  }

  @override
  String get runPhotoFailed => 'फ़ोटो सेव नहीं हुई। आपकी दौड़ अब भी रिकॉर्ड हो रही है।';

  @override
  String runDiscardPhotos(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'इस दौड़ में आपने $n फ़ोटो लीं। उनका क्या करें?',
      one: 'इस दौड़ में आपने $n फ़ोटो ली। उसका क्या करें?',
    );
    return '$_temp0';
  }

  @override
  String get runKeepPhotos => 'दौड़ हटाएँ, फ़ोटो रखें';

  @override
  String get runDeletePhotos => 'दौड़ और फ़ोटो दोनों हटाएँ';

  @override
  String get photosAll => 'सभी';

  @override
  String get photosRuns => 'दौड़';

  @override
  String stickerSessionPhoto(int n) {
    return 'फ़ोटो $n को बैकग्राउंड बनाएँ';
  }

  @override
  String runKmSpoken(int km, String time) {
    String _temp0 = intl.Intl.pluralLogic(km, locale: localeName, other: '$km किलोमीटर');
    return '$_temp0। पिछला $time में।';
  }

  @override
  String get wellTitle => 'नींद और मूड';

  @override
  String get wellMoodAsk => 'आज कैसा महसूस हो रहा है?';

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
  String get wellMood1 => 'बहुत बुरा';

  @override
  String get wellMood2 => 'उदास';

  @override
  String get wellMood3 => 'ठीक-ठाक';

  @override
  String get wellMood4 => 'अच्छा';

  @override
  String get wellMood5 => 'बहुत बढ़िया';

  @override
  String get wellSleep => 'नींद';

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
  String get wellMood => 'मूड';

  @override
  String get goalsFromToday => 'आज से। पिछले दिनों का लक्ष्य वही रहेगा।';

  @override
  String get insTitle => 'हमने क्या गौर किया';

  @override
  String insAll(int n) {
    return 'सभी $n देखें';
  }

  @override
  String get insDismiss => '2 हफ़्ते के लिए छुपाएँ';

  @override
  String get insHidden => '2 हफ़्ते के लिए छुपा दिया';

  @override
  String get insEmpty => 'अभी बताने लायक कुछ नहीं।';

  @override
  String insBestTitle(String name) {
    return 'नया बेस्ट: $name';
  }

  @override
  String insBestBody(String now, String before) {
    return 'अनुमानित मैक्स $now, पहले $before था।';
  }

  @override
  String get insBestNext => 'बढ़िया काम। अगले हफ़्ते यही प्लान रखें।';

  @override
  String get insTrainTitle => 'ट्रेनिंग वाले दिन आप कम खाते हैं';

  @override
  String insTrainBody(String on, String off) {
    return 'ट्रेनिंग वाले दिन $on, बाक़ी दिन $off।';
  }

  @override
  String get insTrainNext => 'ट्रेनिंग से पहले या बाद में एक स्नैक जोड़कर देखें।';

  @override
  String get insProteinTitle => 'प्रोटीन आपके लक्ष्य से कम है';

  @override
  String insProteinBody(int got, int goal, int gap) {
    return 'रोज़ लगभग $got g, लक्ष्य $goal g। कमी $gap g।';
  }

  @override
  String get insFoodAnything => 'दो अंडे या एक कटोरी दही जोड़कर देखें।';

  @override
  String get insFoodVegetarian => 'एक कटोरी दही या 100 g पनीर जोड़कर देखें।';

  @override
  String get insFoodEggs => 'दो उबले अंडे जोड़कर देखें।';

  @override
  String get insFoodVegan => 'एक कटोरी दाल या 100 g टोफ़ू जोड़कर देखें।';

  @override
  String get insFoodJain => 'एक कटोरी दही या मूंग दाल जोड़कर देखें।';

  @override
  String insStallTitle(String name) {
    return '$name एक जगह टिका है';
  }

  @override
  String insStallBody(int n, String best) {
    return '$n सेशन से कोई नया बेस्ट नहीं। बेस्ट $best।';
  }

  @override
  String get insStallNext => 'वज़न 10% घटाएँ और फिर से धीरे-धीरे बढ़ाएँ।';

  @override
  String get insVolumeTitle => 'हाल में कम सेट';

  @override
  String insVolumeBody(String list) {
    return 'हर हफ़्ते के सेट: $list।';
  }

  @override
  String get insVolumeNext => 'इस हफ़्ते एक छोटा वर्कआउट चुनें।';

  @override
  String get insWeekendTitle => 'वीकेंड अलग दिखते हैं';

  @override
  String insWeekendBody(String end, String week) {
    return 'वीकेंड पर $end, बाक़ी दिनों में $week।';
  }

  @override
  String get insWeekendNext => 'चाहें तो वीकेंड का एक भोजन पहले से प्लान करें।';

  @override
  String get insLogTitle => 'कुछ दिन छूट गए हैं';

  @override
  String insLogBody(int n) {
    return 'पिछले 14 में से $n दिन आपने खाना दर्ज किया।';
  }

  @override
  String get insLogNext => 'आज एक झटपट एंट्री काफ़ी है।';

  @override
  String remMinutes(int m) {
    return '$m मि';
  }

  @override
  String get waterRemRow => 'पानी पीने की याद दिलाएँ';

  @override
  String get waterRemWhy => 'आख़िरी गिलास के लगभग 2 घंटे बाद, सुबह 8 से रात 10 बजे तक।';

  @override
  String get waterRemQuiet => 'व्रत के दौरान ख़ामोश।';

  @override
  String get waterRemTitle => 'थोड़ा पानी पीने का समय';

  @override
  String waterRemAmount(String a, String b) {
    return '$b मिली में से $a।';
  }

  @override
  String waterRemAmountOz(String a, String b) {
    return '$b fl oz में से $a।';
  }

  @override
  String waterRemBody(String amount, String ago) {
    return '$amount आख़िरी गिलास $ago पहले';
  }

  @override
  String get waterRemLater => '1 घंटे बाद';

  @override
  String get waterRemChannel => 'पानी का रिमाइंडर';

  @override
  String get waterRemChannelWhy => 'पानी पीने की हल्की सी याद';

  @override
  String get waterUndoLast => 'आख़िरी गिलास वापस लें';

  @override
  String get bedRemRow => 'सोने का रिमाइंडर';

  @override
  String bedRemWhy(String time) {
    return 'आपके आम जागने के समय और नींद के लक्ष्य से सुझाया: $time।';
  }

  @override
  String get bedRemAt => 'मुझे इस समय याद दिलाएँ';

  @override
  String get bedRemSuggested => 'सुझाया समय लें';

  @override
  String get bedRemTitle => 'आराम करने का समय';

  @override
  String bedRemBody(String time) {
    return 'लगभग $time जागने के लिए अभी सोएँ';
  }

  @override
  String get bedRemLater => '15 मिनट बाद';

  @override
  String get bedRemChannel => 'सोने का रिमाइंडर';

  @override
  String get bedRemChannelWhy => 'सोने का समय होने पर हल्की सी याद';

  @override
  String get glanceAverage => 'औसत';

  @override
  String get glanceMissed => 'इस हफ़्ते छूटी नींद';

  @override
  String get glanceBedtime => 'आम तौर पर सोने का समय';

  @override
  String get glanceRegular => 'कितनी नियमित';

  @override
  String get glanceVery => 'बहुत नियमित';

  @override
  String get glanceFairly => 'काफ़ी नियमित';

  @override
  String get glanceVaries => 'बदलता रहता है';

  @override
  String get glanceHow => 'यह कैसे निकाला जाता है';

  @override
  String get glanceHowBody =>
      'औसत और छूटी नींद में पिछले वे 7 दिन लिए जाते हैं जिनमें नींद दर्ज है। लक्ष्य से जितनी कम रही, उसका जोड़ छूटी नींद है। सोने का आम समय आपके बिस्तर पर जाने का औसत है, इसलिए आधी रात के आसपास की रातें सही गिनी जाती हैं। नियमितता उस रात को देखती है जो इससे सबसे दूर रही: 30 मिनट के अंदर बहुत नियमित, 75 के अंदर काफ़ी नियमित। सोने का समय और नियमितता के लिए 3 रातें चाहिए।';

  @override
  String get sleepTagWoke => 'बार-बार नींद टूटी';

  @override
  String get sleepTagNightmares => 'बुरे सपने';

  @override
  String get sleepTagSnoring => 'खर्राटे';

  @override
  String get sleepTagScreen => 'देर तक स्क्रीन';

  @override
  String get sleepTagMeal => 'देर से खाना';

  @override
  String get sleepTagAlcohol => 'शराब';

  @override
  String get sleepTagAdd => 'अपना जोड़ें';

  @override
  String get shopTitle => 'ख़रीदारी की सूची';

  @override
  String get shopFromPlan => 'आपके प्लान से';

  @override
  String get shopMine => 'मेरी सूची';

  @override
  String get shopPlanEmpty => 'हफ़्ते के किसी दिन के लिए भोजन प्लान सेट करें और उसका सामान यहाँ दिखेगा।';

  @override
  String get shopMineEmpty => 'एक चीज़ जोड़ें, या कई लाइनें पेस्ट करें।';

  @override
  String get shopAddHint => 'चीज़ जोड़ें';

  @override
  String get shopAdd => 'जोड़ें';

  @override
  String get shopClear => 'टिक वाले हटाएँ';

  @override
  String get shopCleared => 'टिक वाली चीज़ें हट गईं';

  @override
  String get shopShare => 'सूची शेयर करें';

  @override
  String get shopOther => 'अन्य';

  @override
  String shopTimes(String n) {
    return 'x$n';
  }

  @override
  String wrongUnit(String value) {
    return 'क्या आपका मतलब $value था?';
  }

  @override
  String wrongUnitYes(String value) {
    return 'हाँ, $value';
  }

  @override
  String wrongUnitNo(String value) {
    return 'नहीं, $value';
  }

  @override
  String wrongJump(String now, String last) {
    return '$now आपकी पिछली एंट्री $last से काफ़ी अलग है।';
  }

  @override
  String get wrongJumpTitle => 'यह वज़न जाँचें';

  @override
  String get wrongFix => 'ठीक करें';

  @override
  String get wrongKeep => 'यह सही है';

  @override
  String get memoTitle => 'फ़ोटो, नोट और समय';

  @override
  String get memoCamera => 'कैमरा';

  @override
  String get memoGallery => 'गैलरी';

  @override
  String get memoNoteHint => 'इस भोजन के बारे में नोट';

  @override
  String get memoTime => 'समय';

  @override
  String get memoNoTime => 'तय नहीं';

  @override
  String get memoRemovePhoto => 'फ़ोटो हटाएँ';

  @override
  String get memoDelete => 'सब हटाएँ';

  @override
  String get memoLogged => 'दर्ज हुआ';

  @override
  String get memoRemoved => 'हटा दिया';

  @override
  String get memoPhotoLabel => 'भोजन की फ़ोटो';

  @override
  String get wellLogSleep => 'कल रात की नींद दर्ज करें';

  @override
  String get wellEditSleep => 'नींद बदलें';

  @override
  String get wellBed => 'सोए';

  @override
  String get wellWake => 'जागे';

  @override
  String get wellQuality => 'नींद कैसी रही?';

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
  String get wellNote => 'नोट';

  @override
  String get wellNoteHint => 'याद रखने लायक कुछ भी';

  @override
  String get wellSave => 'सेव करें';

  @override
  String get wellDelete => 'हटाएँ';

  @override
  String get wellGoal => 'नींद का लक्ष्य';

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
  String get wellNoSleep => 'अभी कोई नींद दर्ज नहीं';

  @override
  String get wellAverage => '7 दिन का औसत';

  @override
  String get wellLast14 => 'पिछले 14 दिन';

  @override
  String get wellRecent => 'हाल के';

  @override
  String wellHours(int h, int m) {
    return '$h घं $m मि';
  }

  @override
  String get wellSleepBad => 'जागने का समय सोने के समय के बाद होना चाहिए';

  @override
  String get moodTagEnergised => 'जोश में';

  @override
  String get moodTagCalm => 'शांत';

  @override
  String get moodTagFocused => 'एकाग्र';

  @override
  String get moodTagStressed => 'तनाव में';

  @override
  String get moodTagTired => 'थकान';

  @override
  String get moodTagSore => 'शरीर में दर्द';

  @override
  String get moodTagAnxious => 'बेचैन';

  @override
  String get moodTagUnwell => 'तबीयत ठीक नहीं';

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
  String get coachTitle => 'कोच';

  @override
  String get coachRest => 'रिकवरी का दिन रखें';

  @override
  String get coachRestBody => 'एक और कड़े सेशन से ज़्यादा सैर, थोड़ा स्ट्रेच और जल्दी सोना काम आएगा।';

  @override
  String get coachLight => 'ट्रेनिंग करें, पर हल्की';

  @override
  String get coachLightBody => 'एक-दो सेट कम करें और फ़ेलियर से काफ़ी पहले रुकें।';

  @override
  String get coachReady => 'आप तैयार हैं';

  @override
  String coachReadyBody(String focus) {
    return 'आज के लिए सबसे अच्छा: $focus।';
  }

  @override
  String get coachShortSleep => 'कम नींद';

  @override
  String get coachGoodSleep => 'अच्छी नींद';

  @override
  String get coachLowMood => 'मूड कम अच्छा';

  @override
  String get coachTiredMuscles => 'मांसपेशियाँ अभी रिकवर हो रही हैं';

  @override
  String get coachFreshMuscles => 'मांसपेशियाँ रिकवर हो चुकीं';

  @override
  String coachLongStreak(int days) {
    return 'लगातार $days दिन ट्रेनिंग';
  }

  @override
  String get coachBigLegs => 'हाल में पैरों पर कड़ी मेहनत हुई';

  @override
  String get coachRunBuild => 'इस हफ़्ते एक दौड़ की गुंजाइश है';

  @override
  String get coachRunLimit => 'आम से ज़्यादा दौड़ रहे हैं';

  @override
  String get driveTitle => 'Google Drive बैकअप';

  @override
  String get driveHint =>
      'आपके अपने Google Drive में एक कॉपी रखता है, एक निजी फ़ोल्डर में जिसे सिर्फ़ यह ऐप खोल सकता है।';

  @override
  String get driveConnect => 'Google Drive जोड़ें';

  @override
  String get driveConnected => 'Google Drive जुड़ गया';

  @override
  String get driveDaily => 'हर दिन बैकअप लें';

  @override
  String get driveDailyHint =>
      'ऐप से बाहर जाने पर, अगर कुछ बदला हो, तो चलता है। इस फ़ोन की पिछली 7 कॉपी रखी जाती हैं।';

  @override
  String get driveNow => 'अभी बैकअप लें';

  @override
  String get driveNever => 'अभी कोई बैकअप नहीं';

  @override
  String driveLast(String when) {
    return 'पिछला बैकअप $when';
  }

  @override
  String get driveSaved => 'Google Drive पर बैकअप हो गया';

  @override
  String get driveNothing => 'अभी बैकअप लेने को कुछ नहीं';

  @override
  String get driveCopies => 'सेव की गई कॉपी';

  @override
  String get driveThisPhone => 'यह फ़ोन';

  @override
  String get driveOtherPhone => 'कोई दूसरा इंस्टॉल';

  @override
  String get driveRestore => 'वापस लाएँ';

  @override
  String get driveRestoreTitle => 'यह बैकअप वापस लाएँ?';

  @override
  String driveRestoreBody(String when) {
    return 'ऐप की हर चीज़ $when वाली कॉपी से बदल जाएगी।';
  }

  @override
  String get driveRestored => 'बैकअप वापस आ गया';

  @override
  String get driveDisconnect => 'डिस्कनेक्ट करें';

  @override
  String get driveDisconnectHint => 'बैकअप लेना बंद करता है। सेव की गई कॉपी आपके Drive में रहती हैं।';

  @override
  String get driveSignedOut => 'Google Drive जुड़ा नहीं है। दोबारा जोड़ें।';

  @override
  String get driveOffline => 'Google Drive तक पहुँच नहीं पाए। अपना इंटरनेट कनेक्शन देखें।';

  @override
  String get driveFull => 'आपका Google Drive भर गया है। थोड़ी जगह खाली करके दोबारा कोशिश करें।';

  @override
  String get driveBlocked =>
      'Google ने एक्सेस नहीं दिया। हो सकता है ऐप के इस वर्ज़न के लिए Drive बैकअप सेट न हो।';

  @override
  String get driveFailed => 'बैकअप पूरा नहीं हुआ। दोबारा कोशिश करें।';

  @override
  String get onbRestoreDrive => 'Google Drive से वापस लाएँ';

  @override
  String get basedOn => 'आधार';

  @override
  String get basedOnLine => 'InlitX का GymMane';

  @override
  String get licenceTitle => 'लाइसेंस';

  @override
  String get licenceLine => 'GNU GPL 3.0, कोई वारंटी नहीं';

  @override
  String get supportNote =>
      'StrideLift मुफ़्त है, न कोई विज्ञापन, न कुछ लॉक। GitHub पर बग रिपोर्ट और आइडिया का स्वागत है।';

  @override
  String get appIconBib => 'बिब पीला';

  @override
  String get coachHardWeek => 'अब तक का हफ़्ता कड़ा रहा';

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
  String get intTitle => 'गाइडेड इंटरवल';

  @override
  String get intHint => 'स्क्रीन बंद होने पर भी एक आवाज़ बताती है कि कब ज़ोर लगाएँ और कब धीमे हों।';

  @override
  String get intFree => 'आज़ाद दौड़, बिना इंटरवल';

  @override
  String get intWalkRun => 'दौड़ और सैर';

  @override
  String get intSpeed => 'छोटे रिपीट';

  @override
  String get intLong => 'लंबे रिपीट';

  @override
  String get intTempo => 'टेम्पो ब्लॉक';

  @override
  String intSummary(int reps, String work, String rest) {
    return '$reps x $work, $rest आराम से';
  }

  @override
  String get intReps => 'रिपीट';

  @override
  String get intWork => 'तेज़';

  @override
  String get intEasy => 'आराम से';

  @override
  String get intWarm => 'वार्म-अप';

  @override
  String get intCool => 'कूल-डाउन';

  @override
  String intRep(int rep, int reps) {
    return 'ज़ोर लगाएँ, $rep / $reps';
  }

  @override
  String intNext(String step) {
    return 'अगला: $step';
  }

  @override
  String get intSkip => 'यह स्टेप छोड़ें';

  @override
  String get intDone => 'इंटरवल पूरे';

  @override
  String get intDoneSpoken => 'इंटरवल पूरे हुए। बहुत बढ़िया।';

  @override
  String intWorkSpoken(int rep, int reps, String size) {
    return 'तेज़, $reps में से $rep। $size।';
  }

  @override
  String intSecSpoken(int n) {
    return '$n सेकंड';
  }

  @override
  String intMinSpoken(int n) {
    return '$n मिनट';
  }

  @override
  String intMetersSpoken(int n) {
    return '$n मीटर';
  }

  @override
  String intKmSpoken(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n किलोमीटर');
    return '$_temp0';
  }

  @override
  String get formTitle => 'ट्रेनिंग लोड';

  @override
  String get formLearning => 'आपको जान रहे हैं';

  @override
  String get formLearningBody =>
      'लगभग तीन हफ़्ते की ट्रेनिंग दर्ज करें, फिर यहाँ दिखेगा कि आप आगे बढ़ रहे हैं या ज़्यादा कर रहे हैं।';

  @override
  String get formEasy => 'तरो-ताज़ा';

  @override
  String get formEasyBody => 'हाल में आपने आम से कम किया है। कड़े सेशन या रेस के लिए अच्छा समय।';

  @override
  String get formSteady => 'स्थिर रूप से आगे';

  @override
  String get formSteadyBody => 'आपकी हाल की ट्रेनिंग शरीर की आदत के मुताबिक़ है। जारी रखें।';

  @override
  String get formHard => 'कड़ी मेहनत';

  @override
  String get formHardBody =>
      'आप आम से साफ़ तौर पर ज़्यादा कर रहे हैं। थोड़े समय के लिए ठीक, फिर आसान दिन रखें।';

  @override
  String get formTooHard => 'बहुत जल्दी, बहुत ज़्यादा';

  @override
  String get formTooHardBody => 'यह हफ़्ता आपकी आदत से बहुत ऊपर है। अगले कड़े दिन से पहले आसान दिन रखें।';

  @override
  String get formFitness => 'फ़िटनेस';

  @override
  String get formFatigue => 'थकान';

  @override
  String get formWeeks => 'हफ़्ते के हिसाब से दौड़';

  @override
  String formThisWeek(String km) {
    return 'इस हफ़्ते $km';
  }

  @override
  String get formHow =>
      'हर वर्कआउट को उसकी लंबाई और मेहनत से एक लोड मिलता है। एक घंटे की वेट ट्रेनिंग लगभग 50 गिनी जाती है, एक घंटे की स्थिर दौड़ लगभग 100। फ़िटनेस लगभग छह हफ़्तों का औसत है, थकान लगभग एक हफ़्ते का। ये अनुमान हैं, डॉक्टरी सलाह नहीं।';

  @override
  String get formBests => 'रूट और सबसे तेज़ समय';

  @override
  String get catIndian => 'भारतीय';

  @override
  String portionBowl(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कटोरी',
      one: '$count कटोरी',
    );
    return '$_temp0';
  }

  @override
  String get setPush => 'छाती और बाँहें';

  @override
  String get setPull => 'पीठ और बाँहें';

  @override
  String get setLegs => 'पैर';

  @override
  String get setUpper => 'ऊपरी शरीर';

  @override
  String get setLower => 'निचला शरीर';

  @override
  String get setFull => 'पूरा शरीर';

  @override
  String get setArms => 'बाँहें';

  @override
  String get setCore => 'कोर';

  @override
  String get splitTitle => 'मेरा हफ़्ता';

  @override
  String get splitHint => 'बदलने के लिए किसी दिन पर टैप करें। उस दिन कुछ और भी ट्रेन कर सकते हैं।';

  @override
  String get splitAuto => 'मेरे लिए सुझाएँ';

  @override
  String get splitAutoHint => 'आपने क्या ट्रेन किया और क्या रिकवर हुआ, उससे हर दिन चुना जाता है';

  @override
  String get splitTwo => 'रोज़ दो मांसपेशियाँ';

  @override
  String get splitPpl6 => 'पुश, पुल, पैर दो बार';

  @override
  String get splitPpl3 => 'पुश, पुल, पैर एक बार';

  @override
  String get splitUl => 'ऊपरी और निचला';

  @override
  String get splitOne => 'रोज़ शरीर का एक हिस्सा';

  @override
  String get splitFull => 'पूरा शरीर';

  @override
  String get splitMix => 'वेट, दौड़ और बैडमिंटन';

  @override
  String get splitCustom => 'मेरा अपना मिक्स';

  @override
  String splitMore(String names, int count) {
    return '$names +$count';
  }

  @override
  String get splitDays => 'आपका हफ़्ता';

  @override
  String get splitDaysHint => 'किसी दिन पर टैप करके उसकी मांसपेशियाँ, कार्डियो या खेल बदलें।';

  @override
  String get splitAutoDay => 'उसी दिन सुझाया जाएगा';

  @override
  String get splitRoutineNote => 'अगर किसी दिन रूटीन है, तो पहले रूटीन दिखता है।';

  @override
  String get splitRestHint => 'कुछ तय नहीं। रिकवरी भी गिनी जाती है।';

  @override
  String get splitSportHint => 'आज वेट ट्रेनिंग तय नहीं।';

  @override
  String splitStartSport(String sport) {
    return '$sport शुरू करें';
  }

  @override
  String get splitReplaceTitle => 'अपना मिक्स बदलें?';

  @override
  String get splitReplaceBody => 'आपका बनाया हफ़्ता इससे बदल जाएगा।';

  @override
  String get splitReplace => 'बदलें';

  @override
  String get pickTitle => 'आज आप क्या ट्रेन कर रहे हैं?';

  @override
  String get pickHint => 'जितने चाहें चुनें और खुलकर मिलाएँ।';

  @override
  String get pickQuick => 'झटपट चुनें';

  @override
  String get pickMuscles => 'मांसपेशियाँ';

  @override
  String get pickSports => 'कार्डियो और खेल';

  @override
  String get pickMoreSports => 'और खेल';

  @override
  String get pickGymCardio => 'Cardio in the gym';

  @override
  String get pickGymCardioHint => 'Treadmill, bike or rower, by distance and time';

  @override
  String get pickOwnExercises => 'एक्सरसाइज़ खुद चुनें';

  @override
  String get pickOwnExercisesHint => 'पूरी सूची से आज का वर्कआउट बनाएँ';

  @override
  String get pickBack => 'मेरे प्लान पर लौटें';

  @override
  String get pickUse => 'आज के लिए लें';

  @override
  String get pickRest => 'आज आराम का दिन रखें';

  @override
  String get pickSaveDay => 'दिन सेव करें';

  @override
  String get pickChange => 'बदलें';

  @override
  String get pickedToday => 'आपकी पसंद';

  @override
  String get coachReadyRest =>
      'आप रिकवर हो चुके हैं। आराम के दिन का मज़ा लें, या ट्रेनिंग का मन हो तो \"बदलें\" पर टैप करें।';

  @override
  String get targetGroup => 'किस पर असर';

  @override
  String get targetMain => 'मुख्य मांसपेशी';

  @override
  String get targetHelpers => 'साथ में काम करती हैं';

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
  String get updateTitle => 'ऐप अपडेट';

  @override
  String get updateCheck => 'अपडेट जाँचें';

  @override
  String get updateAuto => 'दिन में एक बार जाँचें';

  @override
  String get updateAutoHint => 'GitHub से नया वर्ज़न पूछता है। आपके बारे में कुछ नहीं भेजा जाता।';

  @override
  String get updateNotNow => 'बाद में';

  @override
  String get updateHide => 'यह कार्ड छुपाएँ';

  @override
  String get updateAutoOpen => 'नए वर्ज़न जाँचें';

  @override
  String updateFound(String version) {
    return 'वर्ज़न $version तैयार है';
  }

  @override
  String updateYouHave(String version) {
    return 'आपके पास $version है';
  }

  @override
  String get updateNew => 'क्या नया है';

  @override
  String get updateChecking => 'अपडेट जाँच रहे हैं';

  @override
  String get updateCurrent => 'आपके पास सबसे नया वर्ज़न है';

  @override
  String get updateNow => 'अपडेट करें';

  @override
  String get updateLater => 'यह वर्ज़न छोड़ें';

  @override
  String get updateInstall => 'इंस्टॉल करें';

  @override
  String get updateStop => 'रोकें';

  @override
  String get updateRetry => 'दोबारा कोशिश करें';

  @override
  String updateDownloading(int percent) {
    return 'डाउनलोड हो रहा है, $percent%';
  }

  @override
  String get updateReady => 'डाउनलोड हो गया। इंस्टॉल करने के लिए टैप करें।';

  @override
  String get updateTap => 'क्या नया है देखने और अपडेट करने के लिए टैप करें।';

  @override
  String get updateSafe => 'आपके वर्कआउट और सेटिंग्स वैसे ही रहेंगे।';

  @override
  String get updateOffline => 'GitHub तक पहुँच नहीं पाए। इंटरनेट देखकर दोबारा कोशिश करें।';

  @override
  String get updateDamaged => 'डाउनलोड पूरा नहीं हुआ, इसलिए हटा दिया। दोबारा कोशिश करें।';

  @override
  String get updateNoFile => 'अपडेट सेव या खुल नहीं पाया। देखें कि फ़ोन में खाली जगह है।';

  @override
  String get updateBusy => 'पहले अपना वर्कआउट या दौड़ पूरी करें, फिर इंस्टॉल पर टैप करें।';

  @override
  String get updateAllow =>
      'अभी खुली सेटिंग्स में StrideLift को अपडेट इंस्टॉल करने की अनुमति दें, फिर लौट आएँ।';

  @override
  String get zoomFront => 'आगे';

  @override
  String get zoomBack => 'पीछे';

  @override
  String get zoomHint => 'ज़ूम के लिए पिंच करें, या दो बार टैप करें।';

  @override
  String get zoomBody => 'शरीर की ड्रॉइंग बड़ी दिखाएँ';

  @override
  String get zoomPicture => 'तस्वीर बड़ी दिखाएँ';

  @override
  String get favouriteAdd => 'पसंदीदा में जोड़ें';

  @override
  String get favouriteRemove => 'पसंदीदा से हटाएँ';

  @override
  String get heatTrained => 'ट्रेनिंग की';

  @override
  String get heatNothing => 'कुछ दर्ज नहीं';

  @override
  String get routesRecord => 'दौड़ रिकॉर्ड करें';

  @override
  String get routesStart =>
      'GPS से दौड़, सैर या साइकिलिंग रिकॉर्ड करें, या Strava, Garmin या Komoot से इंपोर्ट करें। वह रूट, स्प्लिट और सबसे तेज़ समय के साथ यहाँ दिखती है।';

  @override
  String get wellEmpty => 'कोई रात या मूड दर्ज करें, और आपके पिछले 14 दिन यहाँ दिखेंगे।';

  @override
  String runMileSpoken(int n, String time) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n मील');
    return '$_temp0। पिछला $time में।';
  }

  @override
  String get runApproximate =>
      'StrideLift के पास सिर्फ़ आपकी अंदाज़न लोकेशन है, जो दौड़ मापने के लिए काफ़ी नहीं। ऐप की सेटिंग्स में सटीक लोकेशन चालू करें।';

  @override
  String trainRemove(String muscle) {
    return '$muscle हटाएँ';
  }

  @override
  String get trainBody => 'बॉडी मैप। चुनने के लिए किसी मांसपेशी पर टैप करें।';

  @override
  String get waterAddLabel => 'पानी जोड़ें';

  @override
  String get shakeAddLabel => 'प्रोटीन शेक जोड़ें';

  @override
  String get changeCover => 'कवर फ़ोटो बदलें';

  @override
  String get addTitle => 'जोड़ें';

  @override
  String addFor(String day) {
    return '$day के लिए जोड़ें';
  }

  @override
  String get addOtherDay => 'कोई और दिन';

  @override
  String addStart(String name) {
    return '$name शुरू करें';
  }

  @override
  String get addOtherWorkout => 'कोई दूसरा वर्कआउट करें';

  @override
  String get addAlreadyDone => 'ट्रेनिंग हो चुकी, बस दर्ज करें';

  @override
  String get logRunSport => 'दौड़ या खेल';

  @override
  String get logMoodPast => 'आपको कैसा महसूस हुआ?';

  @override
  String get logMoodMore => 'नींद और मूड का इतिहास';

  @override
  String get navFood => 'खाना';

  @override
  String get socFriends => 'दोस्त';

  @override
  String get socJoinTitle => 'दोस्तों के साथ ट्रेनिंग';

  @override
  String get socJoinLead =>
      'हफ़्तों की तुलना करें, एक-दूसरे का हौसला बढ़ाएँ और चैट करें। यह ज़रूरी नहीं। आपके आँकड़े सिर्फ़ वे दोस्त देख सकते हैं जिन्हें आप स्वीकार करें, और उन ग्रुप के सदस्य जिनमें आप शामिल हों।';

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
  String get socSharedTitle => 'दोस्त देख सकते हैं';

  @override
  String get socSharedBody =>
      'आपका नाम और रंग, आपके आँकड़े आख़िरी बार कब बदले, और वे आँकड़े जो आप यहाँ चालू रखें। आपका कोड जिसके पास हो वह आपका नाम देख सकता है।';

  @override
  String get socNeverTitle => 'कभी शेयर नहीं होता';

  @override
  String get socNeverBody => 'वज़न, खाना, नींद, मूड, लोकेशन, रूट, फ़ोटो और आपका ईमेल।';

  @override
  String get socWhereBody =>
      'शेयर किए गए आँकड़े और संदेश Google Firebase के साथ ऑनलाइन रखे जाते हैं। Google साइन-इन आपका ईमेल सिर्फ़ आपका अकाउंट दोबारा ढूँढने के लिए इस्तेमाल करता है। StrideLift चलाने वाला व्यक्ति संदेश पढ़ सकता है, जैसे किसी शिकायत पर।';

  @override
  String get socNameLabel => 'दोस्तों के लिए आपका नाम';

  @override
  String get socNameHint => 'पहला नाम या निकनेम';

  @override
  String get socColorLabel => 'आपका रंग';

  @override
  String socColorNumber(int n) {
    return 'रंग $n';
  }

  @override
  String get socAge => 'मेरी उम्र 16 या उससे ज़्यादा है';

  @override
  String get socAccept => 'मुझे कम्युनिटी के नियम मंज़ूर हैं';

  @override
  String get socRules => 'कम्युनिटी के नियम';

  @override
  String get socRule1 => 'अच्छा व्यवहार करें। गाली, धमकी या नफ़रत नहीं।';

  @override
  String get socRule2 => 'कोई यौन सामग्री नहीं।';

  @override
  String get socRule3 => 'कोई स्पैम, विज्ञापन या बिक्री नहीं।';

  @override
  String get socRule4 => 'निजी बातें निजी रखें, अपनी भी और दूसरों की भी।';

  @override
  String get socRule5 => 'नियम तोड़ने वाली चीज़ की रिपोर्ट करें। अकाउंट हटाए जा सकते हैं।';

  @override
  String get socContinue => 'Google के साथ जारी रखें';

  @override
  String get socSignInAgain => 'अपने दोस्त देखने के लिए दोबारा साइन इन करें।';

  @override
  String get socSignIn => 'साइन इन करें';

  @override
  String get socGone => 'यह अकाउंट हटा दिया गया। इसका कुछ भी ऑनलाइन नहीं बचा।';

  @override
  String get socLeavingBody => 'आपका अकाउंट पूरी तरह नहीं हट पाया। ऑनलाइन होने पर दोबारा कोशिश करें।';

  @override
  String get socTryAgain => 'दोबारा कोशिश करें';

  @override
  String get socMetricWorkouts => 'वर्कआउट';

  @override
  String get socMetricMinutes => 'मिनट';

  @override
  String get socMetricKm => 'दौड़े किमी';

  @override
  String get socMetricStreak => 'स्ट्रीक';

  @override
  String get socMetricMedals => 'मेडल';

  @override
  String get socThisWeek => 'इस हफ़्ते';

  @override
  String get socWeekHint => 'सोमवार से रविवार';

  @override
  String get socYou => 'आप';

  @override
  String get socSomeone => 'कोई';

  @override
  String get socNotShared => 'शेयर नहीं किया';

  @override
  String get socEmptyTitle => 'साथ में बेहतर';

  @override
  String get socEmptyBody => 'किसी दोस्त को उसके कोड से जोड़ें, या अपना कोड भेजें।';

  @override
  String get socAdd => 'दोस्त जोड़ें';

  @override
  String get socYourCode => 'आपका कोड';

  @override
  String get socCodeHint => 'यह कोड सिर्फ़ जान-पहचान वालों को दें। फिर भी उन्हें आपकी हाँ चाहिए होगी।';

  @override
  String get socCopy => 'कोड कॉपी करें';

  @override
  String get socCopied => 'कोड कॉपी हुआ';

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
  String get socShare => 'शेयर करें';

  @override
  String socInvite(String code, String url) {
    return 'StrideLift पर मेरे साथ ट्रेनिंग करें। ऐप में दोस्त खोलें, \"दोस्त जोड़ें\" पर टैप करें और मेरा कोड $code लिखें। ऐप यहाँ से लें: $url';
  }

  @override
  String socGroupInvite(String group, String code, String url) {
    return 'StrideLift पर मेरे ग्रुप $group में आएँ। ऐप में दोस्त खोलें, \"कोड से जुड़ें\" पर टैप करें और $code लिखें। ऐप यहाँ से लें: $url';
  }

  @override
  String get socTheirCode => 'दोस्त का कोड';

  @override
  String get socSendRequest => 'रिक्वेस्ट भेजें';

  @override
  String get socAsked => 'रिक्वेस्ट भेज दी। उनके स्वीकार करने पर आप दोस्त बन जाएँगे।';

  @override
  String socNowFriends(String name) {
    return 'अब आप और $name दोस्त हैं।';
  }

  @override
  String get socWantsIn => 'आपसे दोस्ती करना चाहते हैं';

  @override
  String get socAcceptYes => 'स्वीकार करें';

  @override
  String get socDecline => 'मना करें';

  @override
  String get socWaiting => 'जवाब का इंतज़ार';

  @override
  String get socTakeBack => 'रिक्वेस्ट वापस लें';

  @override
  String get socMessage => 'संदेश';

  @override
  String socMessagesNew(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n नए संदेश', one: '$n नया संदेश');
    return '$_temp0';
  }

  @override
  String get socCheer => 'हौसला दें';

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
  String get socCheerSent => 'हौसला भेज दिया';

  @override
  String get socCheer1 => 'इस हफ़्ते बढ़िया काम';

  @override
  String get socCheer2 => 'आप कमाल कर रहे हैं, जारी रखें';

  @override
  String get socCheer3 => 'हर कोशिश मायने रखती है। शाबाश';

  @override
  String get socCheer4 => 'जल्द साथ में ट्रेनिंग करें?';

  @override
  String get socMore => 'और';

  @override
  String get socRemove => 'दोस्त हटाएँ';

  @override
  String socRemoveTitle(String name) {
    return '$name को हटाएँ?';
  }

  @override
  String get socRemoveBody =>
      'आप एक-दूसरे के आँकड़े नहीं देख पाएँगे, और आपकी चैट दोनों के लिए हट जाएगी। उन्हें बताया नहीं जाता।';

  @override
  String get socBlock => 'ब्लॉक करें';

  @override
  String socBlockTitle(String name) {
    return '$name को ब्लॉक करें?';
  }

  @override
  String get socBlockBody =>
      'वे आपको लिख या रिक्वेस्ट नहीं भेज पाएँगे, और आपकी चैट दोनों के लिए हट जाएगी। साझा ग्रुप में आपको उनके संदेश नहीं दिखेंगे, पर वे आपके ग्रुप वाले आँकड़े देख सकते हैं।';

  @override
  String get socBlockDone => 'ब्लॉक किया';

  @override
  String get socUnblock => 'अनब्लॉक करें';

  @override
  String get socBlockedPeople => 'ब्लॉक किए गए लोग';

  @override
  String get socReport => 'रिपोर्ट करें';

  @override
  String get socReportTitle => 'क्या दिक़्क़त है?';

  @override
  String get socReportBody => 'आपकी रिपोर्ट और यह संदेश StrideLift चलाने वाले व्यक्ति को जाते हैं।';

  @override
  String get socReportSpam => 'स्पैम या विज्ञापन';

  @override
  String get socReportMean => 'गाली या परेशान करना';

  @override
  String get socReportName => 'ग़लत नाम या किसी और का रूप धरना';

  @override
  String get socReportUnsafe => 'कोई ख़तरे में हो सकता है';

  @override
  String get socReportOther => 'कुछ और';

  @override
  String get socReportSent => 'रिपोर्ट भेज दी। आप उन्हें ब्लॉक भी कर सकते हैं।';

  @override
  String get socReportKnown => 'आप इसकी रिपोर्ट पहले कर चुके हैं, या अकाउंट अब नहीं है।';

  @override
  String get socGroups => 'ग्रुप';

  @override
  String get socGroupNew => 'नया ग्रुप';

  @override
  String get socGroupJoin => 'कोड से जुड़ें';

  @override
  String get socGroupName => 'ग्रुप का नाम';

  @override
  String socGroupMembers(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n सदस्य', one: '$n सदस्य');
    return '$_temp0';
  }

  @override
  String get socGroupShareNote =>
      'ग्रुप कोड वाला कोई भी जुड़ सकता है। सदस्य आपका नाम और आपके शेयर किए आँकड़े देखते हैं।';

  @override
  String get socGroupCode => 'ग्रुप कोड';

  @override
  String get socGroupRename => 'ग्रुप का नाम बदलें';

  @override
  String get socGroupLeave => 'ग्रुप छोड़ें';

  @override
  String socGroupLeaveTitle(String name) {
    return '$name छोड़ें?';
  }

  @override
  String get socGroupLeaveBody => 'इस ग्रुप में आपके संदेश भी हट जाएँगे।';

  @override
  String get socGroupLeaveOwner =>
      'इस ग्रुप में आपके संदेश भी हट जाएँगे, और सबसे पुराना सदस्य ज़िम्मा सँभालेगा।';

  @override
  String get socGroupDelete => 'ग्रुप हटाएँ';

  @override
  String socGroupDeleteTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get socGroupDeleteBody => 'ग्रुप और उसकी चैट सबके लिए हट जाएँगे।';

  @override
  String get socGroupKick => 'ग्रुप से निकालें';

  @override
  String get socGroupKickBody =>
      'यहाँ उनके संदेश हट जाएँगे और ग्रुप को नया कोड मिलेगा, इसलिए पुराना काम नहीं करेगा।';

  @override
  String get socGroupOwner => 'मालिक';

  @override
  String get socGroupChat => 'ग्रुप चैट';

  @override
  String get socChallenge => 'चैलेंज';

  @override
  String get socChallengeNew => 'चैलेंज शुरू करें';

  @override
  String get socChallengeEnd => 'चैलेंज ख़त्म करें';

  @override
  String get socChallengeEndBody => 'इस चैलेंज के स्कोर सबके लिए मिट जाएँगे।';

  @override
  String get socChallengeReplace => 'नया शुरू करें';

  @override
  String socChallengeReach(String goal) {
    return '$goal तक पहुँचें';
  }

  @override
  String socChallengeMost(String metric) {
    return 'सबसे ज़्यादा: $metric';
  }

  @override
  String socChallengeUntil(String day) {
    return '$day तक';
  }

  @override
  String socChallengeOver(String day) {
    return '$day को ख़त्म';
  }

  @override
  String get socChallengeKindReach => 'एक लक्ष्य तक पहुँचें';

  @override
  String get socChallengeKindMost => 'सबसे ज़्यादा करें';

  @override
  String get socChallengeTarget => 'हर व्यक्ति का लक्ष्य';

  @override
  String socChallengeWeeks(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n हफ़्ते', one: '$n हफ़्ता');
    return '$_temp0';
  }

  @override
  String get socChallengeStart => 'शुरू करें';

  @override
  String socNumWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n वर्कआउट', one: '$n वर्कआउट');
    return '$_temp0';
  }

  @override
  String socNumMinutes(String n) {
    return '$n मिनट';
  }

  @override
  String socNumKm(String n) {
    return '$n किमी';
  }

  @override
  String socNumDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n दिन', one: '$n दिन');
    return '$_temp0';
  }

  @override
  String get socChatHint => 'संदेश लिखें';

  @override
  String get socSend => 'भेजें';

  @override
  String get socChatEmpty => 'नमस्ते कहें। दो प्यारे शब्द बहुत काम करते हैं।';

  @override
  String get socChatNote => 'नए संदेश ऐप खुला होने पर आते हैं।';

  @override
  String get socChatEnded => 'यह चैट ख़त्म हो गई है।';

  @override
  String get socChatEarlier => 'पुराने संदेश';

  @override
  String get socChatFailed => 'नहीं भेजा गया। दोबारा कोशिश के लिए टैप करें।';

  @override
  String get socChatSending => 'भेज रहे हैं';

  @override
  String get socChatDelete => 'संदेश हटाएँ';

  @override
  String get socChatCopy => 'टेक्स्ट कॉपी करें';

  @override
  String get socFormer => 'पूर्व सदस्य';

  @override
  String get socSettings => 'दोस्तों की सेटिंग्स';

  @override
  String get socShareWith => 'दोस्तों और ग्रुप से शेयर करें';

  @override
  String get socProfile => 'नाम और रंग';

  @override
  String get socCodeNew => 'नया कोड लें';

  @override
  String get socCodeNewBody => 'पुराना कोड काम करना बंद कर देगा। आपके दोस्त बने रहेंगे।';

  @override
  String get socSignOut => 'साइन आउट करें';

  @override
  String get socSignOutBody => 'आपके दोस्त बने रहेंगे। लौटने के लिए दोबारा साइन इन करें।';

  @override
  String get socDelete => 'मेरा अकाउंट हटाएँ';

  @override
  String get socDeleteTitle => 'अपना दोस्त वाला अकाउंट हटाएँ?';

  @override
  String get socDeleteBody =>
      'इससे आपका नाम, आँकड़े, संदेश, दोस्त और ग्रुप इंटरनेट से हमेशा के लिए हट जाएँगे। आपकी भेजी रिपोर्ट रखी जाती हैं। आपके वर्कआउट इसी फ़ोन पर रहेंगे।';

  @override
  String get socDeleted => 'आपका अकाउंट हट गया।';

  @override
  String get socErrOffline => 'कनेक्शन नहीं है। ऑनलाइन होने पर दोबारा कोशिश करें।';

  @override
  String get socErrBusy => 'आज दोस्त वाली सेवा बहुत व्यस्त है। थोड़ी देर बाद कोशिश करें।';

  @override
  String get socErrSetup =>
      'दोस्त वाली सुविधा अभी सही से सेट नहीं है। StrideLift चलाने वाले व्यक्ति को बताएँ।';

  @override
  String get socErrGoogle =>
      'Google did not finish the sign-in. Please try again. If it keeps happening, send a picture of this to the person who runs StrideLift.';

  @override
  String get socErrCode => 'इस कोड को कोई इस्तेमाल नहीं करता। दोबारा जाँचें।';

  @override
  String get socErrOwnCode => 'यह आपका अपना कोड है।';

  @override
  String get socErrAlready => 'यह आपके पास पहले से है।';

  @override
  String get socErrFull => 'यह ग्रुप भर गया या बंद है, या कोड बदल गया है।';

  @override
  String get socErrMany => 'आप सीमा तक पहुँच गए हैं।';

  @override
  String get socErrDenied => 'यह नहीं हो पाया। शायद इस बीच कुछ बदल गया।';

  @override
  String get socErrAccount => 'वही Google अकाउंट चुनें जिससे आप जुड़े थे।';

  @override
  String get socErrFailed => 'कुछ गड़बड़ हुई। दोबारा कोशिश करें।';

  @override
  String get homeMore => 'और';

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
  String get homeCardLog => 'झटपट लॉग';

  @override
  String get calShowMonth => 'पूरा महीना दिखाएँ';

  @override
  String get calShowWeek => 'एक हफ़्ता दिखाएँ';

  @override
  String get calPrevWeek => 'पिछला हफ़्ता';

  @override
  String get calNextWeek => 'अगला हफ़्ता';

  @override
  String get calPlanned => 'तय';

  @override
  String get streakSetting => 'स्ट्रीक';

  @override
  String get streakKindWeeks => 'हफ़्ते';

  @override
  String get streakKindDays => 'लगातार दिन';

  @override
  String get streakKindGoal => 'दिन, हफ़्ते के लक्ष्य से';

  @override
  String get streakKindHint =>
      'हफ़्ते वाली स्ट्रीक एक छूटा दिन माफ़ करती है। मेडल पहले की तरह दिन गिनते रहते हैं।';

  @override
  String get restPassSetting => 'रेस्ट पास';

  @override
  String get restPassGentle => 'थोड़े';

  @override
  String get restPassGentleDetail => 'ज़्यादा से ज़्यादा 1 रखें';

  @override
  String get restPassGenerous => 'ज़्यादा';

  @override
  String get restPassGenerousDetail => 'ज़्यादा से ज़्यादा 2 रखें';

  @override
  String get restPassNone => 'कोई नहीं';

  @override
  String get restPassNoneDetail => 'एक हफ़्ता छूटते ही स्ट्रीक ख़त्म';

  @override
  String get restPassHint =>
      'हर चौथे ट्रेनिंग वाले हफ़्ते पर एक पास मिलता है। वह आपके छूटे हफ़्ते को ढक लेता है। बदलाव इसी हफ़्ते से गिना जाता है।';

  @override
  String weekStreakN(int n) {
    return '$n हफ़्ते की स्ट्रीक';
  }

  @override
  String weeksUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'हफ़्ते', one: 'हफ़्ता');
    return '$_temp0';
  }

  @override
  String get weekStreakCaps => 'हफ़्ते की स्ट्रीक';

  @override
  String get streakSheetTitle => 'आपकी स्ट्रीक';

  @override
  String get streakCurrent => 'अभी';

  @override
  String get streakBest => 'सबसे लंबी';

  @override
  String get streakPasses => 'बचे पास';

  @override
  String get streakLast12 => 'पिछले 12 हफ़्ते';

  @override
  String get streakTapWeek => 'वह हफ़्ता देखने के लिए किसी डॉट पर टैप करें।';

  @override
  String streakLeftWeek(int n, int goal) {
    return 'इस हफ़्ते $goal में से $n बाक़ी';
  }

  @override
  String get streakWeekDone => 'इस हफ़्ते का पूरा हो गया। बढ़िया।';

  @override
  String streakWeekLine(String date, String what) {
    return '$date वाला हफ़्ता। $what';
  }

  @override
  String streakDotTrained(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'आपने $n दिन ट्रेनिंग की',
      one: 'आपने $n दिन ट्रेनिंग की',
    );
    return '$_temp0';
  }

  @override
  String get streakDotPass => 'कोई वर्कआउट नहीं, इसलिए रेस्ट पास ने संभाल लिया';

  @override
  String get streakDotExcused => 'बीमारी, सफ़र या चोट वाला हफ़्ता, इसलिए कोई पास नहीं लगा';

  @override
  String get streakDotMissed => 'इस हफ़्ते कोई वर्कआउट नहीं';

  @override
  String get streakDotOpen => 'यह हफ़्ता अभी चल रहा है';

  @override
  String get streakDotBefore => 'आपके पहले वर्कआउट से पहले';

  @override
  String get streakHow => 'हफ़्ता तब गिना जाता है जब आप कम से कम एक वर्कआउट या खेल दर्ज करें।';

  @override
  String helpStreakWeeksA(String section, String row) {
    return 'आपकी स्ट्रीक उन हफ़्तों को गिनती है जिनमें कम से कम एक वर्कआउट या खेल हो। रेस्ट पास एक छूटे हफ़्ते को ढक लेता है। इसे सेटिंग्स › $section › $row में बदल सकते हैं।';
  }

  @override
  String get challengesTitle => 'चैलेंज';

  @override
  String get chMonth => 'इस महीने';

  @override
  String get chOwn => 'मेरे अपने';

  @override
  String get chDone => 'पूरे हुए';

  @override
  String get chEnded => 'अवधि ख़त्म';

  @override
  String get chFirstWorkout => 'महीने के आपके पहले लक्ष्य आपके पहले वर्कआउट के बाद दिखेंगे।';

  @override
  String get chGold => 'गोल्ड महीना';

  @override
  String get chGoldBody => 'तीनों लक्ष्य पूरे। शाबाश।';

  @override
  String chGoalsDone(int n) {
    return '3 में से $n लक्ष्य';
  }

  @override
  String chProgress(String done, String target) {
    return '$target में से $done';
  }

  @override
  String chDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n दिन बाक़ी', one: '$n दिन बाक़ी');
    return '$_temp0';
  }

  @override
  String chGoalWorkouts(int n) {
    return '$n वर्कआउट करें';
  }

  @override
  String get chGoalWeeks => 'हर हफ़्ते ट्रेनिंग करें';

  @override
  String chGoalVolume(String what) {
    return 'कुल $what उठाएँ';
  }

  @override
  String chGoalRecords(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रिकॉर्ड बनाएँ',
      one: '$n रिकॉर्ड बनाएँ',
    );
    return '$_temp0';
  }

  @override
  String chGoalMinutes(int n) {
    return '$n मिनट एक्टिव रहें';
  }

  @override
  String chGoalKm(String what) {
    return '$what की दूरी तय करें';
  }

  @override
  String chGoalNewEx(int n) {
    return '$n नई एक्सरसाइज़ आज़माएँ';
  }

  @override
  String get chGoalMuscles => 'हर मसल ग्रुप एक बार ट्रेन करें';

  @override
  String chGoalWeighIns(int n) {
    return '$n दिन वज़न दर्ज करें';
  }

  @override
  String get chGoalNewSport => 'कोई नया खेल आज़माएँ';

  @override
  String get chNew => 'नया चैलेंज';

  @override
  String get chPick => 'एक आइडिया चुनें';

  @override
  String get chMakeOwn => 'अपना बनाएँ';

  @override
  String get chFull => 'आपके 3 चल रहे हैं। पहले एक पूरा करें या हटाएँ।';

  @override
  String get chEmpty => 'कुछ नहीं चल रहा। कोई छोटा सा चुनें।';

  @override
  String get chName => 'नाम';

  @override
  String get chWhat => 'क्या गिनना है';

  @override
  String get chTarget => 'लक्ष्य';

  @override
  String get chLength => 'कितने दिन का';

  @override
  String chDaysN(int n) {
    return '$n दिन';
  }

  @override
  String get chStart => 'शुरू करें';

  @override
  String get chRemove => 'हटाएँ';

  @override
  String get chRemoved => 'चैलेंज हटाया गया';

  @override
  String get foodTooMuch => 'एक बार में इतना ज़्यादा नहीं हो सकता। कृपया संख्या जाँचें।';

  @override
  String get chMoveDone => 'पूरे हुए में भेजें';

  @override
  String get chPlusOne => '1 जोड़ें';

  @override
  String get chUndoOne => 'वापस लें';

  @override
  String get chPast => 'पूरे हुए चैलेंज';

  @override
  String get chShare => 'शेयर करें';

  @override
  String chShareText(String name, String result) {
    return '$name: StrideLift पर $result';
  }

  @override
  String get chHide => 'इस महीने के लिए छुपाएँ';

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
  String get chMetricWorkouts => 'वर्कआउट';

  @override
  String get chMetricMinutes => 'एक्टिव मिनट';

  @override
  String get chMetricKm => 'दूरी';

  @override
  String get chMetricSteps => 'क़दम';

  @override
  String get chMetricWater => 'पानी';

  @override
  String get chMetricSleep => '7 घंटे वाली रातें';

  @override
  String get chMetricFood => 'खाना दर्ज वाले दिन';

  @override
  String get chMetricMood => 'मूड दर्ज वाले दिन';

  @override
  String get chMetricHabit => 'मेरी अपनी आदत';

  @override
  String get chIdea1 => 'इस हफ़्ते तीन वर्कआउट';

  @override
  String get chIdea2 => 'महीने में बारह वर्कआउट';

  @override
  String get chIdea3 => 'दो हफ़्ते में छह वर्कआउट';

  @override
  String get chIdea4 => 'महीने में बीस वर्कआउट';

  @override
  String get chIdea5 => '100 एक्टिव मिनट';

  @override
  String get chIdea6 => 'हफ़्ते में 150 एक्टिव मिनट';

  @override
  String get chIdea7 => 'दो हफ़्ते में 300 मिनट';

  @override
  String get chIdea8 => 'महीने में 600 मिनट';

  @override
  String get chIdea9 => 'हफ़्ते में 10 किमी';

  @override
  String get chIdea10 => 'दो हफ़्ते में 25 किमी';

  @override
  String get chIdea11 => 'महीने में 50 किमी';

  @override
  String get chIdea12 => 'हफ़्ते में 35,000 क़दम';

  @override
  String get chIdea13 => 'दो हफ़्ते में 70,000 क़दम';

  @override
  String get chIdea14 => 'महीने में 1,50,000 क़दम';

  @override
  String get chIdea15 => 'हफ़्ते में 10 लीटर पानी';

  @override
  String get chIdea16 => 'दो हफ़्ते में 25 लीटर पानी';

  @override
  String get chIdea17 => 'पाँच अच्छी रातें';

  @override
  String get chIdea18 => 'दस अच्छी रातें';

  @override
  String get chIdea19 => 'बीस अच्छी रातें';

  @override
  String get chIdea20 => '5 दिन खाना दर्ज करें';

  @override
  String get chIdea21 => '20 दिन खाना दर्ज करें';

  @override
  String get chIdea22 => '5 दिन अपना मूड लिखें';

  @override
  String get chIdea23 => 'दो हफ़्ते मूड के नोट्स';

  @override
  String get chIdea24 => 'दस बार स्ट्रेच करें';

  @override
  String get chIdea25 => '20 बार सीढ़ियाँ लें';

  @override
  String get chIdea26 => 'पाँच बार ताज़ी हवा';

  @override
  String get wkTitle => 'आपका हफ़्ता';

  @override
  String wkCard(String what) {
    return 'आपका हफ़्ता: $what';
  }

  @override
  String wkWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n वर्कआउट', one: '$n वर्कआउट');
    return '$_temp0';
  }

  @override
  String wkRecords(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n रिकॉर्ड', one: '$n रिकॉर्ड');
    return '$_temp0';
  }

  @override
  String wkMonthCard(String month) {
    return 'आपका $month तैयार है';
  }

  @override
  String get wkStatWorkouts => 'वर्कआउट';

  @override
  String get wkTime => 'समय';

  @override
  String wkVsBefore(String change) {
    return 'पिछले हफ़्ते से $change';
  }

  @override
  String wkMore(String t) {
    return '$t ज़्यादा';
  }

  @override
  String wkLess(String t) {
    return '$t कम';
  }

  @override
  String get wkSame => 'पिछले हफ़्ते जितना ही समय';

  @override
  String get wkMuscles => 'सबसे ज़्यादा ट्रेन हुई मांसपेशियाँ';

  @override
  String get wkRuns => 'दौड़';

  @override
  String get wkLongest => 'सबसे लंबा सेशन';

  @override
  String get wkRecordsLabel => 'रिकॉर्ड';

  @override
  String get wkSleep => 'औसत नींद';

  @override
  String get wkWater => 'Days with water logged';

  @override
  String get wkMood => 'Days with a mood';

  @override
  String get wkPlanned => 'इस हफ़्ते तय';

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
  String get mobWarm => 'वार्म-अप';

  @override
  String get mobCool => 'कूल-डाउन';

  @override
  String mobFor(String work) {
    return '$work के लिए';
  }

  @override
  String mobMinutes(int n) {
    return '$n मिनट';
  }

  @override
  String mobSeconds(int n) {
    return '$n सेकंड';
  }

  @override
  String mobEachSide(int n) {
    return 'हर तरफ़ $n सेकंड';
  }

  @override
  String mobStart(int n) {
    return 'शुरू करें, $n मिनट';
  }

  @override
  String mobStep(int i, int n) {
    return '$n में से $i';
  }

  @override
  String get mobSideOne => 'पहली तरफ़';

  @override
  String get mobSideTwo => 'अब दूसरी तरफ़';

  @override
  String get mobPause => 'रोकें';

  @override
  String get mobResume => 'जारी रखें';

  @override
  String get mobNext => 'आगे';

  @override
  String get mobFinish => 'ख़त्म करें';

  @override
  String get mobWarmDone => 'आप वार्म हो गए';

  @override
  String get mobWarmDoneHint => 'पहली एक्सरसाइज़ हल्के सेट से शुरू करें।';

  @override
  String get mobCoolDone => 'बहुत बढ़िया';

  @override
  String get mobCoolDoneHint => 'थोड़ा पानी पिएँ और मांसपेशियों को आराम दें।';

  @override
  String get heroDone => 'आज का हो गया';

  @override
  String heroMove(String work, String day) {
    return '$work को $day पर ले जाएँ';
  }

  @override
  String heroMoved(String work, String day) {
    return '$work अब $day को है';
  }

  @override
  String get dayNothing => 'इस दिन कुछ दर्ज नहीं।';

  @override
  String dayPlanned(String plan) {
    return 'तय: $plan';
  }

  @override
  String get dayChangePlan => 'प्लान बदलें';

  @override
  String get dayLogAnother => 'एक और वर्कआउट दर्ज करें';

  @override
  String get dayMark => 'ट्रेनिंग, आराम या बीमार चिह्नित करें';

  @override
  String get repeatWorkout => 'यह वर्कआउट फिर करें';

  @override
  String get startMuscles => 'आप क्या ट्रेन कर रहे हैं?';

  @override
  String trainLogging(String day) {
    return '$day के लिए दर्ज हो रहा है';
  }

  @override
  String get planTimeLabel => 'आपके पास कितना समय है?';

  @override
  String planTimeChoice(int n) {
    return '$n मिनट';
  }

  @override
  String planTired(String muscle) {
    return '$muscle अभी रिकवर हो रही है, इसलिए इस बार बाहर है।';
  }

  @override
  String get planTiredAnyway => 'फिर भी जोड़ें';

  @override
  String get planGoEasy => 'यहाँ सब अभी रिकवर हो रहा है। आज आराम से करें।';

  @override
  String get planShuffle => 'बदलकर दिखाएँ';

  @override
  String planSwap(String name) {
    return '$name बदलें';
  }

  @override
  String get planNoSwap => 'इस मांसपेशी के लिए बदलने को और कुछ नहीं';

  @override
  String get recHeaviest => 'अब तक का सबसे भारी';

  @override
  String get recLeastHelp => 'अब तक की सबसे कम मदद';

  @override
  String get recRepsAtWeight => 'इस वज़न पर सबसे ज़्यादा रेप्स';

  @override
  String get recBestMax => 'सबसे अच्छा अनुमानित मैक्स';

  @override
  String get recBiggestSet => 'अब तक का सबसे बड़ा सेट';

  @override
  String recWeightForReps(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n रेप्स', one: '$n रेप');
    return '$_temp0 के लिए सबसे भारी';
  }

  @override
  String get recMostReps => 'अब तक के सबसे ज़्यादा रेप्स';

  @override
  String get recLongest => 'अब तक का सबसे लंबा';

  @override
  String get recFarthest => 'अब तक की सबसे लंबी दूरी';

  @override
  String recClose(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n रेप्स और', one: '$n रेप और');
    return 'इस वज़न पर $_temp0 रिकॉर्ड होगा';
  }

  @override
  String get trendUpSet => 'पिछली बार से बेहतर';

  @override
  String get trendSameSet => 'पिछली बार जैसा';

  @override
  String get trendDownSet => 'पिछली बार से कम';

  @override
  String get setHintsSetting => 'रिकॉर्ड और तीर';

  @override
  String get setHintsHint => 'बताता है कि सेट कौन सा रिकॉर्ड है और पिछली बार से तुलना करता है';

  @override
  String get leftTitle => 'पिछली बार छूट गया था';

  @override
  String leftBody(String names) {
    return '$names तक आप नहीं पहुँच पाए थे। इन्हीं से शुरू करें?';
  }

  @override
  String get leftFirst => 'इन्हीं से शुरू करें';

  @override
  String get leftPlan => 'सिर्फ़ आज का प्लान';

  @override
  String get idleChannel => 'अभी ट्रेनिंग चल रही है?';

  @override
  String get idleChannelWhy => 'वर्कआउट कुछ देर शांत रहे तो पूछता है';

  @override
  String get idleTitle => 'अभी ट्रेनिंग चल रही है?';

  @override
  String idleBody(int n) {
    return '$n मिनट से कुछ टिक नहीं हुआ। जवाब न मिलने पर वर्कआउट आपके आख़िरी सेट तक सेव हो जाएगा।';
  }

  @override
  String get idleKeep => 'जारी रखें';

  @override
  String get idleFinish => 'ख़त्म करें';

  @override
  String get idleSavedTitle => 'वर्कआउट सेव हुआ';

  @override
  String idleSavedBody(String time) {
    return 'यह $time पर आपके आख़िरी सेट पर ख़त्म हुआ। इसे खोलकर जारी रख सकते हैं।';
  }

  @override
  String idleSavedCard(String time) {
    return 'कुछ देर शांति रही, इसलिए यह $time पर आपके आख़िरी सेट पर ख़त्म हुआ। अभी पूरा नहीं हुआ? नीचे \"ट्रेनिंग जारी रखें\" पर टैप करें।';
  }

  @override
  String get idleSetting => 'पूछें कि ट्रेनिंग चल रही है या नहीं';

  @override
  String get idleSettingHint =>
      'कुछ देर शांत रहने पर। जवाब न मिलने पर वर्कआउट आपके आख़िरी सेट तक सेव हो जाता है।';

  @override
  String idleAfter(int n) {
    return '$n मिनट बाद';
  }

  @override
  String get youtubeForm => 'YouTube पर सही तरीक़ा देखें';

  @override
  String get youtubeFormHint => 'YouTube पर खोज खोलता है';

  @override
  String get workoutDeleted => 'वर्कआउट हटा दिया';

  @override
  String get strengthTitle => 'ताक़त का स्तर';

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
  String get strengthNovice => 'नौसिखिया';

  @override
  String strengthNext(String level, String weight) {
    return 'लगभग $weight अनुमानित मैक्स से $level';
  }

  @override
  String get strengthTop => 'यहाँ का सबसे ऊँचा स्तर। अब आराम से आगे बढ़ें।';

  @override
  String get strengthRough => 'यह एक मोटा अंदाज़ा है, ग्रेड नहीं।';

  @override
  String get stravaUpload => 'Strava का अपलोड पेज खोलें';

  @override
  String get stravaHow =>
      '1. नीचे किसी वर्कआउट पर टैप करके फ़ाइल सेव करें।\n2. अपलोड पेज खोलें और वह फ़ाइल चुनें।\nदौड़ अपने रूट के साथ जाती है, वेट ट्रेनिंग अपने सेट के साथ।';

  @override
  String get heatRangeMonth => 'महीना';

  @override
  String get helpPastQ => 'कल का वर्कआउट कैसे दर्ज करूँ?';

  @override
  String get helpPastA =>
      'नीचे + पर टैप करें, फिर कल या कोई और दिन। होम के कैलेंडर में किसी भी तारीख़ पर भी टैप कर सकते हैं। खाना, नींद, मूड और वज़न भी ऐसे ही दर्ज होते हैं।';

  @override
  String get helpOtherQ => 'मैंने प्लान से अलग वर्कआउट किया। अब क्या?';

  @override
  String get helpOtherA =>
      'बस जो किया वह दर्ज करें। होम असली वर्कआउट दिखाता है, और तय वाले को आपके अगले खाली दिन पर ले जाने को कहता है।';

  @override
  String get helpStravaQ => 'क्या मैं वर्कआउट Strava पर भेज सकता हूँ?';

  @override
  String helpStravaA(String section, String row) {
    return 'हाँ, फ़ाइल से: सेटिंग्स › $section › “$row”। Strava छोटे ऐप को मुफ़्त ऑटोमैटिक लिंक नहीं देता, इसलिए फ़ाइल आप उसकी वेबसाइट पर अपलोड करते हैं।';
  }

  @override
  String get tipsTitle => 'टिप्स और टूर';

  @override
  String get tipsSearch => 'टिप्स खोजें';

  @override
  String get tipsNone => 'कोई टिप मेल नहीं खाती।';

  @override
  String get tipsTourAgain => 'टूर दोबारा दिखाएँ';

  @override
  String get tipsClose => 'टिप बंद करें';

  @override
  String get tipsNext => 'आगे';

  @override
  String get tipsSkip => 'छोड़ें';

  @override
  String get tipsGotIt => 'समझ गए';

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
    return '$total में से $at';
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
  String get tipsNewTitle => 'क्या नया है';

  @override
  String get tipsNewSub => 'आज़माने के लिए किसी पर टैप करें।';

  @override
  String get tipsTopicStart => 'शुरुआत';

  @override
  String get tipsTopicTrain => 'ट्रेनिंग';

  @override
  String get tipsTopicFood => 'खाना';

  @override
  String get tipsTopicBody => 'प्रगति और सेहत';

  @override
  String get tipsTopicMore => 'और';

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
  String get helpTipsQ => 'क्या मैं टिप्स और टूर दोबारा देख सकता हूँ?';

  @override
  String get helpTipsA => 'हाँ। \"टिप्स और टूर\" में हर टिप की सूची है और पहला टूर दोबारा चला सकते हैं।';

  @override
  String get tipCalendarTitle => 'आपका हफ़्ता';

  @override
  String get tipCalendarBody =>
      'देखें कि हर दिन क्या किया। पीछे देखने या कुछ जोड़ने के लिए किसी तारीख़ पर टैप करें।';

  @override
  String get tipTodayTitle => 'आज का प्लान';

  @override
  String get tipTodayBody => 'आज का वर्कआउट यहाँ से शुरू करें। चाहें तो उसे बदल भी सकते हैं।';

  @override
  String get tipLogTitle => 'एक टैप में दर्ज करें';

  @override
  String get tipLogBody => 'इन टाइल से खाना, पानी, नींद, मूड या वज़न जोड़ें।';

  @override
  String get tipAddTitle => '+ बटन';

  @override
  String get tipAddBody => 'वर्कआउट या दौड़ शुरू करें, या कल या किसी और दिन के लिए कुछ दर्ज करें।';

  @override
  String get tipFoodTabTitle => 'खाना';

  @override
  String get tipFoodTabBody => 'अपने भोजन जोड़ें और दिन का कुल देखें।';

  @override
  String get tipFoodTitle => 'नाम से खाना दर्ज करें';

  @override
  String get tipFoodBody => 'जो खाया उसका नाम लिखकर खोजें। कई भारतीय खाने पहले से मौजूद हैं।';

  @override
  String get tipProgressTitle => 'कभी भी पीछे देखें';

  @override
  String get tipProgressBody =>
      'आपके वर्कआउट यहाँ जुड़ते जाते हैं। हर हफ़्ते यह पेज देखें कि आप कितना आगे आए।';

  @override
  String get tipRunTitle => 'GPS के साथ या बिना';

  @override
  String get tipRunBody => 'दूरी और पेस के लिए बाहर Start दबाएँ, या कोई खेल खुद दर्ज करें।';

  @override
  String get tipRoutinesTitle => 'अपना वर्कआउट सेव करें';

  @override
  String get tipRoutinesBody => 'अपनी आम एक्सरसाइज़ एक रूटीन में रखें और एक टैप में शुरू करें।';

  @override
  String get tipSplitTitle => 'अपना हफ़्ता प्लान करें';

  @override
  String get tipSplitBody =>
      '\"मेरा हफ़्ता\" में किसी दिन पर टैप करके उसकी मांसपेशियाँ, कार्डियो या खेल बदलें।';

  @override
  String get tipExercisesTitle => 'कोई एक्सरसाइज़ कैसे करें, पता नहीं?';

  @override
  String get tipExercisesBody => 'कोई भी एक्सरसाइज़ खोलें और उसके स्टेप और किन मांसपेशियों पर असर है, देखें।';

  @override
  String get tipSleepTitle => 'नींद और मूड';

  @override
  String get tipSleepBody => 'कल रात की नींद और आज का मन दर्ज करें। कुछ दिनों में पैटर्न दिखेंगे।';

  @override
  String get tipPastTitle => 'किसी भी दिन का दर्ज करें';

  @override
  String get tipPastBody => 'कुछ भूल गए? + पर टैप करें, फिर कल या कोई और दिन।';

  @override
  String get tipMoveTitle => 'कोई दूसरा वर्कआउट किया?';

  @override
  String get tipMoveBody => 'उसे दर्ज करें, फिर आज के कार्ड पर \"ले जाएँ\" से तय वाले को खाली दिन पर रखें।';

  @override
  String get tipWarmTitle => 'वार्म-अप और कूल-डाउन';

  @override
  String get tipPlanTitle => 'आपके लिए बनी कैलोरी';

  @override
  String get tipPlanBody => 'कुछ सवालों के जवाब दें और अपने लक्ष्य के हिसाब से रोज़ का टार्गेट पाएँ।';

  @override
  String get tipNudgeTitle => 'जब चाहें, एक याद';

  @override
  String get tipNudgeBody => 'चुनें कि प्यारा संदेश कितनी बार मिले। सेटिंग्स, फिर अलर्ट।';

  @override
  String get tipRunPhotoTitle => 'दौड़ते हुए फ़ोटो';

  @override
  String get tipRunPhotoBody =>
      'रिकॉर्डिंग के दौरान कैमरे पर टैप करें। फ़ोटो उस दौड़ के साथ और आपकी प्रोफ़ाइल में रहती हैं।';

  @override
  String get tipMedalsTitle => '60 नए मेडल';

  @override
  String get tipMedalsBody => 'देखें कि आप किन तीन के सबसे क़रीब हैं।';

  @override
  String get tipHealthTitle => 'अपने हेल्थ ऐप जोड़ें';

  @override
  String get tipHealthBody =>
      'Samsung Health और दूसरे ऐप से क़दम, नींद और वर्कआउट लाएँ। जोड़ने के लिए \"दौड़ और खेल\" खोलें।';

  @override
  String get tipFirstTitle => 'पहली बार ट्रेनिंग?';

  @override
  String get tipFirstBody =>
      '\"शुरू करें\" दबाइए और \"कभी नहीं\" चुनिए। आपको पाँच आसान मूव और हल्के वज़न मिलेंगे।';

  @override
  String get tipThaliTitle => 'पूरी थाली एक साथ दर्ज करें';

  @override
  String get tipThaliBody => 'खाना खोजिए, पीस या कटोरी गिनिए और \"हो गया\" दबाने तक जोड़ते रहिए।';

  @override
  String get tipWeekTitle => 'पूरा हफ़्ता एक पेज पर';

  @override
  String get tipWeekBody => 'मेरा हफ़्ता दिखाता है कि किस दिन क्या है। बदलने के लिए दिन पर टैप करें।';

  @override
  String get tipRunPlanTitle => 'शुरुआत से 5 किमी और आगे';

  @override
  String get tipRunPlanBody => 'रनिंग प्लान चुनिए, आपकी दौड़ होम पर वर्कआउट के साथ दिखेगी।';

  @override
  String get tipChallengeTitle => 'छोटे चैलेंज';

  @override
  String get tipChallengeBody => 'हर महीने आपके लायक तीन लक्ष्य, या अपना खुद का बनाइए।';

  @override
  String get tipTimeTitle => 'समय कम है?';

  @override
  String get tipTimeBody => '20, 40 या 60 मिनट चुनिए और उतने समय का वर्कआउट पाइए।';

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
  String get tipFriendsTitle => 'दोस्तों के साथ ट्रेनिंग';

  @override
  String get tipFriendsBody => 'कोड से दोस्त जोड़ें, अपना हफ़्ता मिलाएँ और एक-दूसरे का हौसला बढ़ाएँ।';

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
  String get startMusclesPast => 'आपने क्या ट्रेन किया?';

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
