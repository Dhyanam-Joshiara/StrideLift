import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// This language, written in itself. Shown in the language picker.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageName;

  /// No description provided for @vsLastMonthLabel.
  ///
  /// In en, this message translates to:
  /// **'{pct}% vs last month'**
  String vsLastMonthLabel(String pct);

  /// No description provided for @levelStreakLabel.
  ///
  /// In en, this message translates to:
  /// **'Level {level} · {streak}'**
  String levelStreakLabel(int level, String streak);

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'SAVE'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @cancelCaps.
  ///
  /// In en, this message translates to:
  /// **'CANCEL'**
  String get cancelCaps;

  /// No description provided for @deleteCaps.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get deleteCaps;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'DONE'**
  String get done;

  /// Button that confirms a number you picked, like your weight or height. The verb, not a workout set.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get set;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'HOME'**
  String get home;

  /// No description provided for @progress.
  ///
  /// In en, this message translates to:
  /// **'PROGRESS'**
  String get progress;

  /// No description provided for @exercises.
  ///
  /// In en, this message translates to:
  /// **'EXERCISES'**
  String get exercises;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'SETTINGS'**
  String get settings;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'TODAY'**
  String get today;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'THIS WEEK'**
  String get thisWeek;

  /// No description provided for @recommended.
  ///
  /// In en, this message translates to:
  /// **'RECOMMENDED'**
  String get recommended;

  /// No description provided for @goal.
  ///
  /// In en, this message translates to:
  /// **'GOAL'**
  String get goal;

  /// No description provided for @volume.
  ///
  /// In en, this message translates to:
  /// **'TOTAL LIFTED'**
  String get volume;

  /// No description provided for @setsToday.
  ///
  /// In en, this message translates to:
  /// **'SETS TODAY'**
  String get setsToday;

  /// No description provided for @prs.
  ///
  /// In en, this message translates to:
  /// **'PRs'**
  String get prs;

  /// No description provided for @todaysFocus.
  ///
  /// In en, this message translates to:
  /// **'TODAY\'S FOCUS'**
  String get todaysFocus;

  /// No description provided for @todaysRoutine.
  ///
  /// In en, this message translates to:
  /// **'TODAY\'S ROUTINE'**
  String get todaysRoutine;

  /// No description provided for @startWorkout.
  ///
  /// In en, this message translates to:
  /// **'START WORKOUT'**
  String get startWorkout;

  /// No description provided for @routines.
  ///
  /// In en, this message translates to:
  /// **'ROUTINES'**
  String get routines;

  /// No description provided for @tools.
  ///
  /// In en, this message translates to:
  /// **'TOOLS'**
  String get tools;

  /// No description provided for @firstSessionHint.
  ///
  /// In en, this message translates to:
  /// **'Pick your muscles and log your first session'**
  String get firstSessionHint;

  /// No description provided for @exerciseCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} exercise} other{{n} exercises}}'**
  String exerciseCount(int n);

  /// No description provided for @pushDay.
  ///
  /// In en, this message translates to:
  /// **'CHEST AND ARMS DAY'**
  String get pushDay;

  /// No description provided for @pullDay.
  ///
  /// In en, this message translates to:
  /// **'BACK AND ARMS DAY'**
  String get pullDay;

  /// No description provided for @legDay.
  ///
  /// In en, this message translates to:
  /// **'LEG DAY'**
  String get legDay;

  /// No description provided for @pushFocus.
  ///
  /// In en, this message translates to:
  /// **'Chest · Shoulders · Triceps'**
  String get pushFocus;

  /// No description provided for @pullFocus.
  ///
  /// In en, this message translates to:
  /// **'Back · Biceps · Upper back'**
  String get pullFocus;

  /// No description provided for @legFocus.
  ///
  /// In en, this message translates to:
  /// **'Quads · Hamstrings · Glutes'**
  String get legFocus;

  /// No description provided for @train.
  ///
  /// In en, this message translates to:
  /// **'TRAIN'**
  String get train;

  /// No description provided for @step1.
  ///
  /// In en, this message translates to:
  /// **'STEP 1 OF 2'**
  String get step1;

  /// No description provided for @step2.
  ///
  /// In en, this message translates to:
  /// **'STEP 2 OF 2'**
  String get step2;

  /// No description provided for @chooseFocus.
  ///
  /// In en, this message translates to:
  /// **'CHOOSE YOUR FOCUS'**
  String get chooseFocus;

  /// No description provided for @buildSession.
  ///
  /// In en, this message translates to:
  /// **'BUILD YOUR SESSION'**
  String get buildSession;

  /// No description provided for @tapMuscles.
  ///
  /// In en, this message translates to:
  /// **'Tap the muscles you want to train, front and back.'**
  String get tapMuscles;

  /// No description provided for @continueBtn.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE'**
  String get continueBtn;

  /// No description provided for @nothingForFocus.
  ///
  /// In en, this message translates to:
  /// **'Nothing for this focus yet'**
  String get nothingForFocus;

  /// No description provided for @goBackPick.
  ///
  /// In en, this message translates to:
  /// **'Go back and pick a muscle with exercises in your library.'**
  String get goBackPick;

  /// No description provided for @pickedHint.
  ///
  /// In en, this message translates to:
  /// **'We picked a session for you. Tap to add or drop any of the {n}.'**
  String pickedHint(int n);

  /// No description provided for @pickAnExercise.
  ///
  /// In en, this message translates to:
  /// **'PICK AN EXERCISE'**
  String get pickAnExercise;

  /// No description provided for @searchAllExercises.
  ///
  /// In en, this message translates to:
  /// **'Search any exercise…'**
  String get searchAllExercises;

  /// No description provided for @noExercisesMatch.
  ///
  /// In en, this message translates to:
  /// **'No exercises match'**
  String get noExercisesMatch;

  /// No description provided for @createItInstead.
  ///
  /// In en, this message translates to:
  /// **'Create it as your own instead'**
  String get createItInstead;

  /// No description provided for @startCount.
  ///
  /// In en, this message translates to:
  /// **'START · {n, plural, one{{n} EXERCISE} other{{n} EXERCISES}}'**
  String startCount(int n);

  /// No description provided for @inProgress.
  ///
  /// In en, this message translates to:
  /// **'IN PROGRESS'**
  String get inProgress;

  /// No description provided for @paused.
  ///
  /// In en, this message translates to:
  /// **'PAUSED'**
  String get paused;

  /// No description provided for @last.
  ///
  /// In en, this message translates to:
  /// **'LAST'**
  String get last;

  /// No description provided for @rest.
  ///
  /// In en, this message translates to:
  /// **'REST'**
  String get rest;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'SKIP'**
  String get skip;

  /// No description provided for @addSet.
  ///
  /// In en, this message translates to:
  /// **'+ ADD SET'**
  String get addSet;

  /// No description provided for @finishSession.
  ///
  /// In en, this message translates to:
  /// **'FINISH SESSION'**
  String get finishSession;

  /// No description provided for @setDone.
  ///
  /// In en, this message translates to:
  /// **'SET DONE'**
  String get setDone;

  /// No description provided for @nextExercise.
  ///
  /// In en, this message translates to:
  /// **'NEXT EXERCISE'**
  String get nextExercise;

  /// No description provided for @dropExerciseAction.
  ///
  /// In en, this message translates to:
  /// **'Remove exercise'**
  String get dropExerciseAction;

  /// No description provided for @restOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get restOff;

  /// No description provided for @miniRest.
  ///
  /// In en, this message translates to:
  /// **'Rest-pause and cluster rest'**
  String get miniRest;

  /// No description provided for @miniRestHint.
  ///
  /// In en, this message translates to:
  /// **'Before rest-pause or cluster sets'**
  String get miniRestHint;

  /// No description provided for @gymPass.
  ///
  /// In en, this message translates to:
  /// **'Gym pass'**
  String get gymPass;

  /// No description provided for @gymPassEmpty.
  ///
  /// In en, this message translates to:
  /// **'Keep your gym\'s code here and get in without the card'**
  String get gymPassEmpty;

  /// No description provided for @gymPassAdd.
  ///
  /// In en, this message translates to:
  /// **'Add pass'**
  String get gymPassAdd;

  /// No description provided for @gymPassScan.
  ///
  /// In en, this message translates to:
  /// **'Take a photo of the code'**
  String get gymPassScan;

  /// No description provided for @gymPassScanHint.
  ///
  /// In en, this message translates to:
  /// **'With your phone\'s camera'**
  String get gymPassScanHint;

  /// No description provided for @gymPassPhoto.
  ///
  /// In en, this message translates to:
  /// **'From a photo or screenshot'**
  String get gymPassPhoto;

  /// No description provided for @gymPassPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'For example, a screenshot from your gym\'s app'**
  String get gymPassPhotoHint;

  /// No description provided for @gymPassType.
  ///
  /// In en, this message translates to:
  /// **'Type the number'**
  String get gymPassType;

  /// No description provided for @gymPassTypeHint.
  ///
  /// In en, this message translates to:
  /// **'For barcodes: the number printed under it'**
  String get gymPassTypeHint;

  /// No description provided for @gymPassNotFound.
  ///
  /// In en, this message translates to:
  /// **'No QR code in that picture. Try a sharper one or type the number.'**
  String get gymPassNotFound;

  /// No description provided for @gymPassName.
  ///
  /// In en, this message translates to:
  /// **'Gym name'**
  String get gymPassName;

  /// No description provided for @gymPassDefaultName.
  ///
  /// In en, this message translates to:
  /// **'My gym'**
  String get gymPassDefaultName;

  /// No description provided for @gymPassCode.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get gymPassCode;

  /// No description provided for @gymPassFormat.
  ///
  /// In en, this message translates to:
  /// **'Code type'**
  String get gymPassFormat;

  /// No description provided for @gymPassInvalid.
  ///
  /// In en, this message translates to:
  /// **'That number doesn\'t fit this code type'**
  String get gymPassInvalid;

  /// No description provided for @gymPassShowHint.
  ///
  /// In en, this message translates to:
  /// **'Hold it to the reader. Brightness goes up on its own.'**
  String get gymPassShowHint;

  /// No description provided for @gymPassDeleted.
  ///
  /// In en, this message translates to:
  /// **'Pass deleted'**
  String get gymPassDeleted;

  /// No description provided for @gymPassEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit pass'**
  String get gymPassEdit;

  /// No description provided for @gymPassShow.
  ///
  /// In en, this message translates to:
  /// **'Show at the door'**
  String get gymPassShow;

  /// No description provided for @gymPassPrivate.
  ///
  /// In en, this message translates to:
  /// **'Stays on your phone and in your own backups.'**
  String get gymPassPrivate;

  /// No description provided for @gymPassColor.
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get gymPassColor;

  /// No description provided for @gymPassRescan.
  ///
  /// In en, this message translates to:
  /// **'Read the code again'**
  String get gymPassRescan;

  /// No description provided for @gymPassReading.
  ///
  /// In en, this message translates to:
  /// **'Reading the code…'**
  String get gymPassReading;

  /// No description provided for @gymPassSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Your gym card in your profile'**
  String get gymPassSettingHint;

  /// No description provided for @gymPassMember.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get gymPassMember;

  /// No description provided for @widgetHintActivity.
  ///
  /// In en, this message translates to:
  /// **'Your map of trained days'**
  String get widgetHintActivity;

  /// No description provided for @widgetHintStats.
  ///
  /// In en, this message translates to:
  /// **'Streak, total lifted and sessions this week'**
  String get widgetHintStats;

  /// No description provided for @widgetHintBody.
  ///
  /// In en, this message translates to:
  /// **'The muscles you have worked'**
  String get widgetHintBody;

  /// No description provided for @widgetHintToday.
  ///
  /// In en, this message translates to:
  /// **'At a glance: did you train today?'**
  String get widgetHintToday;

  /// No description provided for @widgetHintWeek.
  ///
  /// In en, this message translates to:
  /// **'Your week\'s plan, day by day'**
  String get widgetHintWeek;

  /// No description provided for @supportHintBug.
  ///
  /// In en, this message translates to:
  /// **'Tell me what broke, on GitHub'**
  String get supportHintBug;

  /// No description provided for @supportHintFeature.
  ///
  /// In en, this message translates to:
  /// **'Suggest an idea for the app'**
  String get supportHintFeature;

  /// No description provided for @supportHintStar.
  ///
  /// In en, this message translates to:
  /// **'Helps more people find it'**
  String get supportHintStar;

  /// No description provided for @supportHintCoffee.
  ///
  /// In en, this message translates to:
  /// **'Supports development. Free and with no ads'**
  String get supportHintCoffee;

  /// No description provided for @bodyweightNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add a note: how you feel, what you are trying… (optional)'**
  String get bodyweightNoteHint;

  /// No description provided for @exerciseUnitSwitch.
  ///
  /// In en, this message translates to:
  /// **'Use {unit} for this exercise'**
  String exerciseUnitSwitch(String unit);

  /// No description provided for @setCol.
  ///
  /// In en, this message translates to:
  /// **'#'**
  String get setCol;

  /// No description provided for @repsCol.
  ///
  /// In en, this message translates to:
  /// **'REPS'**
  String get repsCol;

  /// No description provided for @weightCol.
  ///
  /// In en, this message translates to:
  /// **'WEIGHT ({unit})'**
  String weightCol(String unit);

  /// No description provided for @repsTitle.
  ///
  /// In en, this message translates to:
  /// **'REPS'**
  String get repsTitle;

  /// No description provided for @weightTitle.
  ///
  /// In en, this message translates to:
  /// **'WEIGHT ({unit})'**
  String weightTitle(String unit);

  /// No description provided for @sessionComplete.
  ///
  /// In en, this message translates to:
  /// **'WORKOUT LOGGED'**
  String get sessionComplete;

  /// No description provided for @finishHeadlinePr.
  ///
  /// In en, this message translates to:
  /// **'New personal record'**
  String get finishHeadlinePr;

  /// No description provided for @finishHeadlineGoal.
  ///
  /// In en, this message translates to:
  /// **'Weekly goal reached'**
  String get finishHeadlineGoal;

  /// No description provided for @finishHeadlineStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak alive'**
  String get finishHeadlineStreak;

  /// No description provided for @finishHeadlineDefault.
  ///
  /// In en, this message translates to:
  /// **'Another one in the bank'**
  String get finishHeadlineDefault;

  /// No description provided for @finishBodyPr.
  ///
  /// In en, this message translates to:
  /// **'You lifted more than ever on {prs, plural, one{an exercise} other{{prs} exercises}}. It is in your records now.'**
  String finishBodyPr(int prs);

  /// No description provided for @finishBodyGoal.
  ///
  /// In en, this message translates to:
  /// **'You hit the sessions you set out to do this week.'**
  String get finishBodyGoal;

  /// No description provided for @finishBodyStreak.
  ///
  /// In en, this message translates to:
  /// **'{streak} days in a row. The hard part is not stopping.'**
  String finishBodyStreak(int streak);

  /// No description provided for @finishBodyDefault.
  ///
  /// In en, this message translates to:
  /// **'Logged and counted. Consistency is what moves the numbers.'**
  String get finishBodyDefault;

  /// No description provided for @vsLastTime.
  ///
  /// In en, this message translates to:
  /// **'VS LAST TIME'**
  String get vsLastTime;

  /// No description provided for @firstTime.
  ///
  /// In en, this message translates to:
  /// **'First time you did this workout'**
  String get firstTime;

  /// No description provided for @prCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} new record} other{{n} new records}}'**
  String prCount(int n);

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'DURATION'**
  String get duration;

  /// No description provided for @setsCaps.
  ///
  /// In en, this message translates to:
  /// **'SETS'**
  String get setsCaps;

  /// No description provided for @exerciseXofY.
  ///
  /// In en, this message translates to:
  /// **'EXERCISE {i} OF {n}'**
  String exerciseXofY(int i, int n);

  /// No description provided for @decrease.
  ///
  /// In en, this message translates to:
  /// **'Decrease'**
  String get decrease;

  /// No description provided for @increase.
  ///
  /// In en, this message translates to:
  /// **'Increase'**
  String get increase;

  /// No description provided for @markSet.
  ///
  /// In en, this message translates to:
  /// **'Mark set {n} as done'**
  String markSet(int n);

  /// No description provided for @pauseWorkout.
  ///
  /// In en, this message translates to:
  /// **'Pause workout'**
  String get pauseWorkout;

  /// No description provided for @resumeWorkout.
  ///
  /// In en, this message translates to:
  /// **'Resume workout'**
  String get resumeWorkout;

  /// No description provided for @discardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard workout?'**
  String get discardTitle;

  /// No description provided for @discardBody.
  ///
  /// In en, this message translates to:
  /// **'Your sets from this session will be lost.'**
  String get discardBody;

  /// No description provided for @keepTraining.
  ///
  /// In en, this message translates to:
  /// **'Keep training'**
  String get keepTraining;

  /// No description provided for @prevExercise.
  ///
  /// In en, this message translates to:
  /// **'Previous exercise'**
  String get prevExercise;

  /// No description provided for @finishAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Save all sets as done?'**
  String get finishAskTitle;

  /// No description provided for @finishAskSome.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} set has numbers but no tick.} other{{n} sets have numbers but no tick.}}'**
  String finishAskSome(int n);

  /// No description provided for @finishAskNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing is ticked yet, so nothing would be saved.'**
  String get finishAskNone;

  /// No description provided for @finishAskAll.
  ///
  /// In en, this message translates to:
  /// **'Save all as done'**
  String get finishAskAll;

  /// No description provided for @finishAskTicked.
  ///
  /// In en, this message translates to:
  /// **'Only the ticked ones'**
  String get finishAskTicked;

  /// No description provided for @finishAskLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave without saving'**
  String get finishAskLeave;

  /// No description provided for @finishShort.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finishShort;

  /// No description provided for @allSetsDone.
  ///
  /// In en, this message translates to:
  /// **'All sets done'**
  String get allSetsDone;

  /// No description provided for @nothingSavedTag.
  ///
  /// In en, this message translates to:
  /// **'NOT SAVED'**
  String get nothingSavedTag;

  /// No description provided for @nothingSavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing ticked, nothing saved'**
  String get nothingSavedTitle;

  /// No description provided for @nothingSavedBody.
  ///
  /// In en, this message translates to:
  /// **'Go back, tick the sets you did, and finish again.'**
  String get nothingSavedBody;

  /// No description provided for @keepsRunning.
  ///
  /// In en, this message translates to:
  /// **'Your workout keeps running'**
  String get keepsRunning;

  /// No description provided for @keepsPlace.
  ///
  /// In en, this message translates to:
  /// **'Your workout is waiting for you'**
  String get keepsPlace;

  /// No description provided for @keepsRunningSub.
  ///
  /// In en, this message translates to:
  /// **'Tap the bar below to go back.'**
  String get keepsRunningSub;

  /// No description provided for @workoutMenu.
  ///
  /// In en, this message translates to:
  /// **'Workout menu'**
  String get workoutMenu;

  /// No description provided for @discardWorkout.
  ///
  /// In en, this message translates to:
  /// **'Discard workout'**
  String get discardWorkout;

  /// No description provided for @howToDoIt.
  ///
  /// In en, this message translates to:
  /// **'How to do it'**
  String get howToDoIt;

  /// No description provided for @firstTimeLight.
  ///
  /// In en, this message translates to:
  /// **'Never done this? Start light. The last 2 reps should feel like work, not a fight.'**
  String get firstTimeLight;

  /// No description provided for @firstTimeBar.
  ///
  /// In en, this message translates to:
  /// **'This is the empty bar. A lighter bar or dumbbells are fine too.'**
  String get firstTimeBar;

  /// No description provided for @barAlready.
  ///
  /// In en, this message translates to:
  /// **'The empty bar already weighs {weight}. A lighter bar or dumbbells are fine too.'**
  String barAlready(String weight);

  /// No description provided for @liftedSoFar.
  ///
  /// In en, this message translates to:
  /// **'{w} so far'**
  String liftedSoFar(String w);

  /// No description provided for @totalLifted.
  ///
  /// In en, this message translates to:
  /// **'TOTAL LIFTED'**
  String get totalLifted;

  /// No description provided for @setMoreKinds.
  ///
  /// In en, this message translates to:
  /// **'More kinds'**
  String get setMoreKinds;

  /// No description provided for @setNumber.
  ///
  /// In en, this message translates to:
  /// **'Set {n}'**
  String setNumber(int n);

  /// No description provided for @setCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy set'**
  String get setCopy;

  /// No description provided for @trainedTitle.
  ///
  /// In en, this message translates to:
  /// **'Have you trained with weights before?'**
  String get trainedTitle;

  /// No description provided for @trainedSub.
  ///
  /// In en, this message translates to:
  /// **'We ask once, to pick the right start for you.'**
  String get trainedSub;

  /// No description provided for @trainedNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get trainedNever;

  /// No description provided for @trainedNeverSub.
  ///
  /// In en, this message translates to:
  /// **'Start with a few easy moves'**
  String get trainedNeverSub;

  /// No description provided for @trainedBit.
  ///
  /// In en, this message translates to:
  /// **'A bit'**
  String get trainedBit;

  /// No description provided for @trainedBitSub.
  ///
  /// In en, this message translates to:
  /// **'I know some of the moves'**
  String get trainedBitSub;

  /// No description provided for @trainedRegular.
  ///
  /// In en, this message translates to:
  /// **'Regularly'**
  String get trainedRegular;

  /// No description provided for @trainedRegularSub.
  ///
  /// In en, this message translates to:
  /// **'I know my way around a gym'**
  String get trainedRegularSub;

  /// No description provided for @firstPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Your first workouts'**
  String get firstPlanTitle;

  /// No description provided for @firstPlanBody.
  ///
  /// In en, this message translates to:
  /// **'{n} easy moves for the whole body. You need no equipment. Go slowly and rest as long as you like.'**
  String firstPlanBody(int n);

  /// No description provided for @firstPlanDone.
  ///
  /// In en, this message translates to:
  /// **'Workout {n} of 3 to get started'**
  String firstPlanDone(int n);

  /// No description provided for @firstPlanNormal.
  ///
  /// In en, this message translates to:
  /// **'Show the normal suggestions'**
  String get firstPlanNormal;

  /// No description provided for @medalToast.
  ///
  /// In en, this message translates to:
  /// **'New medal'**
  String get medalToast;

  /// No description provided for @medalToastMany.
  ///
  /// In en, this message translates to:
  /// **'{n} new medals'**
  String medalToastMany(int n);

  /// No description provided for @medalToastSee.
  ///
  /// In en, this message translates to:
  /// **'See'**
  String get medalToastSee;

  /// No description provided for @bestLiftWhat.
  ///
  /// In en, this message translates to:
  /// **'The most you could probably lift one time (also called 1RM), worked out from your sets.'**
  String get bestLiftWhat;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @notifRestChannel.
  ///
  /// In en, this message translates to:
  /// **'Rest timer'**
  String get notifRestChannel;

  /// No description provided for @notifRestChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'Tells you when your rest between sets is over'**
  String get notifRestChannelWhy;

  /// No description provided for @notifAlertChannel.
  ///
  /// In en, this message translates to:
  /// **'Rest timer (alert)'**
  String get notifAlertChannel;

  /// No description provided for @notifAlertChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'Shows a banner the moment your rest is over'**
  String get notifAlertChannelWhy;

  /// No description provided for @restOverTitle.
  ///
  /// In en, this message translates to:
  /// **'Rest over'**
  String get restOverTitle;

  /// No description provided for @restOverBody.
  ///
  /// In en, this message translates to:
  /// **'Back to it, next set is waiting.'**
  String get restOverBody;

  /// No description provided for @allTimeSessions.
  ///
  /// In en, this message translates to:
  /// **'SESSIONS'**
  String get allTimeSessions;

  /// No description provided for @allTimeTime.
  ///
  /// In en, this message translates to:
  /// **'TIME'**
  String get allTimeTime;

  /// No description provided for @allTimeSets.
  ///
  /// In en, this message translates to:
  /// **'SETS'**
  String get allTimeSets;

  /// No description provided for @consistency.
  ///
  /// In en, this message translates to:
  /// **'CONSISTENCY'**
  String get consistency;

  /// No description provided for @sessionsLogged.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} session logged} other{{n} sessions logged}}'**
  String sessionsLogged(int n);

  /// No description provided for @streakDays.
  ///
  /// In en, this message translates to:
  /// **'{n}-day streak'**
  String streakDays(int n);

  /// No description provided for @bodyweight.
  ///
  /// In en, this message translates to:
  /// **'BODYWEIGHT'**
  String get bodyweight;

  /// No description provided for @logBodyweight.
  ///
  /// In en, this message translates to:
  /// **'LOG BODYWEIGHT'**
  String get logBodyweight;

  /// No description provided for @trackWeight.
  ///
  /// In en, this message translates to:
  /// **'Track your weight over time'**
  String get trackWeight;

  /// No description provided for @muscleMap.
  ///
  /// In en, this message translates to:
  /// **'MUSCLE MAP'**
  String get muscleMap;

  /// No description provided for @bodyMap.
  ///
  /// In en, this message translates to:
  /// **'Body Map'**
  String get bodyMap;

  /// No description provided for @days7.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get days7;

  /// No description provided for @days30.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get days30;

  /// No description provided for @days90.
  ///
  /// In en, this message translates to:
  /// **'90 days'**
  String get days90;

  /// No description provided for @days365.
  ///
  /// In en, this message translates to:
  /// **'1 year'**
  String get days365;

  /// No description provided for @daysAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get daysAll;

  /// No description provided for @weeklyAvgTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly average'**
  String get weeklyAvgTitle;

  /// No description provided for @weekOfDate.
  ///
  /// In en, this message translates to:
  /// **'Week of {date}'**
  String weekOfDate(String date);

  /// No description provided for @weightChangeRange.
  ///
  /// In en, this message translates to:
  /// **'{change} in this period'**
  String weightChangeRange(String change);

  /// No description provided for @heatLow.
  ///
  /// In en, this message translates to:
  /// **'Untouched'**
  String get heatLow;

  /// No description provided for @heatHigh.
  ///
  /// In en, this message translates to:
  /// **'Most'**
  String get heatHigh;

  /// No description provided for @muscleMapEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log a session and your body starts lighting up here.'**
  String get muscleMapEmpty;

  /// No description provided for @muscleSeeExercises.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get muscleSeeExercises;

  /// No description provided for @muscleMapHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a muscle to see what it got.'**
  String get muscleMapHint;

  /// No description provided for @muscleMapBehind.
  ///
  /// In en, this message translates to:
  /// **'Next idea: a few sets for {names}'**
  String muscleMapBehind(String names);

  /// No description provided for @ofTarget.
  ///
  /// In en, this message translates to:
  /// **'{pct}% of target'**
  String ofTarget(int pct);

  /// No description provided for @muscleSplit.
  ///
  /// In en, this message translates to:
  /// **'MUSCLE SPLIT'**
  String get muscleSplit;

  /// No description provided for @personalRecords.
  ///
  /// In en, this message translates to:
  /// **'PERSONAL RECORDS'**
  String get personalRecords;

  /// No description provided for @strength1rm.
  ///
  /// In en, this message translates to:
  /// **'BEST SINGLE LIFT (ESTIMATE)'**
  String get strength1rm;

  /// No description provided for @strengthEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log an exercise twice and its strength curve shows up here.'**
  String get strengthEmpty;

  /// No description provided for @oneRmEst.
  ///
  /// In en, this message translates to:
  /// **'Best single lift (estimate) {w}'**
  String oneRmEst(String w);

  /// No description provided for @restDayShort.
  ///
  /// In en, this message translates to:
  /// **'Rest day'**
  String get restDayShort;

  /// No description provided for @restDay.
  ///
  /// In en, this message translates to:
  /// **'Rest day, nothing logged.'**
  String get restDay;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteEntry.
  ///
  /// In en, this message translates to:
  /// **'Delete this entry?'**
  String get deleteEntry;

  /// No description provided for @deleteEntryBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will be removed from this day, and from your records and charts.'**
  String deleteEntryBody(String name);

  /// No description provided for @bodyweightHistory.
  ///
  /// In en, this message translates to:
  /// **'HISTORY'**
  String get bodyweightHistory;

  /// No description provided for @exercisesCaps.
  ///
  /// In en, this message translates to:
  /// **'EXERCISES'**
  String get exercisesCaps;

  /// No description provided for @timeCaps.
  ///
  /// In en, this message translates to:
  /// **'TIME'**
  String get timeCaps;

  /// No description provided for @libraryCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} exercise in your library} other{{n} exercises in your library}}'**
  String libraryCount(int n);

  /// No description provided for @searchExercises.
  ///
  /// In en, this message translates to:
  /// **'Search exercises'**
  String get searchExercises;

  /// No description provided for @muscleFilter.
  ///
  /// In en, this message translates to:
  /// **'MUSCLE'**
  String get muscleFilter;

  /// No description provided for @levelFilter.
  ///
  /// In en, this message translates to:
  /// **'LEVEL'**
  String get levelFilter;

  /// No description provided for @kindLabel.
  ///
  /// In en, this message translates to:
  /// **'TYPE'**
  String get kindLabel;

  /// No description provided for @kindStrength.
  ///
  /// In en, this message translates to:
  /// **'Strength'**
  String get kindStrength;

  /// No description provided for @kindCalisthenics.
  ///
  /// In en, this message translates to:
  /// **'Calisthenics'**
  String get kindCalisthenics;

  /// No description provided for @kindCardio.
  ///
  /// In en, this message translates to:
  /// **'Cardio'**
  String get kindCardio;

  /// No description provided for @kindStretch.
  ///
  /// In en, this message translates to:
  /// **'Stretching'**
  String get kindStretch;

  /// No description provided for @newExercise.
  ///
  /// In en, this message translates to:
  /// **'NEW EXERCISE'**
  String get newExercise;

  /// No description provided for @exerciseName.
  ///
  /// In en, this message translates to:
  /// **'Exercise name'**
  String get exerciseName;

  /// No description provided for @equipmentLabel.
  ///
  /// In en, this message translates to:
  /// **'EQUIPMENT'**
  String get equipmentLabel;

  /// No description provided for @addExercise.
  ///
  /// In en, this message translates to:
  /// **'ADD EXERCISE'**
  String get addExercise;

  /// No description provided for @advanced.
  ///
  /// In en, this message translates to:
  /// **'ADVANCED'**
  String get advanced;

  /// No description provided for @demoMedia.
  ///
  /// In en, this message translates to:
  /// **'DEMO'**
  String get demoMedia;

  /// No description provided for @addMedia.
  ///
  /// In en, this message translates to:
  /// **'Add media'**
  String get addMedia;

  /// No description provided for @mediaHint.
  ///
  /// In en, this message translates to:
  /// **'Image, GIF or video'**
  String get mediaHint;

  /// No description provided for @changeMedia.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get changeMedia;

  /// No description provided for @videoSelected.
  ///
  /// In en, this message translates to:
  /// **'Video selected'**
  String get videoSelected;

  /// No description provided for @favouritesOnly.
  ///
  /// In en, this message translates to:
  /// **'Favourites'**
  String get favouritesOnly;

  /// No description provided for @noFavouritesYet.
  ///
  /// In en, this message translates to:
  /// **'No favourites yet'**
  String get noFavouritesYet;

  /// No description provided for @noFavouritesHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the star on an exercise to keep it here.'**
  String get noFavouritesHint;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get clearFilters;

  /// No description provided for @quickAddAmount.
  ///
  /// In en, this message translates to:
  /// **'How much you had'**
  String get quickAddAmount;

  /// No description provided for @homeCardsTitle.
  ///
  /// In en, this message translates to:
  /// **'Home cards'**
  String get homeCardsTitle;

  /// No description provided for @homeCardsHint.
  ///
  /// In en, this message translates to:
  /// **'What you switch on shows up in Home'**
  String get homeCardsHint;

  /// No description provided for @homeCardFocus.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get homeCardFocus;

  /// No description provided for @homeCardSteps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get homeCardSteps;

  /// No description provided for @homeCardWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get homeCardWeek;

  /// No description provided for @homeCardRoutines.
  ///
  /// In en, this message translates to:
  /// **'Routines'**
  String get homeCardRoutines;

  /// No description provided for @homeCardRecommended.
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get homeCardRecommended;

  /// No description provided for @textSizeSetting.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get textSizeSetting;

  /// No description provided for @textSizeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get textSizeSmall;

  /// No description provided for @textSizeNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get textSizeNormal;

  /// No description provided for @textSizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get textSizeLarge;

  /// No description provided for @textSizeHint.
  ///
  /// In en, this message translates to:
  /// **'On top of your phone\'s text size'**
  String get textSizeHint;

  /// No description provided for @calmMotionSetting.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get calmMotionSetting;

  /// No description provided for @calmMotionHint.
  ///
  /// In en, this message translates to:
  /// **'Screens appear without sliding in'**
  String get calmMotionHint;

  /// No description provided for @dishArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get dishArchive;

  /// No description provided for @dishUnarchive.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get dishUnarchive;

  /// No description provided for @dishArchivedToast.
  ///
  /// In en, this message translates to:
  /// **'Dish archived'**
  String get dishArchivedToast;

  /// No description provided for @filterShowLabel.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get filterShowLabel;

  /// No description provided for @noExercisesFound.
  ///
  /// In en, this message translates to:
  /// **'No exercises found'**
  String get noExercisesFound;

  /// No description provided for @noExercisesHint.
  ///
  /// In en, this message translates to:
  /// **'Try a different search or clear your filters.'**
  String get noExercisesHint;

  /// No description provided for @personalRecord.
  ///
  /// In en, this message translates to:
  /// **'PERSONAL RECORD'**
  String get personalRecord;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'HISTORY'**
  String get history;

  /// No description provided for @noHistory.
  ///
  /// In en, this message translates to:
  /// **'No sessions logged yet. Train this exercise to build history.'**
  String get noHistory;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'NOTES'**
  String get notes;

  /// No description provided for @notePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Cues, setup, how it felt…'**
  String get notePlaceholder;

  /// No description provided for @notHere.
  ///
  /// In en, this message translates to:
  /// **'No {gear} at {place}'**
  String notHere(String gear, String place);

  /// No description provided for @notHereWhy.
  ///
  /// In en, this message translates to:
  /// **'Swap it for something you can actually load today.'**
  String get notHereWhy;

  /// No description provided for @altHere.
  ///
  /// In en, this message translates to:
  /// **'WHAT YOU CAN DO HERE'**
  String get altHere;

  /// No description provided for @places.
  ///
  /// In en, this message translates to:
  /// **'MY PLACES'**
  String get places;

  /// No description provided for @placesHint.
  ///
  /// In en, this message translates to:
  /// **'Say what you have in each place and the library only shows what you can actually do there.'**
  String get placesHint;

  /// No description provided for @placeAll.
  ///
  /// In en, this message translates to:
  /// **'Anywhere'**
  String get placeAll;

  /// No description provided for @placeNew.
  ///
  /// In en, this message translates to:
  /// **'New place'**
  String get placeNew;

  /// No description provided for @placeNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Home, gym, the park…'**
  String get placeNamePlaceholder;

  /// No description provided for @placeGearLabel.
  ///
  /// In en, this message translates to:
  /// **'WHAT IS THERE'**
  String get placeGearLabel;

  /// No description provided for @placeExercises.
  ///
  /// In en, this message translates to:
  /// **'{n} exercises here'**
  String placeExercises(int n);

  /// No description provided for @placeEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Train wherever you are'**
  String get placeEmptyTitle;

  /// No description provided for @placeEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'A place is a list of the kit you have there. Pick one to start and edit it later.'**
  String get placeEmptyBody;

  /// No description provided for @placeDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete place'**
  String get placeDeleteTitle;

  /// No description provided for @placeDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Only the place goes. Your exercises and sessions stay.'**
  String get placeDeleteBody;

  /// No description provided for @placeGym.
  ///
  /// In en, this message translates to:
  /// **'Gym'**
  String get placeGym;

  /// No description provided for @placeHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get placeHome;

  /// No description provided for @placeOutdoors.
  ///
  /// In en, this message translates to:
  /// **'Outdoors'**
  String get placeOutdoors;

  /// No description provided for @placeFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'PLACE'**
  String get placeFilterLabel;

  /// No description provided for @noGearOnly.
  ///
  /// In en, this message translates to:
  /// **'No kit'**
  String get noGearOnly;

  /// No description provided for @placeActive.
  ///
  /// In en, this message translates to:
  /// **'Training at {name}'**
  String placeActive(String name);

  /// No description provided for @journal.
  ///
  /// In en, this message translates to:
  /// **'JOURNAL'**
  String get journal;

  /// No description provided for @noteCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{No notes} one{1 note} other{{n} notes}}'**
  String noteCount(int n);

  /// No description provided for @noteKindNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get noteKindNote;

  /// No description provided for @noteKindPlan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get noteKindPlan;

  /// No description provided for @noteKindDone.
  ///
  /// In en, this message translates to:
  /// **'Win'**
  String get noteKindDone;

  /// No description provided for @noteKindPain.
  ///
  /// In en, this message translates to:
  /// **'Niggle'**
  String get noteKindPain;

  /// No description provided for @noteFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get noteFilterAll;

  /// No description provided for @newNote.
  ///
  /// In en, this message translates to:
  /// **'New note'**
  String get newNote;

  /// No description provided for @editNote.
  ///
  /// In en, this message translates to:
  /// **'Edit note'**
  String get editNote;

  /// No description provided for @addNote.
  ///
  /// In en, this message translates to:
  /// **'ADD NOTE'**
  String get addNote;

  /// No description provided for @noteEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing written down yet'**
  String get noteEmptyTitle;

  /// No description provided for @noteEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Cues, plans for next time, how a session felt. With photos or video if you want.'**
  String get noteEmptyBody;

  /// No description provided for @noteNoneForExercise.
  ///
  /// In en, this message translates to:
  /// **'No notes on this exercise yet.'**
  String get noteNoneForExercise;

  /// No description provided for @noteKindLabel.
  ///
  /// In en, this message translates to:
  /// **'TYPE'**
  String get noteKindLabel;

  /// No description provided for @noteTextLabel.
  ///
  /// In en, this message translates to:
  /// **'NOTE'**
  String get noteTextLabel;

  /// No description provided for @noteDateLabel.
  ///
  /// In en, this message translates to:
  /// **'DATE'**
  String get noteDateLabel;

  /// No description provided for @noteExerciseLabel.
  ///
  /// In en, this message translates to:
  /// **'EXERCISE'**
  String get noteExerciseLabel;

  /// No description provided for @noteMediaLabel.
  ///
  /// In en, this message translates to:
  /// **'PHOTOS & VIDEO'**
  String get noteMediaLabel;

  /// No description provided for @noteGeneral.
  ///
  /// In en, this message translates to:
  /// **'No exercise'**
  String get noteGeneral;

  /// No description provided for @noteAttach.
  ///
  /// In en, this message translates to:
  /// **'Attach'**
  String get noteAttach;

  /// No description provided for @noteRemoveMedia.
  ///
  /// In en, this message translates to:
  /// **'Remove attachment'**
  String get noteRemoveMedia;

  /// No description provided for @deleteNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete note'**
  String get deleteNoteTitle;

  /// No description provided for @deleteNoteBody.
  ///
  /// In en, this message translates to:
  /// **'The note and anything attached to it go for good.'**
  String get deleteNoteBody;

  /// No description provided for @noteToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get noteToday;

  /// No description provided for @noteYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get noteYesterday;

  /// No description provided for @noteAllNotes.
  ///
  /// In en, this message translates to:
  /// **'All notes'**
  String get noteAllNotes;

  /// No description provided for @noteCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get noteCalendar;

  /// No description provided for @noteNoneOnDay.
  ///
  /// In en, this message translates to:
  /// **'Nothing written on this day'**
  String get noteNoneOnDay;

  /// No description provided for @noteAddOnDay.
  ///
  /// In en, this message translates to:
  /// **'Note on this day'**
  String get noteAddOnDay;

  /// No description provided for @notePrevMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get notePrevMonth;

  /// No description provided for @noteNextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get noteNextMonth;

  /// No description provided for @noteMonthCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{No notes this month} one{1 note this month} other{{n} notes this month}}'**
  String noteMonthCount(int n);

  /// No description provided for @measures.
  ///
  /// In en, this message translates to:
  /// **'MEASUREMENTS'**
  String get measures;

  /// No description provided for @measuresHint.
  ///
  /// In en, this message translates to:
  /// **'Neck to calf: watch your body change, not just the bar.'**
  String get measuresHint;

  /// No description provided for @measureCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{Nothing logged} one{1 reading} other{{n} readings}}'**
  String measureCount(int n);

  /// No description provided for @measureNoneYet.
  ///
  /// In en, this message translates to:
  /// **'Not logged yet'**
  String get measureNoneYet;

  /// No description provided for @measureHistory.
  ///
  /// In en, this message translates to:
  /// **'HISTORY'**
  String get measureHistory;

  /// No description provided for @measureNeck.
  ///
  /// In en, this message translates to:
  /// **'Neck'**
  String get measureNeck;

  /// No description provided for @measureShoulders.
  ///
  /// In en, this message translates to:
  /// **'Shoulders'**
  String get measureShoulders;

  /// No description provided for @measureChest.
  ///
  /// In en, this message translates to:
  /// **'Chest'**
  String get measureChest;

  /// No description provided for @measureArm.
  ///
  /// In en, this message translates to:
  /// **'Arm'**
  String get measureArm;

  /// No description provided for @measureForearm.
  ///
  /// In en, this message translates to:
  /// **'Forearm'**
  String get measureForearm;

  /// No description provided for @measureWaist.
  ///
  /// In en, this message translates to:
  /// **'Waist'**
  String get measureWaist;

  /// No description provided for @measureHips.
  ///
  /// In en, this message translates to:
  /// **'Hips'**
  String get measureHips;

  /// No description provided for @measureThigh.
  ///
  /// In en, this message translates to:
  /// **'Thigh'**
  String get measureThigh;

  /// No description provided for @measureCalf.
  ///
  /// In en, this message translates to:
  /// **'Calf'**
  String get measureCalf;

  /// No description provided for @measureBodyfat.
  ///
  /// In en, this message translates to:
  /// **'Body fat'**
  String get measureBodyfat;

  /// No description provided for @timeline.
  ///
  /// In en, this message translates to:
  /// **'TIMELINE'**
  String get timeline;

  /// No description provided for @hidePhotos.
  ///
  /// In en, this message translates to:
  /// **'Hide photos'**
  String get hidePhotos;

  /// No description provided for @showPhotos.
  ///
  /// In en, this message translates to:
  /// **'Show photos'**
  String get showPhotos;

  /// No description provided for @timelineHint.
  ///
  /// In en, this message translates to:
  /// **'Same pose, same spot, same light. In a year you will not believe it.'**
  String get timelineHint;

  /// No description provided for @timelineEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your first photo starts the clock'**
  String get timelineEmptyTitle;

  /// No description provided for @photoCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{No photos} one{1 photo} other{{n} photos}}'**
  String photoCount(int n);

  /// No description provided for @poseFront.
  ///
  /// In en, this message translates to:
  /// **'Front'**
  String get poseFront;

  /// No description provided for @poseSide.
  ///
  /// In en, this message translates to:
  /// **'Side'**
  String get poseSide;

  /// No description provided for @poseBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get poseBack;

  /// No description provided for @photoEvery.
  ///
  /// In en, this message translates to:
  /// **'REMIND ME'**
  String get photoEvery;

  /// No description provided for @photoEveryDays.
  ///
  /// In en, this message translates to:
  /// **'Every {n} days'**
  String photoEveryDays(int n);

  /// No description provided for @photoEveryOff.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get photoEveryOff;

  /// No description provided for @timelineEvery.
  ///
  /// In en, this message translates to:
  /// **'GROUP EVERY'**
  String get timelineEvery;

  /// No description provided for @custom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// No description provided for @photoNextIn.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Next photo tomorrow} other{Next photo in {n} days}}'**
  String photoNextIn(int n);

  /// No description provided for @photoDueNow.
  ///
  /// In en, this message translates to:
  /// **'Photo due: grab it today'**
  String get photoDueNow;

  /// No description provided for @addTodayPhotos.
  ///
  /// In en, this message translates to:
  /// **'ADD TODAY\'S PHOTOS'**
  String get addTodayPhotos;

  /// No description provided for @posePhoto.
  ///
  /// In en, this message translates to:
  /// **'{pose} photo'**
  String posePhoto(String pose);

  /// No description provided for @compare.
  ///
  /// In en, this message translates to:
  /// **'COMPARE'**
  String get compare;

  /// No description provided for @compareNeedTwo.
  ///
  /// In en, this message translates to:
  /// **'Your next photo will show the before and after here.'**
  String get compareNeedTwo;

  /// No description provided for @dayNumber.
  ///
  /// In en, this message translates to:
  /// **'Day {n}'**
  String dayNumber(int n);

  /// No description provided for @daysApart.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{Same day} one{1 day apart} other{{n} days apart}}'**
  String daysApart(int n);

  /// No description provided for @deleteEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this day'**
  String get deleteEntryTitle;

  /// No description provided for @deleteDayBody.
  ///
  /// In en, this message translates to:
  /// **'Its photos go with it, for good.'**
  String get deleteDayBody;

  /// No description provided for @timelinePhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get timelinePhotos;

  /// No description provided for @timelineBody.
  ///
  /// In en, this message translates to:
  /// **'Muscle map'**
  String get timelineBody;

  /// No description provided for @timelineBodyEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log a session and your muscle map starts filling in here, no photos needed.'**
  String get timelineBodyEmpty;

  /// No description provided for @timelineBodyHint.
  ///
  /// In en, this message translates to:
  /// **'Built from your own sets, nothing to upload.'**
  String get timelineBodyHint;

  /// No description provided for @timelineWindow.
  ///
  /// In en, this message translates to:
  /// **'{from} – {to}'**
  String timelineWindow(String from, String to);

  /// No description provided for @sessionCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{No sessions} one{1 session} other{{n} sessions}}'**
  String sessionCount(int n);

  /// No description provided for @notifPhotoChannel.
  ///
  /// In en, this message translates to:
  /// **'Progress photos'**
  String get notifPhotoChannel;

  /// No description provided for @notifPhotoChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'A nudge when your next progress photo is due.'**
  String get notifPhotoChannelWhy;

  /// No description provided for @notifPhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Time for your progress photo'**
  String get notifPhotoTitle;

  /// No description provided for @notifPhotoBody.
  ///
  /// In en, this message translates to:
  /// **'{n} days since the last one. Same pose, same light.'**
  String notifPhotoBody(int n);

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'SHARE'**
  String get share;

  /// No description provided for @sharePick.
  ///
  /// In en, this message translates to:
  /// **'What do you want to show?'**
  String get sharePick;

  /// No description provided for @shareStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak and consistency'**
  String get shareStreak;

  /// No description provided for @shareBody.
  ///
  /// In en, this message translates to:
  /// **'Muscles worked'**
  String get shareBody;

  /// No description provided for @shareCompare.
  ///
  /// In en, this message translates to:
  /// **'Before and after'**
  String get shareCompare;

  /// No description provided for @shareHint.
  ///
  /// In en, this message translates to:
  /// **'The card is built on your phone. Nothing leaves until you pick where it goes.'**
  String get shareHint;

  /// No description provided for @shareFailed.
  ///
  /// In en, this message translates to:
  /// **'The card could not be built'**
  String get shareFailed;

  /// No description provided for @shareWeekOf.
  ///
  /// In en, this message translates to:
  /// **'LAST 7 DAYS'**
  String get shareWeekOf;

  /// No description provided for @shareStreakLabel.
  ///
  /// In en, this message translates to:
  /// **'DAY STREAK'**
  String get shareStreakLabel;

  /// No description provided for @shareSessionsLabel.
  ///
  /// In en, this message translates to:
  /// **'SESSIONS'**
  String get shareSessionsLabel;

  /// No description provided for @shareVolumeLabel.
  ///
  /// In en, this message translates to:
  /// **'TOTAL LIFTED'**
  String get shareVolumeLabel;

  /// No description provided for @restForExercise.
  ///
  /// In en, this message translates to:
  /// **'REST FOR THIS EXERCISE'**
  String get restForExercise;

  /// No description provided for @restUsingDefault.
  ///
  /// In en, this message translates to:
  /// **'Using your default'**
  String get restUsingDefault;

  /// No description provided for @restCustom.
  ///
  /// In en, this message translates to:
  /// **'Only for this one'**
  String get restCustom;

  /// No description provided for @setType.
  ///
  /// In en, this message translates to:
  /// **'SET TYPE'**
  String get setType;

  /// No description provided for @setTypeNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal set'**
  String get setTypeNormal;

  /// No description provided for @setTypeWarmup.
  ///
  /// In en, this message translates to:
  /// **'Warm-up'**
  String get setTypeWarmup;

  /// No description provided for @setTypeDrop.
  ///
  /// In en, this message translates to:
  /// **'Drop set'**
  String get setTypeDrop;

  /// No description provided for @setTypeFailure.
  ///
  /// In en, this message translates to:
  /// **'To failure'**
  String get setTypeFailure;

  /// No description provided for @addWarmup.
  ///
  /// In en, this message translates to:
  /// **'WARM-UP'**
  String get addWarmup;

  /// No description provided for @platesPerSide.
  ///
  /// In en, this message translates to:
  /// **'Per side: {plates}'**
  String platesPerSide(String plates);

  /// No description provided for @howTo.
  ///
  /// In en, this message translates to:
  /// **'HOW TO'**
  String get howTo;

  /// No description provided for @similar.
  ///
  /// In en, this message translates to:
  /// **'SIMILAR'**
  String get similar;

  /// No description provided for @primaryLabel.
  ///
  /// In en, this message translates to:
  /// **'PRIMARY'**
  String get primaryLabel;

  /// No description provided for @secondaryLabel.
  ///
  /// In en, this message translates to:
  /// **'SECONDARY'**
  String get secondaryLabel;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @setCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} set} other{{n} sets}}'**
  String setCount(int n);

  /// No description provided for @volumeSuffix.
  ///
  /// In en, this message translates to:
  /// **'{v} lifted'**
  String volumeSuffix(String v);

  /// No description provided for @weeklyPlan.
  ///
  /// In en, this message translates to:
  /// **'MY WEEK'**
  String get weeklyPlan;

  /// No description provided for @yourRoutines.
  ///
  /// In en, this message translates to:
  /// **'YOUR ROUTINES'**
  String get yourRoutines;

  /// No description provided for @noRoutines.
  ///
  /// In en, this message translates to:
  /// **'No routines yet. Create one and add your exercises.'**
  String get noRoutines;

  /// No description provided for @newRoutine.
  ///
  /// In en, this message translates to:
  /// **'NEW ROUTINE'**
  String get newRoutine;

  /// No description provided for @routineName.
  ///
  /// In en, this message translates to:
  /// **'Routine name'**
  String get routineName;

  /// No description provided for @schedule.
  ///
  /// In en, this message translates to:
  /// **'SCHEDULE'**
  String get schedule;

  /// No description provided for @addFromList.
  ///
  /// In en, this message translates to:
  /// **'Add exercises from the list below.'**
  String get addFromList;

  /// No description provided for @addExercises.
  ///
  /// In en, this message translates to:
  /// **'Add exercises'**
  String get addExercises;

  /// No description provided for @deleteRoutine.
  ///
  /// In en, this message translates to:
  /// **'Delete this routine?'**
  String get deleteRoutine;

  /// No description provided for @exercisesWithCount.
  ///
  /// In en, this message translates to:
  /// **'EXERCISES · {n}'**
  String exercisesWithCount(int n);

  /// No description provided for @setDay.
  ///
  /// In en, this message translates to:
  /// **'SET {day}'**
  String setDay(String day);

  /// No description provided for @newRoutineName.
  ///
  /// In en, this message translates to:
  /// **'New routine'**
  String get newRoutineName;

  /// No description provided for @dragToReorder.
  ///
  /// In en, this message translates to:
  /// **'Drag the dotted handle to reorder, this is the order you train in.'**
  String get dragToReorder;

  /// No description provided for @reorderHandle.
  ///
  /// In en, this message translates to:
  /// **'Reorder {name}'**
  String reorderHandle(String name);

  /// No description provided for @removeFromRoutine.
  ///
  /// In en, this message translates to:
  /// **'Remove from routine'**
  String get removeFromRoutine;

  /// No description provided for @dropExercise.
  ///
  /// In en, this message translates to:
  /// **'Remove this exercise?'**
  String get dropExercise;

  /// No description provided for @dropExerciseBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" leaves this workout. Nothing logged is lost.'**
  String dropExerciseBody(String name);

  /// No description provided for @drop.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get drop;

  /// No description provided for @resetData.
  ///
  /// In en, this message translates to:
  /// **'Delete all my data'**
  String get resetData;

  /// No description provided for @resetTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete everything?'**
  String get resetTitle;

  /// No description provided for @resetBody.
  ///
  /// In en, this message translates to:
  /// **'All of it is deleted: workouts, food, sleep, mood, weight, notes, photos and your profile. This cannot be undone, so save a backup first if you might want it.'**
  String get resetBody;

  /// No description provided for @resetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get resetConfirm;

  /// No description provided for @resetDone.
  ///
  /// In en, this message translates to:
  /// **'All data deleted'**
  String get resetDone;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'SUPPORT'**
  String get support;

  /// No description provided for @reportBug.
  ///
  /// In en, this message translates to:
  /// **'Report a bug'**
  String get reportBug;

  /// No description provided for @requestFeature.
  ///
  /// In en, this message translates to:
  /// **'Request a feature'**
  String get requestFeature;

  /// No description provided for @starOnGithub.
  ///
  /// In en, this message translates to:
  /// **'Star on GitHub'**
  String get starOnGithub;

  /// No description provided for @buyCoffee.
  ///
  /// In en, this message translates to:
  /// **'Buy me a coffee'**
  String get buyCoffee;

  /// No description provided for @cantOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the link'**
  String get cantOpenLink;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @darkTheme.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get darkTheme;

  /// No description provided for @lightTheme.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightTheme;

  /// No description provided for @amoledTheme.
  ///
  /// In en, this message translates to:
  /// **'AMOLED black'**
  String get amoledTheme;

  /// No description provided for @editDuration.
  ///
  /// In en, this message translates to:
  /// **'Workout length'**
  String get editDuration;

  /// No description provided for @sessionName.
  ///
  /// In en, this message translates to:
  /// **'Workout name'**
  String get sessionName;

  /// No description provided for @nameWorkout.
  ///
  /// In en, this message translates to:
  /// **'Name it'**
  String get nameWorkout;

  /// No description provided for @sessionNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Legs, Push, Full body'**
  String get sessionNameHint;

  /// No description provided for @secondaryPickHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the other muscles this exercise works.'**
  String get secondaryPickHint;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// No description provided for @unitsLabel.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get unitsLabel;

  /// No description provided for @restTimer.
  ///
  /// In en, this message translates to:
  /// **'Rest timer'**
  String get restTimer;

  /// No description provided for @alarmBlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get alarmBlockedTitle;

  /// No description provided for @alarmBlockedBody.
  ///
  /// In en, this message translates to:
  /// **'The rest alarm won\'t go off with the screen locked'**
  String get alarmBlockedBody;

  /// No description provided for @alarmBlockedAction.
  ///
  /// In en, this message translates to:
  /// **'TURN ON'**
  String get alarmBlockedAction;

  /// No description provided for @alarmSound.
  ///
  /// In en, this message translates to:
  /// **'Alarm sound'**
  String get alarmSound;

  /// No description provided for @alarmDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get alarmDefaultName;

  /// No description provided for @alarmSoundHint.
  ///
  /// In en, this message translates to:
  /// **'Use your own, up to 15 seconds'**
  String get alarmSoundHint;

  /// No description provided for @alarmChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose a sound…'**
  String get alarmChoose;

  /// No description provided for @alarmPreview.
  ///
  /// In en, this message translates to:
  /// **'Play current sound'**
  String get alarmPreview;

  /// No description provided for @alarmReset.
  ///
  /// In en, this message translates to:
  /// **'Reset to default'**
  String get alarmReset;

  /// No description provided for @alarmTooLong.
  ///
  /// In en, this message translates to:
  /// **'That sound is longer than 15 seconds'**
  String get alarmTooLong;

  /// No description provided for @alarmInvalid.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read that audio file'**
  String get alarmInvalid;

  /// No description provided for @alarmChanged.
  ///
  /// In en, this message translates to:
  /// **'Alarm sound set to \"{name}\"'**
  String alarmChanged(String name);

  /// No description provided for @alarmChangedDefault.
  ///
  /// In en, this message translates to:
  /// **'Back to the default sound'**
  String get alarmChangedDefault;

  /// No description provided for @addActivityWidget.
  ///
  /// In en, this message translates to:
  /// **'Add activity widget'**
  String get addActivityWidget;

  /// No description provided for @addStatsWidget.
  ///
  /// In en, this message translates to:
  /// **'Add stats widget'**
  String get addStatsWidget;

  /// No description provided for @pinUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Add it from your launcher\'s widget menu'**
  String get pinUnsupported;

  /// No description provided for @background.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get background;

  /// No description provided for @bgNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get bgNone;

  /// No description provided for @bgDots.
  ///
  /// In en, this message translates to:
  /// **'Dots'**
  String get bgDots;

  /// No description provided for @bgGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get bgGrid;

  /// No description provided for @exportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export workouts (CSV)'**
  String get exportCsv;

  /// No description provided for @exportBackup.
  ///
  /// In en, this message translates to:
  /// **'Save a backup file'**
  String get exportBackup;

  /// No description provided for @importBackup.
  ///
  /// In en, this message translates to:
  /// **'Import backup'**
  String get importBackup;

  /// No description provided for @importHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a .zip (or older .json) backup exported from StrideLift. This replaces your current data, media included.'**
  String get importHint;

  /// No description provided for @import.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get import;

  /// No description provided for @chooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get chooseFile;

  /// No description provided for @importFromApp.
  ///
  /// In en, this message translates to:
  /// **'Import from another app'**
  String get importFromApp;

  /// No description provided for @importUnknownFormat.
  ///
  /// In en, this message translates to:
  /// **'That file needs date, exercise, reps and weight columns'**
  String get importUnknownFormat;

  /// No description provided for @importZipNoWeights.
  ///
  /// In en, this message translates to:
  /// **'That zip has no weight file in it'**
  String get importZipNoWeights;

  /// No description provided for @importWeights.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Imported {n} weigh-in} other{Imported {n} weigh-ins}}'**
  String importWeights(int n);

  /// No description provided for @importReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read that file'**
  String get importReadFailed;

  /// No description provided for @importUnitTitle.
  ///
  /// In en, this message translates to:
  /// **'Which unit is that file in?'**
  String get importUnitTitle;

  /// No description provided for @importUnitBody.
  ///
  /// In en, this message translates to:
  /// **'This export doesn\'t say which unit the weights are in.'**
  String get importUnitBody;

  /// No description provided for @importNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing new to import'**
  String get importNothing;

  /// No description provided for @importDone.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Imported {n} session} other{Imported {n} sessions}}'**
  String importDone(int n);

  /// No description provided for @aboutGymmane.
  ///
  /// In en, this message translates to:
  /// **'About StrideLift'**
  String get aboutGymmane;

  /// No description provided for @yourProfile.
  ///
  /// In en, this message translates to:
  /// **'YOUR PROFILE'**
  String get yourProfile;

  /// No description provided for @autofills.
  ///
  /// In en, this message translates to:
  /// **'Autofills the calculators'**
  String get autofills;

  /// No description provided for @onbUnitsWhy.
  ///
  /// In en, this message translates to:
  /// **'For weights, measurements and distances. You can change it anytime in Settings.'**
  String get onbUnitsWhy;

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'NAME'**
  String get nameLabel;

  /// No description provided for @sexLabel.
  ///
  /// In en, this message translates to:
  /// **'SEX'**
  String get sexLabel;

  /// No description provided for @macroProtein.
  ///
  /// In en, this message translates to:
  /// **'PROTEIN'**
  String get macroProtein;

  /// No description provided for @macroCarbs.
  ///
  /// In en, this message translates to:
  /// **'CARBS'**
  String get macroCarbs;

  /// No description provided for @macroFat.
  ///
  /// In en, this message translates to:
  /// **'FAT'**
  String get macroFat;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @ageLabel.
  ///
  /// In en, this message translates to:
  /// **'AGE'**
  String get ageLabel;

  /// No description provided for @birthDate.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get birthDate;

  /// No description provided for @heightLabel.
  ///
  /// In en, this message translates to:
  /// **'HEIGHT'**
  String get heightLabel;

  /// No description provided for @weightLabel.
  ///
  /// In en, this message translates to:
  /// **'WEIGHT'**
  String get weightLabel;

  /// No description provided for @weeklyGoal.
  ///
  /// In en, this message translates to:
  /// **'WEEKLY GOAL'**
  String get weeklyGoal;

  /// No description provided for @activityLabel.
  ///
  /// In en, this message translates to:
  /// **'ACTIVITY'**
  String get activityLabel;

  /// No description provided for @addPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add a photo'**
  String get addPhoto;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get removePhoto;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get takePhoto;

  /// No description provided for @chooseGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get chooseGallery;

  /// No description provided for @backupImported.
  ///
  /// In en, this message translates to:
  /// **'Backup imported'**
  String get backupImported;

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read that backup'**
  String get backupFailed;

  /// No description provided for @nothingToExport.
  ///
  /// In en, this message translates to:
  /// **'Nothing to export yet: log a session first'**
  String get nothingToExport;

  /// No description provided for @calculatorsCount.
  ///
  /// In en, this message translates to:
  /// **'{n} calculators for your training'**
  String calculatorsCount(int n);

  /// No description provided for @result.
  ///
  /// In en, this message translates to:
  /// **'RESULT'**
  String get result;

  /// No description provided for @weightLifted.
  ///
  /// In en, this message translates to:
  /// **'WEIGHT LIFTED'**
  String get weightLifted;

  /// No description provided for @repsPerformed.
  ///
  /// In en, this message translates to:
  /// **'REPS PERFORMED'**
  String get repsPerformed;

  /// No description provided for @neck.
  ///
  /// In en, this message translates to:
  /// **'NECK'**
  String get neck;

  /// No description provided for @waist.
  ///
  /// In en, this message translates to:
  /// **'WAIST'**
  String get waist;

  /// No description provided for @hip.
  ///
  /// In en, this message translates to:
  /// **'HIP (for women)'**
  String get hip;

  /// No description provided for @targetWeight.
  ///
  /// In en, this message translates to:
  /// **'TARGET WEIGHT'**
  String get targetWeight;

  /// No description provided for @workingWeight.
  ///
  /// In en, this message translates to:
  /// **'WORKING WEIGHT'**
  String get workingWeight;

  /// No description provided for @activityLevel.
  ///
  /// In en, this message translates to:
  /// **'ACTIVITY LEVEL'**
  String get activityLevel;

  /// No description provided for @barWeight.
  ///
  /// In en, this message translates to:
  /// **'BAR WEIGHT'**
  String get barWeight;

  /// No description provided for @perSide.
  ///
  /// In en, this message translates to:
  /// **'PER SIDE'**
  String get perSide;

  /// No description provided for @justTheBar.
  ///
  /// In en, this message translates to:
  /// **'Just the bar.'**
  String get justTheBar;

  /// No description provided for @perSideCount.
  ///
  /// In en, this message translates to:
  /// **'× {n} per side'**
  String perSideCount(int n);

  /// No description provided for @toolNameRm.
  ///
  /// In en, this message translates to:
  /// **'1RM'**
  String get toolNameRm;

  /// No description provided for @toolNameBmi.
  ///
  /// In en, this message translates to:
  /// **'BMI'**
  String get toolNameBmi;

  /// No description provided for @toolNameCal.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get toolNameCal;

  /// No description provided for @toolNameBf.
  ///
  /// In en, this message translates to:
  /// **'Body Fat'**
  String get toolNameBf;

  /// No description provided for @toolNamePlate.
  ///
  /// In en, this message translates to:
  /// **'Plates'**
  String get toolNamePlate;

  /// No description provided for @toolNameWarmup.
  ///
  /// In en, this message translates to:
  /// **'Warm-up'**
  String get toolNameWarmup;

  /// No description provided for @toolTitleRm.
  ///
  /// In en, this message translates to:
  /// **'1RM Calculator'**
  String get toolTitleRm;

  /// No description provided for @toolTitleBmi.
  ///
  /// In en, this message translates to:
  /// **'BMI Calculator'**
  String get toolTitleBmi;

  /// No description provided for @toolTitleCal.
  ///
  /// In en, this message translates to:
  /// **'Calories & Macros'**
  String get toolTitleCal;

  /// No description provided for @toolTitleBf.
  ///
  /// In en, this message translates to:
  /// **'Body Fat %'**
  String get toolTitleBf;

  /// No description provided for @toolTitlePlate.
  ///
  /// In en, this message translates to:
  /// **'Plate Calculator'**
  String get toolTitlePlate;

  /// No description provided for @toolTitleWarmup.
  ///
  /// In en, this message translates to:
  /// **'Warm-up Sets'**
  String get toolTitleWarmup;

  /// No description provided for @toolHintRm.
  ///
  /// In en, this message translates to:
  /// **'Estimated 1-rep max (Epley formula)'**
  String get toolHintRm;

  /// No description provided for @toolHintCal.
  ///
  /// In en, this message translates to:
  /// **'Estimated daily maintenance'**
  String get toolHintCal;

  /// No description provided for @toolHintBf.
  ///
  /// In en, this message translates to:
  /// **'US Navy method estimate'**
  String get toolHintBf;

  /// No description provided for @toolHintPlate.
  ///
  /// In en, this message translates to:
  /// **'Total barbell weight'**
  String get toolHintPlate;

  /// No description provided for @toolHintWarmup.
  ///
  /// In en, this message translates to:
  /// **'Working weight target'**
  String get toolHintWarmup;

  /// No description provided for @toolDescRm.
  ///
  /// In en, this message translates to:
  /// **'Estimated one-rep max'**
  String get toolDescRm;

  /// No description provided for @toolDescBmi.
  ///
  /// In en, this message translates to:
  /// **'Body mass index'**
  String get toolDescBmi;

  /// No description provided for @toolDescCal.
  ///
  /// In en, this message translates to:
  /// **'Calories & macros'**
  String get toolDescCal;

  /// No description provided for @toolDescBf.
  ///
  /// In en, this message translates to:
  /// **'Body fat percentage'**
  String get toolDescBf;

  /// No description provided for @toolDescPlate.
  ///
  /// In en, this message translates to:
  /// **'Barbell plate calculator'**
  String get toolDescPlate;

  /// No description provided for @toolDescWarmup.
  ///
  /// In en, this message translates to:
  /// **'Ramp-up sets'**
  String get toolDescWarmup;

  /// No description provided for @bmiUnderweight.
  ///
  /// In en, this message translates to:
  /// **'Underweight'**
  String get bmiUnderweight;

  /// No description provided for @bmiNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get bmiNormal;

  /// No description provided for @bmiOverweight.
  ///
  /// In en, this message translates to:
  /// **'Overweight'**
  String get bmiOverweight;

  /// No description provided for @bmiObese.
  ///
  /// In en, this message translates to:
  /// **'Obese'**
  String get bmiObese;

  /// No description provided for @actSedentary.
  ///
  /// In en, this message translates to:
  /// **'Sedentary'**
  String get actSedentary;

  /// No description provided for @actLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get actLight;

  /// No description provided for @actActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get actActive;

  /// No description provided for @actModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get actModerate;

  /// No description provided for @actSedentaryHint.
  ///
  /// In en, this message translates to:
  /// **'Desk job and little or no training'**
  String get actSedentaryHint;

  /// No description provided for @actLightHint.
  ///
  /// In en, this message translates to:
  /// **'You train 1 or 2 days a week'**
  String get actLightHint;

  /// No description provided for @actModerateHint.
  ///
  /// In en, this message translates to:
  /// **'You train 3 to 5 days a week'**
  String get actModerateHint;

  /// No description provided for @actActiveHint.
  ///
  /// In en, this message translates to:
  /// **'You train 6 or 7 days a week or have a physical job'**
  String get actActiveHint;

  /// No description provided for @activityFromWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Your workouts say: {level}'**
  String activityFromWorkouts(String level);

  /// No description provided for @activityUse.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get activityUse;

  /// No description provided for @muscleChest.
  ///
  /// In en, this message translates to:
  /// **'Chest'**
  String get muscleChest;

  /// No description provided for @muscleBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get muscleBack;

  /// No description provided for @muscleLowerBack.
  ///
  /// In en, this message translates to:
  /// **'Lower back'**
  String get muscleLowerBack;

  /// No description provided for @muscleShoulders.
  ///
  /// In en, this message translates to:
  /// **'Shoulders'**
  String get muscleShoulders;

  /// No description provided for @muscleBiceps.
  ///
  /// In en, this message translates to:
  /// **'Biceps'**
  String get muscleBiceps;

  /// No description provided for @muscleTriceps.
  ///
  /// In en, this message translates to:
  /// **'Triceps'**
  String get muscleTriceps;

  /// No description provided for @muscleForearm.
  ///
  /// In en, this message translates to:
  /// **'Forearm'**
  String get muscleForearm;

  /// No description provided for @muscleTrapezius.
  ///
  /// In en, this message translates to:
  /// **'Upper back'**
  String get muscleTrapezius;

  /// No description provided for @muscleAbdomen.
  ///
  /// In en, this message translates to:
  /// **'Abs'**
  String get muscleAbdomen;

  /// No description provided for @muscleObliques.
  ///
  /// In en, this message translates to:
  /// **'Side abs'**
  String get muscleObliques;

  /// No description provided for @partName.
  ///
  /// In en, this message translates to:
  /// **'{id, select, chestMiddle{middle chest} chestUpper{upper chest} chestLower{lower chest} shoulderFront{front of the shoulder} shoulderSide{side of the shoulder} shoulderBack{back of the shoulder} backSides{sides of the back} backMiddle{middle of the back} backLower{lower back} backTop{top of the back} bicepsFront{front of the upper arm} bicepsSide{side of the upper arm} forearm{forearm} tricepsOuter{outer back of the upper arm} tricepsLong{inner back of the upper arm} thighFront{front of the thigh} thighBack{back of the thigh} glutes{glutes} calf{calf} thighInner{inner thigh} hipSide{side of the hip} calfDeep{lower calf} absFront{front of the belly} absSide{sides of the belly} other{muscle}}'**
  String partName(String id);

  /// No description provided for @partReal.
  ///
  /// In en, this message translates to:
  /// **'{id, select, chestMiddle{sternal pectoralis} chestUpper{clavicular pectoralis} chestLower{abdominal pectoralis} shoulderFront{anterior deltoid} shoulderSide{lateral deltoid} shoulderBack{posterior deltoid} backSides{latissimus dorsi} backMiddle{rhomboids, middle trapezius} backLower{erector spinae} backTop{upper trapezius} bicepsFront{biceps brachii} bicepsSide{brachialis} forearm{wrist and finger muscles} tricepsOuter{triceps, lateral head} tricepsLong{triceps, long head} thighFront{quadriceps} thighBack{hamstrings} glutes{gluteus maximus} calf{gastrocnemius} thighInner{adductors} hipSide{gluteus medius} calfDeep{soleus} absFront{rectus abdominis} absSide{obliques} other{}}'**
  String partReal(String id);

  /// No description provided for @partAnd.
  ///
  /// In en, this message translates to:
  /// **'{a} and {b}'**
  String partAnd(String a, String b);

  /// No description provided for @partHintAdd.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{done} is done.} other{{done} are done.}} Add one for the {missing}?'**
  String partHintAdd(int count, String done, String missing);

  /// No description provided for @partRepeat.
  ///
  /// In en, this message translates to:
  /// **'{count, select, n3{Three} n4{Four} n5{Five} n6{Six} other{Several}} exercises for the {same} today.'**
  String partRepeat(String count, String same);

  /// No description provided for @partRepeatPlan.
  ///
  /// In en, this message translates to:
  /// **'{count, select, n3{Three} n4{Four} n5{Five} n6{Six} other{Several}} exercises for the {same}.'**
  String partRepeatPlan(String count, String same);

  /// No description provided for @partHadNone.
  ///
  /// In en, this message translates to:
  /// **'The {missing} had none yet.'**
  String partHadNone(String missing);

  /// No description provided for @partHadLittle.
  ///
  /// In en, this message translates to:
  /// **'The {missing} got only a little.'**
  String partHadLittle(String missing);

  /// No description provided for @partHadHelp.
  ///
  /// In en, this message translates to:
  /// **'The {missing} only helped.'**
  String partHadHelp(String missing);

  /// No description provided for @partHadLast.
  ///
  /// In en, this message translates to:
  /// **'The {missing} {count, plural, =1{was} other{were}} last on {day}.'**
  String partHadLast(int count, String missing, String day);

  /// No description provided for @partPlanNone.
  ///
  /// In en, this message translates to:
  /// **'The {missing} {count, plural, =1{has} other{have}} none.'**
  String partPlanNone(int count, String missing);

  /// No description provided for @partAddInstead.
  ///
  /// In en, this message translates to:
  /// **'Add, keep all'**
  String get partAddInstead;

  /// No description provided for @partSee.
  ///
  /// In en, this message translates to:
  /// **'See exercises'**
  String get partSee;

  /// No description provided for @partSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Another part?'**
  String get partSheetTitle;

  /// No description provided for @partHintSwap.
  ///
  /// In en, this message translates to:
  /// **'{count} exercises work the {same}. Swap one for the {missing}?'**
  String partHintSwap(int count, String same, String missing);

  /// No description provided for @partSwapFrom.
  ///
  /// In en, this message translates to:
  /// **'Instead of {name}'**
  String partSwapFrom(String name);

  /// No description provided for @partSetsMin.
  ///
  /// In en, this message translates to:
  /// **'{sets} sets, about {minutes} min'**
  String partSetsMin(int sets, int minutes);

  /// No description provided for @partAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get partAdd;

  /// No description provided for @partSwap.
  ///
  /// In en, this message translates to:
  /// **'Swap'**
  String get partSwap;

  /// No description provided for @partHow.
  ///
  /// In en, this message translates to:
  /// **'How to do it'**
  String get partHow;

  /// No description provided for @partNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get partNotNow;

  /// No description provided for @partNever.
  ///
  /// In en, this message translates to:
  /// **'Do not show this'**
  String get partNever;

  /// No description provided for @partOffToast.
  ///
  /// In en, this message translates to:
  /// **'Tips are off. Turn them on in Settings.'**
  String get partOffToast;

  /// No description provided for @partNextTitle.
  ///
  /// In en, this message translates to:
  /// **'Next time'**
  String get partNextTitle;

  /// No description provided for @partNextBody.
  ///
  /// In en, this message translates to:
  /// **'The {missing} got little work in the last 7 days. Add one next time?'**
  String partNextBody(String missing);

  /// No description provided for @partNextAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get partNextAdd;

  /// No description provided for @partNextSaved.
  ///
  /// In en, this message translates to:
  /// **'{name} will be in your next {muscle} workout. You can take it out there.'**
  String partNextSaved(String name, String muscle);

  /// No description provided for @partUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get partUndo;

  /// No description provided for @partBrought.
  ///
  /// In en, this message translates to:
  /// **'{name} is added at the end for the {part}, as you wanted last time.'**
  String partBrought(String name, String part);

  /// No description provided for @partRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get partRemove;

  /// No description provided for @partKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get partKeep;

  /// No description provided for @partFromLast.
  ///
  /// In en, this message translates to:
  /// **'From last time'**
  String get partFromLast;

  /// No description provided for @partWeek.
  ///
  /// In en, this message translates to:
  /// **'Sets per part, last 7 days'**
  String get partWeek;

  /// No description provided for @partSetting.
  ///
  /// In en, this message translates to:
  /// **'Missing muscle part'**
  String get partSetting;

  /// No description provided for @partSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Says when one part of a muscle got no work and offers an exercise for it'**
  String get partSettingHint;

  /// No description provided for @stickerByMuscle.
  ///
  /// In en, this message translates to:
  /// **'By muscle'**
  String get stickerByMuscle;

  /// No description provided for @stickerByMuscleHint.
  ///
  /// In en, this message translates to:
  /// **'A colour for each muscle group'**
  String get stickerByMuscleHint;

  /// No description provided for @muscleQuads.
  ///
  /// In en, this message translates to:
  /// **'Quads'**
  String get muscleQuads;

  /// No description provided for @muscleHamstrings.
  ///
  /// In en, this message translates to:
  /// **'Hamstrings'**
  String get muscleHamstrings;

  /// No description provided for @muscleGlutes.
  ///
  /// In en, this message translates to:
  /// **'Glutes'**
  String get muscleGlutes;

  /// No description provided for @muscleCalves.
  ///
  /// In en, this message translates to:
  /// **'Calves'**
  String get muscleCalves;

  /// No description provided for @mgChest.
  ///
  /// In en, this message translates to:
  /// **'Chest'**
  String get mgChest;

  /// No description provided for @mgBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get mgBack;

  /// No description provided for @mgLegs.
  ///
  /// In en, this message translates to:
  /// **'Legs'**
  String get mgLegs;

  /// No description provided for @mgShoulders.
  ///
  /// In en, this message translates to:
  /// **'Shoulders'**
  String get mgShoulders;

  /// No description provided for @mgArms.
  ///
  /// In en, this message translates to:
  /// **'Arms'**
  String get mgArms;

  /// No description provided for @mgCore.
  ///
  /// In en, this message translates to:
  /// **'Core'**
  String get mgCore;

  /// No description provided for @equipBarbell.
  ///
  /// In en, this message translates to:
  /// **'Barbell'**
  String get equipBarbell;

  /// No description provided for @equipDumbbell.
  ///
  /// In en, this message translates to:
  /// **'Dumbbell'**
  String get equipDumbbell;

  /// No description provided for @equipCable.
  ///
  /// In en, this message translates to:
  /// **'Cable'**
  String get equipCable;

  /// No description provided for @equipMachine.
  ///
  /// In en, this message translates to:
  /// **'Machine'**
  String get equipMachine;

  /// No description provided for @equipBodyweight.
  ///
  /// In en, this message translates to:
  /// **'Bodyweight'**
  String get equipBodyweight;

  /// No description provided for @equipWeighted.
  ///
  /// In en, this message translates to:
  /// **'Weighted'**
  String get equipWeighted;

  /// No description provided for @equipBand.
  ///
  /// In en, this message translates to:
  /// **'Band'**
  String get equipBand;

  /// No description provided for @equipKettlebell.
  ///
  /// In en, this message translates to:
  /// **'Kettlebell'**
  String get equipKettlebell;

  /// No description provided for @equipRings.
  ///
  /// In en, this message translates to:
  /// **'Rings'**
  String get equipRings;

  /// No description provided for @equipOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get equipOther;

  /// No description provided for @diffBeginner.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get diffBeginner;

  /// No description provided for @diffAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get diffAdvanced;

  /// No description provided for @diffIntermediate.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get diffIntermediate;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'ABOUT'**
  String get about;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version {v}'**
  String version(String v);

  /// No description provided for @freeForever.
  ///
  /// In en, this message translates to:
  /// **'Free forever'**
  String get freeForever;

  /// No description provided for @freeForeverWhy.
  ///
  /// In en, this message translates to:
  /// **'No subscription, no ads, nothing locked behind a paywall.'**
  String get freeForeverWhy;

  /// No description provided for @fullyOffline.
  ///
  /// In en, this message translates to:
  /// **'Private by default'**
  String get fullyOffline;

  /// No description provided for @fullyOfflineWhy.
  ///
  /// In en, this message translates to:
  /// **'No account and no servers of ours. Your data stays on this phone and in your own backups.'**
  String get fullyOfflineWhy;

  /// No description provided for @yoursToTake.
  ///
  /// In en, this message translates to:
  /// **'Your data is yours'**
  String get yoursToTake;

  /// No description provided for @yoursToTakeWhy.
  ///
  /// In en, this message translates to:
  /// **'Export it to CSV whenever you like, and delete it all in one tap.'**
  String get yoursToTakeWhy;

  /// No description provided for @whatsInside.
  ///
  /// In en, this message translates to:
  /// **'WHAT\'S INSIDE'**
  String get whatsInside;

  /// No description provided for @exercisesInside.
  ///
  /// In en, this message translates to:
  /// **'{n} exercises'**
  String exercisesInside(int n);

  /// No description provided for @exercisesInsideWhy.
  ///
  /// In en, this message translates to:
  /// **'Every one with an animation and step-by-step instructions.'**
  String get exercisesInsideWhy;

  /// No description provided for @calculatorsInside.
  ///
  /// In en, this message translates to:
  /// **'10 calculators'**
  String get calculatorsInside;

  /// No description provided for @calculatorsInsideWhy.
  ///
  /// In en, this message translates to:
  /// **'1RM, plates, BMI, calories, body fat, FFMI, warm-up, RPE load, and DOTS and Wilks strength scores, all with published formulas.'**
  String get calculatorsInsideWhy;

  /// No description provided for @mathInside.
  ///
  /// In en, this message translates to:
  /// **'Honest maths'**
  String get mathInside;

  /// No description provided for @mathInsideWhy.
  ///
  /// In en, this message translates to:
  /// **'Totals, records and streaks come from your own sets. Nothing here is decoration.'**
  String get mathInsideWhy;

  /// No description provided for @aboutToolsTitle.
  ///
  /// In en, this message translates to:
  /// **'Calculators'**
  String get aboutToolsTitle;

  /// No description provided for @aboutToolsWhy.
  ///
  /// In en, this message translates to:
  /// **'1RM, plates, calories and more, each with its formula.'**
  String get aboutToolsWhy;

  /// No description provided for @aboutContact.
  ///
  /// In en, this message translates to:
  /// **'Contact and support'**
  String get aboutContact;

  /// No description provided for @writeToMe.
  ///
  /// In en, this message translates to:
  /// **'Write to me'**
  String get writeToMe;

  /// No description provided for @streakCaps.
  ///
  /// In en, this message translates to:
  /// **'STREAK'**
  String get streakCaps;

  /// No description provided for @daysUnit.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{day} other{days}}'**
  String daysUnit(int n);

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'RESET'**
  String get reset;

  /// No description provided for @welcomeKicker.
  ///
  /// In en, this message translates to:
  /// **'WELCOME TO'**
  String get welcomeKicker;

  /// No description provided for @welcomeBlurb.
  ///
  /// In en, this message translates to:
  /// **'Lifting, running, food, sleep and mood in one place. Your data stays on your phone, and nothing costs money.'**
  String get welcomeBlurb;

  /// No description provided for @welcomeStart.
  ///
  /// In en, this message translates to:
  /// **'GET STARTED'**
  String get welcomeStart;

  /// No description provided for @onbStep.
  ///
  /// In en, this message translates to:
  /// **'STEP {i} OF {n}'**
  String onbStep(int i, int n);

  /// No description provided for @onbNameTitle.
  ///
  /// In en, this message translates to:
  /// **'What should we call you?'**
  String get onbNameTitle;

  /// No description provided for @onbNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get onbNameHint;

  /// No description provided for @onbPhotoAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a photo'**
  String get onbPhotoAdd;

  /// No description provided for @onbPhotoChange.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get onbPhotoChange;

  /// No description provided for @onbPhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Put a face to your profile'**
  String get onbPhotoTitle;

  /// No description provided for @onbPhotoWhy.
  ///
  /// In en, this message translates to:
  /// **'Optional. It stays on your phone and in your own backups. You can change it any time from your profile.'**
  String get onbPhotoWhy;

  /// No description provided for @onbPhotoLater.
  ///
  /// In en, this message translates to:
  /// **'LATER'**
  String get onbPhotoLater;

  /// No description provided for @onbNameWhy.
  ///
  /// In en, this message translates to:
  /// **'Only used to greet you. It stays on your phone and in your own backups.'**
  String get onbNameWhy;

  /// No description provided for @onbBodyTitle.
  ///
  /// In en, this message translates to:
  /// **'A few numbers'**
  String get onbBodyTitle;

  /// No description provided for @onbBodyWhy.
  ///
  /// In en, this message translates to:
  /// **'Only used for your calories. Leave any of these empty.'**
  String get onbBodyWhy;

  /// No description provided for @onbGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'How often do you train?'**
  String get onbGoalTitle;

  /// No description provided for @onbGoalWhy.
  ///
  /// In en, this message translates to:
  /// **'Sets your weekly goal ring. Be honest, not ambitious.'**
  String get onbGoalWhy;

  /// No description provided for @perWeek.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} session a week} other{{n} sessions a week}}'**
  String perWeek(int n);

  /// No description provided for @onbUnitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Kilos or pounds?'**
  String get onbUnitsTitle;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'NEXT'**
  String get next;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'BACK'**
  String get back;

  /// No description provided for @skip2.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip2;

  /// No description provided for @madeWithLoveBy.
  ///
  /// In en, this message translates to:
  /// **'MADE WITH LOVE BY'**
  String get madeWithLoveBy;

  /// No description provided for @sourceCode.
  ///
  /// In en, this message translates to:
  /// **'SOURCE CODE'**
  String get sourceCode;

  /// No description provided for @suggested.
  ///
  /// In en, this message translates to:
  /// **'SUGGESTED'**
  String get suggested;

  /// No description provided for @results.
  ///
  /// In en, this message translates to:
  /// **'RESULTS'**
  String get results;

  /// No description provided for @noMatches.
  ///
  /// In en, this message translates to:
  /// **'No exercise matches that search.'**
  String get noMatches;

  /// No description provided for @tapToEdit.
  ///
  /// In en, this message translates to:
  /// **'Tap the pencil to fix an entry, or the bin to remove it.'**
  String get tapToEdit;

  /// No description provided for @editEntry.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editEntry;

  /// No description provided for @editEntryHint.
  ///
  /// In en, this message translates to:
  /// **'Fix the reps or the weight of any set.'**
  String get editEntryHint;

  /// No description provided for @removeSet.
  ///
  /// In en, this message translates to:
  /// **'Remove set'**
  String get removeSet;

  /// No description provided for @continueWorkout.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE'**
  String get continueWorkout;

  /// No description provided for @continueWorkoutBody.
  ///
  /// In en, this message translates to:
  /// **'The workout goes back to being in progress, with its sets already ticked. Finishing it again saves it on its original day.'**
  String get continueWorkoutBody;

  /// No description provided for @addBodyWidget.
  ///
  /// In en, this message translates to:
  /// **'Add muscle map widget'**
  String get addBodyWidget;

  /// No description provided for @repsOnly.
  ///
  /// In en, this message translates to:
  /// **'Reps only'**
  String get repsOnly;

  /// No description provided for @repsOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'Log this exercise without weight.'**
  String get repsOnlyHint;

  /// No description provided for @eachSide.
  ///
  /// In en, this message translates to:
  /// **'Each side'**
  String get eachSide;

  /// No description provided for @eachSideHint.
  ///
  /// In en, this message translates to:
  /// **'The timer runs once per side and the rest starts after both.'**
  String get eachSideHint;

  /// No description provided for @useDefaultArt.
  ///
  /// In en, this message translates to:
  /// **'Back to the default art'**
  String get useDefaultArt;

  /// No description provided for @daysShort.
  ///
  /// In en, this message translates to:
  /// **'{n}d'**
  String daysShort(int n);

  /// No description provided for @focusCard.
  ///
  /// In en, this message translates to:
  /// **'Today’s focus'**
  String get focusCard;

  /// No description provided for @autoAdvance.
  ///
  /// In en, this message translates to:
  /// **'Move on automatically'**
  String get autoAdvance;

  /// No description provided for @keepScreenOn.
  ///
  /// In en, this message translates to:
  /// **'Keep the screen on while training'**
  String get keepScreenOn;

  /// No description provided for @hrStrapSetting.
  ///
  /// In en, this message translates to:
  /// **'Heart rate monitor'**
  String get hrStrapSetting;

  /// No description provided for @hrStrapHint.
  ///
  /// In en, this message translates to:
  /// **'A strap or watch that broadcasts your heart rate over Bluetooth'**
  String get hrStrapHint;

  /// No description provided for @hrStrapConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get hrStrapConnect;

  /// No description provided for @hrStrapForgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Forget this monitor?'**
  String get hrStrapForgetTitle;

  /// No description provided for @hrStrapForgetBody.
  ///
  /// In en, this message translates to:
  /// **'StrideLift will stop reading its heart rate during workouts.'**
  String get hrStrapForgetBody;

  /// No description provided for @hrStrapForget.
  ///
  /// In en, this message translates to:
  /// **'Forget'**
  String get hrStrapForget;

  /// No description provided for @lockWorkout.
  ///
  /// In en, this message translates to:
  /// **'Lock the screen'**
  String get lockWorkout;

  /// No description provided for @unlockWorkout.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get unlockWorkout;

  /// No description provided for @holdToUnlock.
  ///
  /// In en, this message translates to:
  /// **'Hold to unlock'**
  String get holdToUnlock;

  /// No description provided for @liveChannel.
  ///
  /// In en, this message translates to:
  /// **'Ongoing workout'**
  String get liveChannel;

  /// No description provided for @liveChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'Shows the current exercise, set and rest timer while you train'**
  String get liveChannelWhy;

  /// No description provided for @liveSet.
  ///
  /// In en, this message translates to:
  /// **'Set {n} of {total}'**
  String liveSet(int n, int total);

  /// No description provided for @liveResting.
  ///
  /// In en, this message translates to:
  /// **'Resting'**
  String get liveResting;

  /// No description provided for @liveAllDone.
  ///
  /// In en, this message translates to:
  /// **'All sets done'**
  String get liveAllDone;

  /// No description provided for @autoAdvanceHint.
  ///
  /// In en, this message translates to:
  /// **'Moves on after the last set'**
  String get autoAdvanceHint;

  /// No description provided for @placePlates.
  ///
  /// In en, this message translates to:
  /// **'Plates and bar'**
  String get placePlates;

  /// No description provided for @platesAll.
  ///
  /// In en, this message translates to:
  /// **'Everything available'**
  String get platesAll;

  /// No description provided for @platesOwned.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} size} other{{n} sizes}}'**
  String platesOwned(int n);

  /// No description provided for @platePairs.
  ///
  /// In en, this message translates to:
  /// **'PAIRS'**
  String get platePairs;

  /// No description provided for @plateAchievable.
  ///
  /// In en, this message translates to:
  /// **'Closest you can load: {w}'**
  String plateAchievable(String w);

  /// No description provided for @autoWarmup.
  ///
  /// In en, this message translates to:
  /// **'Start with warm-up sets'**
  String get autoWarmup;

  /// No description provided for @autoWarmupHint.
  ///
  /// In en, this message translates to:
  /// **'Adds the ramp-up sets when the workout opens.'**
  String get autoWarmupHint;

  /// No description provided for @trainReminder.
  ///
  /// In en, this message translates to:
  /// **'Training reminder'**
  String get trainReminder;

  /// No description provided for @trainReminderHint.
  ///
  /// In en, this message translates to:
  /// **'A nudge at this time, only on the days your routine is planned.'**
  String get trainReminderHint;

  /// No description provided for @reminderExactTime.
  ///
  /// In en, this message translates to:
  /// **'Exact time'**
  String get reminderExactTime;

  /// No description provided for @toastSoundSetting.
  ///
  /// In en, this message translates to:
  /// **'Notice sound'**
  String get toastSoundSetting;

  /// No description provided for @toastSoundHint.
  ///
  /// In en, this message translates to:
  /// **'A soft chime with each notice'**
  String get toastSoundHint;

  /// No description provided for @notifTrainChannel.
  ///
  /// In en, this message translates to:
  /// **'Training reminder'**
  String get notifTrainChannel;

  /// No description provided for @notifTrainChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'A nudge to train on the days you planned.'**
  String get notifTrainChannelWhy;

  /// No description provided for @notifTrainTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to train'**
  String get notifTrainTitle;

  /// No description provided for @notifTrainBody.
  ///
  /// In en, this message translates to:
  /// **'Your routine is waiting.'**
  String get notifTrainBody;

  /// No description provided for @planIntro.
  ///
  /// In en, this message translates to:
  /// **'Build me a training routine using only the exercises in this list.'**
  String get planIntro;

  /// No description provided for @planFormat.
  ///
  /// In en, this message translates to:
  /// **'Answer with JSON only, in this shape:'**
  String get planFormat;

  /// No description provided for @planNothing.
  ///
  /// In en, this message translates to:
  /// **'No exercise in that file matched your library'**
  String get planNothing;

  /// No description provided for @planFailed.
  ///
  /// In en, this message translates to:
  /// **'That file is not a routine we can read'**
  String get planFailed;

  /// No description provided for @routineGroup.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get routineGroup;

  /// No description provided for @newGroup.
  ///
  /// In en, this message translates to:
  /// **'New group'**
  String get newGroup;

  /// No description provided for @noGroup.
  ///
  /// In en, this message translates to:
  /// **'No group'**
  String get noGroup;

  /// No description provided for @groupNameHint.
  ///
  /// In en, this message translates to:
  /// **'Push / Pull / Legs, 5×5…'**
  String get groupNameHint;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @setsPlannedHint.
  ///
  /// In en, this message translates to:
  /// **'Pick how many sets you want of each one. The workout opens with them ready.'**
  String get setsPlannedHint;

  /// No description provided for @nextTime.
  ///
  /// In en, this message translates to:
  /// **'NEXT'**
  String get nextTime;

  /// No description provided for @nextHold.
  ///
  /// In en, this message translates to:
  /// **'same weight until you hit every rep'**
  String get nextHold;

  /// No description provided for @bgPhoto.
  ///
  /// In en, this message translates to:
  /// **'Your photo'**
  String get bgPhoto;

  /// No description provided for @bgPhotoPick.
  ///
  /// In en, this message translates to:
  /// **'Choose a photo'**
  String get bgPhotoPick;

  /// No description provided for @bgPhotoChange.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get bgPhotoChange;

  /// No description provided for @bgPhotoRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get bgPhotoRemove;

  /// No description provided for @bgDim.
  ///
  /// In en, this message translates to:
  /// **'HOW DARK'**
  String get bgDim;

  /// No description provided for @dimSoft.
  ///
  /// In en, this message translates to:
  /// **'Soft'**
  String get dimSoft;

  /// No description provided for @dimMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get dimMedium;

  /// No description provided for @dimStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get dimStrong;

  /// No description provided for @bgPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'It sits behind everything, dimmed so the app stays readable.'**
  String get bgPhotoHint;

  /// No description provided for @reminderSmart.
  ///
  /// In en, this message translates to:
  /// **'Smart'**
  String get reminderSmart;

  /// No description provided for @reminderFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed time'**
  String get reminderFixed;

  /// No description provided for @reminderSmartHint.
  ///
  /// In en, this message translates to:
  /// **'It uses the days and the time you actually train, and stays quiet on a day you already trained.'**
  String get reminderSmartHint;

  /// No description provided for @reminderSmartEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log a few more sessions and it will learn your days.'**
  String get reminderSmartEmpty;

  /// No description provided for @habitFocus.
  ///
  /// In en, this message translates to:
  /// **'what you usually train on {day}'**
  String habitFocus(String day);

  /// No description provided for @duplicateRoutine.
  ///
  /// In en, this message translates to:
  /// **'Duplicate routine'**
  String get duplicateRoutine;

  /// No description provided for @copySuffix.
  ///
  /// In en, this message translates to:
  /// **'{name} (copy)'**
  String copySuffix(String name);

  /// No description provided for @saveAsRoutine.
  ///
  /// In en, this message translates to:
  /// **'SAVE AS A ROUTINE'**
  String get saveAsRoutine;

  /// No description provided for @savedAsRoutine.
  ///
  /// In en, this message translates to:
  /// **'Saved as a routine'**
  String get savedAsRoutine;

  /// No description provided for @templates.
  ///
  /// In en, this message translates to:
  /// **'Ready-made plans'**
  String get templates;

  /// No description provided for @templatesHint.
  ///
  /// In en, this message translates to:
  /// **'Classic programmes, built from your own library. You can change anything afterwards.'**
  String get templatesHint;

  /// No description provided for @templateAdded.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} routine added} other{{n} routines added}}'**
  String templateAdded(int n);

  /// No description provided for @tplFullbody.
  ///
  /// In en, this message translates to:
  /// **'Three full-body days a week. The one to start with.'**
  String get tplFullbody;

  /// No description provided for @tplPpl.
  ///
  /// In en, this message translates to:
  /// **'Push, pull and legs. Three or six days a week.'**
  String get tplPpl;

  /// No description provided for @tplArnold.
  ///
  /// In en, this message translates to:
  /// **'Chest and back, shoulders and arms, legs. The classic six-day split.'**
  String get tplArnold;

  /// No description provided for @tplUpperlower.
  ///
  /// In en, this message translates to:
  /// **'Upper and lower body, four days a week.'**
  String get tplUpperlower;

  /// No description provided for @tplStronglifts.
  ///
  /// In en, this message translates to:
  /// **'Five sets of five. The two workouts take turns.'**
  String get tplStronglifts;

  /// No description provided for @tplStartingstrength.
  ///
  /// In en, this message translates to:
  /// **'Squat every session, two alternating workouts.'**
  String get tplStartingstrength;

  /// No description provided for @tplHome.
  ///
  /// In en, this message translates to:
  /// **'Nothing but a bar to hang from and the floor.'**
  String get tplHome;

  /// No description provided for @dayCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} day} other{{n} days}}'**
  String dayCount(int n);

  /// No description provided for @logRpe.
  ///
  /// In en, this message translates to:
  /// **'Log effort (RPE)'**
  String get logRpe;

  /// No description provided for @rpeHint.
  ///
  /// In en, this message translates to:
  /// **'10 is nothing left in the tank, 8 is two reps to spare.'**
  String get rpeHint;

  /// No description provided for @superset.
  ///
  /// In en, this message translates to:
  /// **'Superset'**
  String get superset;

  /// No description provided for @supersetLink.
  ///
  /// In en, this message translates to:
  /// **'Superset with next'**
  String get supersetLink;

  /// No description provided for @supersetUnlink.
  ///
  /// In en, this message translates to:
  /// **'Undo superset'**
  String get supersetUnlink;

  /// No description provided for @supersetHint.
  ///
  /// In en, this message translates to:
  /// **'No rest between chained exercises, you go straight to the next one.'**
  String get supersetHint;

  /// No description provided for @jumpSet.
  ///
  /// In en, this message translates to:
  /// **'Jump set'**
  String get jumpSet;

  /// No description provided for @jumpSetHint.
  ///
  /// In en, this message translates to:
  /// **'Rest after each chained exercise too, then move on to the next one.'**
  String get jumpSetHint;

  /// No description provided for @jumpSetLink.
  ///
  /// In en, this message translates to:
  /// **'Make it a jump set'**
  String get jumpSetLink;

  /// No description provided for @aiRoutine.
  ///
  /// In en, this message translates to:
  /// **'Routine with AI'**
  String get aiRoutine;

  /// No description provided for @aiIntro.
  ///
  /// In en, this message translates to:
  /// **'StrideLift never talks to an AI. You take your exercise list out, you paste it into whatever assistant you already use, and you bring its answer back in.'**
  String get aiIntro;

  /// No description provided for @aiMissing.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 name was not in your library} other{{n} names were not in your library}}'**
  String aiMissing(int n);

  /// No description provided for @importApps.
  ///
  /// In en, this message translates to:
  /// **'Which apps it reads'**
  String get importApps;

  /// No description provided for @importOtherCsv.
  ///
  /// In en, this message translates to:
  /// **'Any other CSV with date, exercise, reps and weight'**
  String get importOtherCsv;

  /// No description provided for @importAppsHint.
  ///
  /// In en, this message translates to:
  /// **'Your workouts are added to what you already have. Nothing is replaced, and workouts you already imported are skipped.'**
  String get importAppsHint;

  /// No description provided for @importAskApp.
  ///
  /// In en, this message translates to:
  /// **'Need another app? Ask for it'**
  String get importAskApp;

  /// No description provided for @awardFirstStepName.
  ///
  /// In en, this message translates to:
  /// **'First step'**
  String get awardFirstStepName;

  /// No description provided for @awardFirstStepLine.
  ///
  /// In en, this message translates to:
  /// **'Welcome to StrideLift. This one is on the house.'**
  String get awardFirstStepLine;

  /// No description provided for @awardFirstWorkoutName.
  ///
  /// In en, this message translates to:
  /// **'First workout'**
  String get awardFirstWorkoutName;

  /// No description provided for @awardFirstWorkoutLine.
  ///
  /// In en, this message translates to:
  /// **'The first one is logged. That is the hard one.'**
  String get awardFirstWorkoutLine;

  /// No description provided for @awardFirstRoutineName.
  ///
  /// In en, this message translates to:
  /// **'First routine'**
  String get awardFirstRoutineName;

  /// No description provided for @awardFirstRoutineLine.
  ///
  /// In en, this message translates to:
  /// **'You have a plan to come back to.'**
  String get awardFirstRoutineLine;

  /// No description provided for @awardFirstRecordName.
  ///
  /// In en, this message translates to:
  /// **'First record'**
  String get awardFirstRecordName;

  /// No description provided for @awardFirstRecordLine.
  ///
  /// In en, this message translates to:
  /// **'You beat your best lift on an exercise.'**
  String get awardFirstRecordLine;

  /// No description provided for @awardStreak3Name.
  ///
  /// In en, this message translates to:
  /// **'Three in a row'**
  String get awardStreak3Name;

  /// No description provided for @awardStreak3Line.
  ///
  /// In en, this message translates to:
  /// **'Three days straight. This is how it starts.'**
  String get awardStreak3Line;

  /// No description provided for @awardTonne1Name.
  ///
  /// In en, this message translates to:
  /// **'One tonne'**
  String get awardTonne1Name;

  /// No description provided for @awardTonne1Line.
  ///
  /// In en, this message translates to:
  /// **'A thousand kilos lifted across your sets.'**
  String get awardTonne1Line;

  /// No description provided for @awardSets100Name.
  ///
  /// In en, this message translates to:
  /// **'One hundred sets'**
  String get awardSets100Name;

  /// No description provided for @awardSets100Line.
  ///
  /// In en, this message translates to:
  /// **'A hundred sets finished, one at a time.'**
  String get awardSets100Line;

  /// No description provided for @awardHours10Name.
  ///
  /// In en, this message translates to:
  /// **'Ten hours'**
  String get awardHours10Name;

  /// No description provided for @awardHours10Line.
  ///
  /// In en, this message translates to:
  /// **'Ten hours of training on the clock.'**
  String get awardHours10Line;

  /// No description provided for @awardWorkouts50Name.
  ///
  /// In en, this message translates to:
  /// **'Fifty workouts'**
  String get awardWorkouts50Name;

  /// No description provided for @awardWorkouts50Line.
  ///
  /// In en, this message translates to:
  /// **'Fifty sessions behind you.'**
  String get awardWorkouts50Line;

  /// No description provided for @awardHours50Name.
  ///
  /// In en, this message translates to:
  /// **'Fifty hours'**
  String get awardHours50Name;

  /// No description provided for @awardHours50Line.
  ///
  /// In en, this message translates to:
  /// **'Fifty hours inside the gym.'**
  String get awardHours50Line;

  /// No description provided for @awardsTitle.
  ///
  /// In en, this message translates to:
  /// **'Medals'**
  String get awardsTitle;

  /// No description provided for @yearTitle.
  ///
  /// In en, this message translates to:
  /// **'Your year'**
  String get yearTitle;

  /// No description provided for @yearBestMonth.
  ///
  /// In en, this message translates to:
  /// **'Best month'**
  String get yearBestMonth;

  /// No description provided for @yearMonths.
  ///
  /// In en, this message translates to:
  /// **'months'**
  String get yearMonths;

  /// No description provided for @awardSpinHint.
  ///
  /// In en, this message translates to:
  /// **'Drag the medal to spin it'**
  String get awardSpinHint;

  /// No description provided for @awardUnlocked.
  ///
  /// In en, this message translates to:
  /// **'New achievement unlocked'**
  String get awardUnlocked;

  /// No description provided for @awardNice.
  ///
  /// In en, this message translates to:
  /// **'Awesome!'**
  String get awardNice;

  /// No description provided for @awardSaveImage.
  ///
  /// In en, this message translates to:
  /// **'Save image'**
  String get awardSaveImage;

  /// No description provided for @awardSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved to your gallery'**
  String get awardSaved;

  /// No description provided for @awardStreak7Name.
  ///
  /// In en, this message translates to:
  /// **'Seven days'**
  String get awardStreak7Name;

  /// No description provided for @awardStreak7Line.
  ///
  /// In en, this message translates to:
  /// **'A full week without missing a day.'**
  String get awardStreak7Line;

  /// No description provided for @awardStreak30Name.
  ///
  /// In en, this message translates to:
  /// **'Thirty days'**
  String get awardStreak30Name;

  /// No description provided for @awardStreak30Line.
  ///
  /// In en, this message translates to:
  /// **'A month straight. This is a habit now.'**
  String get awardStreak30Line;

  /// No description provided for @awardWorkouts100Name.
  ///
  /// In en, this message translates to:
  /// **'One hundred workouts'**
  String get awardWorkouts100Name;

  /// No description provided for @awardWorkouts100Line.
  ///
  /// In en, this message translates to:
  /// **'A hundred sessions logged, start to finish.'**
  String get awardWorkouts100Line;

  /// No description provided for @awardTonnes100Name.
  ///
  /// In en, this message translates to:
  /// **'One hundred tonnes'**
  String get awardTonnes100Name;

  /// No description provided for @awardTonnes100Line.
  ///
  /// In en, this message translates to:
  /// **'Everything you have lifted adds up to 100,000 kg.'**
  String get awardTonnes100Line;

  /// No description provided for @awardSets1000Name.
  ///
  /// In en, this message translates to:
  /// **'A thousand sets'**
  String get awardSets1000Name;

  /// No description provided for @awardSets1000Line.
  ///
  /// In en, this message translates to:
  /// **'One set at a time, a thousand of them.'**
  String get awardSets1000Line;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @pickBadge.
  ///
  /// In en, this message translates to:
  /// **'Badge'**
  String get pickBadge;

  /// No description provided for @statWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get statWorkouts;

  /// No description provided for @statTrained.
  ///
  /// In en, this message translates to:
  /// **'Trained'**
  String get statTrained;

  /// No description provided for @statSets.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get statSets;

  /// No description provided for @statLifted.
  ///
  /// In en, this message translates to:
  /// **'Lifted'**
  String get statLifted;

  /// No description provided for @statStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get statStreak;

  /// No description provided for @statDays.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get statDays;

  /// No description provided for @unitHours.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get unitHours;

  /// No description provided for @unitDays.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get unitDays;

  /// No description provided for @snapshots.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get snapshots;

  /// No description provided for @snapNow.
  ///
  /// In en, this message translates to:
  /// **'Take one'**
  String get snapNow;

  /// No description provided for @addCover.
  ///
  /// In en, this message translates to:
  /// **'Add a cover'**
  String get addCover;

  /// No description provided for @addTodayWidget.
  ///
  /// In en, this message translates to:
  /// **'Today done or not'**
  String get addTodayWidget;

  /// No description provided for @photosCard.
  ///
  /// In en, this message translates to:
  /// **'Your photos'**
  String get photosCard;

  /// No description provided for @handleLabel.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get handleLabel;

  /// No description provided for @setupTitle.
  ///
  /// In en, this message translates to:
  /// **'Fill these in and the rest of the page fills itself'**
  String get setupTitle;

  /// No description provided for @setupHint.
  ///
  /// In en, this message translates to:
  /// **'Every number here comes from what you log. Nothing is sent anywhere.'**
  String get setupHint;

  /// No description provided for @setupWorkout.
  ///
  /// In en, this message translates to:
  /// **'Log your first workout'**
  String get setupWorkout;

  /// No description provided for @setupWeight.
  ///
  /// In en, this message translates to:
  /// **'Write down your body weight'**
  String get setupWeight;

  /// No description provided for @setupMeasures.
  ///
  /// In en, this message translates to:
  /// **'Take your measurements'**
  String get setupMeasures;

  /// No description provided for @setupPhoto.
  ///
  /// In en, this message translates to:
  /// **'Take your first progress photo'**
  String get setupPhoto;

  /// No description provided for @progressTitle.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressTitle;

  /// No description provided for @tileVolume30.
  ///
  /// In en, this message translates to:
  /// **'Lifted · 30 days'**
  String get tileVolume30;

  /// No description provided for @tileAddWeight.
  ///
  /// In en, this message translates to:
  /// **'Add yours'**
  String get tileAddWeight;

  /// No description provided for @heatToneTitle.
  ///
  /// In en, this message translates to:
  /// **'Heat colour'**
  String get heatToneTitle;

  /// No description provided for @heatToneHint.
  ///
  /// In en, this message translates to:
  /// **'Only changes how the grid and the body are painted.'**
  String get heatToneHint;

  /// No description provided for @thisWeekTitle.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get thisWeekTitle;

  /// No description provided for @momentsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get momentsEmptyTitle;

  /// No description provided for @deletePhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this photo?'**
  String get deletePhotoTitle;

  /// No description provided for @deletePhotoBody.
  ///
  /// In en, this message translates to:
  /// **'It goes for good.'**
  String get deletePhotoBody;

  /// No description provided for @awardsEarned.
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get awardsEarned;

  /// No description provided for @awardsLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get awardsLocked;

  /// No description provided for @awardStreak100Name.
  ///
  /// In en, this message translates to:
  /// **'One hundred days'**
  String get awardStreak100Name;

  /// No description provided for @awardWorkouts10Name.
  ///
  /// In en, this message translates to:
  /// **'Ten workouts'**
  String get awardWorkouts10Name;

  /// No description provided for @awardWorkouts10Line.
  ///
  /// In en, this message translates to:
  /// **'The first ten are the ones that decide it.'**
  String get awardWorkouts10Line;

  /// No description provided for @awardWorkouts365Name.
  ///
  /// In en, this message translates to:
  /// **'Three hundred and sixty-five'**
  String get awardWorkouts365Name;

  /// No description provided for @awardWorkouts365Line.
  ///
  /// In en, this message translates to:
  /// **'A workout for every day of a year, logged one by one.'**
  String get awardWorkouts365Line;

  /// No description provided for @awardFood1Name.
  ///
  /// In en, this message translates to:
  /// **'First bite'**
  String get awardFood1Name;

  /// No description provided for @awardFood1Line.
  ///
  /// In en, this message translates to:
  /// **'Your first meal logged.'**
  String get awardFood1Line;

  /// No description provided for @awardFood7Name.
  ///
  /// In en, this message translates to:
  /// **'A week on the plate'**
  String get awardFood7Name;

  /// No description provided for @awardFood7Line.
  ///
  /// In en, this message translates to:
  /// **'Food logged on seven different days.'**
  String get awardFood7Line;

  /// No description provided for @awardWater30Name.
  ///
  /// In en, this message translates to:
  /// **'Well watered'**
  String get awardWater30Name;

  /// No description provided for @awardWater30Line.
  ///
  /// In en, this message translates to:
  /// **'Water logged on thirty different days.'**
  String get awardWater30Line;

  /// No description provided for @awardFood30Name.
  ///
  /// In en, this message translates to:
  /// **'Kitchen habit'**
  String get awardFood30Name;

  /// No description provided for @awardFood30Line.
  ///
  /// In en, this message translates to:
  /// **'Food logged on thirty different days.'**
  String get awardFood30Line;

  /// No description provided for @awardFood100Name.
  ///
  /// In en, this message translates to:
  /// **'Fuel keeper'**
  String get awardFood100Name;

  /// No description provided for @awardFood100Line.
  ///
  /// In en, this message translates to:
  /// **'A hundred days of meals logged.'**
  String get awardFood100Line;

  /// No description provided for @awardKm5Name.
  ///
  /// In en, this message translates to:
  /// **'First 5K'**
  String get awardKm5Name;

  /// No description provided for @awardKm5Line.
  ///
  /// In en, this message translates to:
  /// **'Five kilometres of cardio in total.'**
  String get awardKm5Line;

  /// No description provided for @awardKm21Name.
  ///
  /// In en, this message translates to:
  /// **'Half marathon'**
  String get awardKm21Name;

  /// No description provided for @awardKm21Line.
  ///
  /// In en, this message translates to:
  /// **'Twenty-one kilometres covered in total.'**
  String get awardKm21Line;

  /// No description provided for @awardKm42Name.
  ///
  /// In en, this message translates to:
  /// **'Marathon'**
  String get awardKm42Name;

  /// No description provided for @awardKm42Line.
  ///
  /// In en, this message translates to:
  /// **'A full marathon of distance, piece by piece.'**
  String get awardKm42Line;

  /// No description provided for @awardKm100Name.
  ///
  /// In en, this message translates to:
  /// **'The hundred'**
  String get awardKm100Name;

  /// No description provided for @awardKm100Line.
  ///
  /// In en, this message translates to:
  /// **'A hundred kilometres behind you.'**
  String get awardKm100Line;

  /// No description provided for @awardKm250Name.
  ///
  /// In en, this message translates to:
  /// **'Long road'**
  String get awardKm250Name;

  /// No description provided for @awardKm250Line.
  ///
  /// In en, this message translates to:
  /// **'Two hundred and fifty kilometres covered.'**
  String get awardKm250Line;

  /// No description provided for @awardStreak365Name.
  ///
  /// In en, this message translates to:
  /// **'A whole year'**
  String get awardStreak365Name;

  /// No description provided for @awardStreak365Line.
  ///
  /// In en, this message translates to:
  /// **'A streak of 365 days. Few ever get here.'**
  String get awardStreak365Line;

  /// No description provided for @awardWorkouts500Name.
  ///
  /// In en, this message translates to:
  /// **'Five hundred'**
  String get awardWorkouts500Name;

  /// No description provided for @awardWorkouts500Line.
  ///
  /// In en, this message translates to:
  /// **'Five hundred workouts logged.'**
  String get awardWorkouts500Line;

  /// No description provided for @awardWorkouts1000Name.
  ///
  /// In en, this message translates to:
  /// **'The thousand'**
  String get awardWorkouts1000Name;

  /// No description provided for @awardWorkouts1000Line.
  ///
  /// In en, this message translates to:
  /// **'A thousand workouts. A life of training.'**
  String get awardWorkouts1000Line;

  /// No description provided for @awardTonnes1000Name.
  ///
  /// In en, this message translates to:
  /// **'A thousand tonnes'**
  String get awardTonnes1000Name;

  /// No description provided for @awardTonnes1000Line.
  ///
  /// In en, this message translates to:
  /// **'A million kilos lifted across your sets.'**
  String get awardTonnes1000Line;

  /// No description provided for @awardHours500Name.
  ///
  /// In en, this message translates to:
  /// **'Five hundred hours'**
  String get awardHours500Name;

  /// No description provided for @awardHours500Line.
  ///
  /// In en, this message translates to:
  /// **'Five hundred hours of training on the clock.'**
  String get awardHours500Line;

  /// No description provided for @awardRecords100Name.
  ///
  /// In en, this message translates to:
  /// **'Record hunter'**
  String get awardRecords100Name;

  /// No description provided for @awardRecords100Line.
  ///
  /// In en, this message translates to:
  /// **'A hundred personal records broken.'**
  String get awardRecords100Line;

  /// No description provided for @awardHeavyDayName.
  ///
  /// In en, this message translates to:
  /// **'Heavy day'**
  String get awardHeavyDayName;

  /// No description provided for @awardHeavyDayLine.
  ///
  /// In en, this message translates to:
  /// **'Ten tonnes moved in a single workout.'**
  String get awardHeavyDayLine;

  /// No description provided for @awardEarlyBirdName.
  ///
  /// In en, this message translates to:
  /// **'Early bird'**
  String get awardEarlyBirdName;

  /// No description provided for @awardEarlyBirdLine.
  ///
  /// In en, this message translates to:
  /// **'Twenty-five workouts started before 7 am.'**
  String get awardEarlyBirdLine;

  /// No description provided for @awardExercises75Name.
  ///
  /// In en, this message translates to:
  /// **'Explorer'**
  String get awardExercises75Name;

  /// No description provided for @awardExercises75Line.
  ///
  /// In en, this message translates to:
  /// **'Seventy-five different exercises trained.'**
  String get awardExercises75Line;

  /// No description provided for @awardSets10000Name.
  ///
  /// In en, this message translates to:
  /// **'Ten thousand'**
  String get awardSets10000Name;

  /// No description provided for @awardSets10000Line.
  ///
  /// In en, this message translates to:
  /// **'Ten thousand sets finished, one at a time.'**
  String get awardSets10000Line;

  /// No description provided for @awardWinterName.
  ///
  /// In en, this message translates to:
  /// **'Winter edition'**
  String get awardWinterName;

  /// No description provided for @awardWinterLine.
  ///
  /// In en, this message translates to:
  /// **'Five workouts between 20 December and 6 January. Only while winter lasts.'**
  String get awardWinterLine;

  /// No description provided for @awardFirstRunName.
  ///
  /// In en, this message translates to:
  /// **'First steps out'**
  String get awardFirstRunName;

  /// No description provided for @awardFirstRunLine.
  ///
  /// In en, this message translates to:
  /// **'Log your first run.'**
  String get awardFirstRunLine;

  /// No description provided for @awardFirstSportName.
  ///
  /// In en, this message translates to:
  /// **'Game on'**
  String get awardFirstSportName;

  /// No description provided for @awardFirstSportLine.
  ///
  /// In en, this message translates to:
  /// **'Log your first sport, swim or ride.'**
  String get awardFirstSportLine;

  /// No description provided for @awardWeekGoal1Name.
  ///
  /// In en, this message translates to:
  /// **'Goal week'**
  String get awardWeekGoal1Name;

  /// No description provided for @awardWeekGoal1Line.
  ///
  /// In en, this message translates to:
  /// **'Reach your weekly goal once.'**
  String get awardWeekGoal1Line;

  /// No description provided for @awardWeekGoal4Name.
  ///
  /// In en, this message translates to:
  /// **'Four good weeks'**
  String get awardWeekGoal4Name;

  /// No description provided for @awardWeekGoal4Line.
  ///
  /// In en, this message translates to:
  /// **'Reach your weekly goal in 4 weeks.'**
  String get awardWeekGoal4Line;

  /// No description provided for @awardWeekGoal12Name.
  ///
  /// In en, this message translates to:
  /// **'Season of effort'**
  String get awardWeekGoal12Name;

  /// No description provided for @awardWeekGoal12Line.
  ///
  /// In en, this message translates to:
  /// **'Reach your weekly goal in 12 weeks.'**
  String get awardWeekGoal12Line;

  /// No description provided for @awardWeekGoal52Name.
  ///
  /// In en, this message translates to:
  /// **'A year of goals'**
  String get awardWeekGoal52Name;

  /// No description provided for @awardWeekGoal52Line.
  ///
  /// In en, this message translates to:
  /// **'Reach your weekly goal in 52 weeks.'**
  String get awardWeekGoal52Line;

  /// No description provided for @awardRestWeek1Name.
  ///
  /// In en, this message translates to:
  /// **'Well balanced'**
  String get awardRestWeek1Name;

  /// No description provided for @awardRestWeek1Line.
  ///
  /// In en, this message translates to:
  /// **'A week with your goal reached and at least one rest day.'**
  String get awardRestWeek1Line;

  /// No description provided for @awardRestWeek12Name.
  ///
  /// In en, this message translates to:
  /// **'Rest is training'**
  String get awardRestWeek12Name;

  /// No description provided for @awardRestWeek12Line.
  ///
  /// In en, this message translates to:
  /// **'12 weeks with your goal reached and at least one rest day.'**
  String get awardRestWeek12Line;

  /// No description provided for @awardRecords10Name.
  ///
  /// In en, this message translates to:
  /// **'Stronger again'**
  String get awardRecords10Name;

  /// No description provided for @awardRecords10Line.
  ///
  /// In en, this message translates to:
  /// **'Beat your own records 10 times.'**
  String get awardRecords10Line;

  /// No description provided for @awardRecords50Name.
  ///
  /// In en, this message translates to:
  /// **'On the rise'**
  String get awardRecords50Name;

  /// No description provided for @awardRecords50Line.
  ///
  /// In en, this message translates to:
  /// **'Beat your own records 50 times.'**
  String get awardRecords50Line;

  /// No description provided for @awardRuns10Name.
  ///
  /// In en, this message translates to:
  /// **'Regular runner'**
  String get awardRuns10Name;

  /// No description provided for @awardRuns10Line.
  ///
  /// In en, this message translates to:
  /// **'Log 10 runs.'**
  String get awardRuns10Line;

  /// No description provided for @awardRuns50Name.
  ///
  /// In en, this message translates to:
  /// **'Road friend'**
  String get awardRuns50Name;

  /// No description provided for @awardRuns50Line.
  ///
  /// In en, this message translates to:
  /// **'Log 50 runs.'**
  String get awardRuns50Line;

  /// No description provided for @awardCardio10hName.
  ///
  /// In en, this message translates to:
  /// **'Big engine'**
  String get awardCardio10hName;

  /// No description provided for @awardCardio10hLine.
  ///
  /// In en, this message translates to:
  /// **'Spend 10 hours on cardio and sports.'**
  String get awardCardio10hLine;

  /// No description provided for @awardBadminton10Name.
  ///
  /// In en, this message translates to:
  /// **'Smash regular'**
  String get awardBadminton10Name;

  /// No description provided for @awardBadminton10Line.
  ///
  /// In en, this message translates to:
  /// **'Play badminton 10 times.'**
  String get awardBadminton10Line;

  /// No description provided for @awardFootball10Name.
  ///
  /// In en, this message translates to:
  /// **'Team player'**
  String get awardFootball10Name;

  /// No description provided for @awardFootball10Line.
  ///
  /// In en, this message translates to:
  /// **'Play football 10 times.'**
  String get awardFootball10Line;

  /// No description provided for @awardSwim10Name.
  ///
  /// In en, this message translates to:
  /// **'Water lover'**
  String get awardSwim10Name;

  /// No description provided for @awardSwim10Line.
  ///
  /// In en, this message translates to:
  /// **'Swim 10 times.'**
  String get awardSwim10Line;

  /// No description provided for @awardRide10Name.
  ///
  /// In en, this message translates to:
  /// **'On two wheels'**
  String get awardRide10Name;

  /// No description provided for @awardRide10Line.
  ///
  /// In en, this message translates to:
  /// **'Go cycling 10 times.'**
  String get awardRide10Line;

  /// No description provided for @awardWalk10Name.
  ///
  /// In en, this message translates to:
  /// **'Happy walker'**
  String get awardWalk10Name;

  /// No description provided for @awardWalk10Line.
  ///
  /// In en, this message translates to:
  /// **'Walk or hike 10 times.'**
  String get awardWalk10Line;

  /// No description provided for @awardSports3Name.
  ///
  /// In en, this message translates to:
  /// **'Mix it up'**
  String get awardSports3Name;

  /// No description provided for @awardSports3Line.
  ///
  /// In en, this message translates to:
  /// **'Try 3 different sports. Running, walking and cycling count.'**
  String get awardSports3Line;

  /// No description provided for @awardSports5Name.
  ///
  /// In en, this message translates to:
  /// **'All rounder'**
  String get awardSports5Name;

  /// No description provided for @awardSports5Line.
  ///
  /// In en, this message translates to:
  /// **'Try 5 different sports.'**
  String get awardSports5Line;

  /// No description provided for @awardSports10Name.
  ///
  /// In en, this message translates to:
  /// **'Play everything'**
  String get awardSports10Name;

  /// No description provided for @awardSports10Line.
  ///
  /// In en, this message translates to:
  /// **'Try 10 different sports.'**
  String get awardSports10Line;

  /// No description provided for @awardWater7Name.
  ///
  /// In en, this message translates to:
  /// **'Sip by sip'**
  String get awardWater7Name;

  /// No description provided for @awardWater7Line.
  ///
  /// In en, this message translates to:
  /// **'Log water on 7 days.'**
  String get awardWater7Line;

  /// No description provided for @awardProtein7Name.
  ///
  /// In en, this message translates to:
  /// **'Protein week'**
  String get awardProtein7Name;

  /// No description provided for @awardProtein7Line.
  ///
  /// In en, this message translates to:
  /// **'Reach your protein target on 7 days.'**
  String get awardProtein7Line;

  /// No description provided for @awardProtein30Name.
  ///
  /// In en, this message translates to:
  /// **'Well fuelled'**
  String get awardProtein30Name;

  /// No description provided for @awardProtein30Line.
  ///
  /// In en, this message translates to:
  /// **'Reach your protein target on 30 days.'**
  String get awardProtein30Line;

  /// No description provided for @awardFood365Name.
  ///
  /// In en, this message translates to:
  /// **'Food diary'**
  String get awardFood365Name;

  /// No description provided for @awardFood365Line.
  ///
  /// In en, this message translates to:
  /// **'Log your food on 365 days.'**
  String get awardFood365Line;

  /// No description provided for @awardSleep7Name.
  ///
  /// In en, this message translates to:
  /// **'Sleep notes'**
  String get awardSleep7Name;

  /// No description provided for @awardSleep7Line.
  ///
  /// In en, this message translates to:
  /// **'Log 7 nights of sleep.'**
  String get awardSleep7Line;

  /// No description provided for @awardSleep30Name.
  ///
  /// In en, this message translates to:
  /// **'Night keeper'**
  String get awardSleep30Name;

  /// No description provided for @awardSleep30Line.
  ///
  /// In en, this message translates to:
  /// **'Log 30 nights of sleep.'**
  String get awardSleep30Line;

  /// No description provided for @awardRested7Name.
  ///
  /// In en, this message translates to:
  /// **'Rested'**
  String get awardRested7Name;

  /// No description provided for @awardRested7Line.
  ///
  /// In en, this message translates to:
  /// **'Sleep 7 hours or more on 7 nights.'**
  String get awardRested7Line;

  /// No description provided for @awardRested30Name.
  ///
  /// In en, this message translates to:
  /// **'Deeply rested'**
  String get awardRested30Name;

  /// No description provided for @awardRested30Line.
  ///
  /// In en, this message translates to:
  /// **'Sleep 7 hours or more on 30 nights.'**
  String get awardRested30Line;

  /// No description provided for @awardMood1Name.
  ///
  /// In en, this message translates to:
  /// **'Check in'**
  String get awardMood1Name;

  /// No description provided for @awardMood1Line.
  ///
  /// In en, this message translates to:
  /// **'Note how you feel for the first time.'**
  String get awardMood1Line;

  /// No description provided for @awardMood7Name.
  ///
  /// In en, this message translates to:
  /// **'Listening in'**
  String get awardMood7Name;

  /// No description provided for @awardMood7Line.
  ///
  /// In en, this message translates to:
  /// **'Note your mood on 7 days.'**
  String get awardMood7Line;

  /// No description provided for @awardMood30Name.
  ///
  /// In en, this message translates to:
  /// **'Self aware'**
  String get awardMood30Name;

  /// No description provided for @awardMood30Line.
  ///
  /// In en, this message translates to:
  /// **'Note your mood on 30 days.'**
  String get awardMood30Line;

  /// No description provided for @awardRecovery1Name.
  ///
  /// In en, this message translates to:
  /// **'Take a breath'**
  String get awardRecovery1Name;

  /// No description provided for @awardRecovery1Line.
  ///
  /// In en, this message translates to:
  /// **'Log a sauna, cold or breathing session.'**
  String get awardRecovery1Line;

  /// No description provided for @awardRecovery25Name.
  ///
  /// In en, this message translates to:
  /// **'Recovery habit'**
  String get awardRecovery25Name;

  /// No description provided for @awardRecovery25Line.
  ///
  /// In en, this message translates to:
  /// **'Log 25 recovery sessions.'**
  String get awardRecovery25Line;

  /// No description provided for @awardSauna10Name.
  ///
  /// In en, this message translates to:
  /// **'Warm regular'**
  String get awardSauna10Name;

  /// No description provided for @awardSauna10Line.
  ///
  /// In en, this message translates to:
  /// **'Log 10 sauna sessions.'**
  String get awardSauna10Line;

  /// No description provided for @awardCold10Name.
  ///
  /// In en, this message translates to:
  /// **'Cool head'**
  String get awardCold10Name;

  /// No description provided for @awardCold10Line.
  ///
  /// In en, this message translates to:
  /// **'Log 10 cold sessions.'**
  String get awardCold10Line;

  /// No description provided for @awardBreath10Name.
  ///
  /// In en, this message translates to:
  /// **'Calm lungs'**
  String get awardBreath10Name;

  /// No description provided for @awardBreath10Line.
  ///
  /// In en, this message translates to:
  /// **'Log 10 breathing sessions.'**
  String get awardBreath10Line;

  /// No description provided for @awardWeigh1Name.
  ///
  /// In en, this message translates to:
  /// **'Starting point'**
  String get awardWeigh1Name;

  /// No description provided for @awardWeigh1Line.
  ///
  /// In en, this message translates to:
  /// **'Log your weight for the first time.'**
  String get awardWeigh1Line;

  /// No description provided for @awardWeighWeeks12Name.
  ///
  /// In en, this message translates to:
  /// **'Keeping track'**
  String get awardWeighWeeks12Name;

  /// No description provided for @awardWeighWeeks12Line.
  ///
  /// In en, this message translates to:
  /// **'Log your weight in 12 different weeks.'**
  String get awardWeighWeeks12Line;

  /// No description provided for @awardMeasure5Name.
  ///
  /// In en, this message translates to:
  /// **'By the tape'**
  String get awardMeasure5Name;

  /// No description provided for @awardMeasure5Line.
  ///
  /// In en, this message translates to:
  /// **'Take body measurements on 5 days.'**
  String get awardMeasure5Line;

  /// No description provided for @awardPhoto1Name.
  ///
  /// In en, this message translates to:
  /// **'First picture'**
  String get awardPhoto1Name;

  /// No description provided for @awardPhoto1Line.
  ///
  /// In en, this message translates to:
  /// **'Add your first progress photo.'**
  String get awardPhoto1Line;

  /// No description provided for @awardPhoto6Name.
  ///
  /// In en, this message translates to:
  /// **'Photo journey'**
  String get awardPhoto6Name;

  /// No description provided for @awardPhoto6Line.
  ///
  /// In en, this message translates to:
  /// **'Add progress photos in 6 different months.'**
  String get awardPhoto6Line;

  /// No description provided for @awardExercises25Name.
  ///
  /// In en, this message translates to:
  /// **'Curious'**
  String get awardExercises25Name;

  /// No description provided for @awardExercises25Line.
  ///
  /// In en, this message translates to:
  /// **'Try 25 different exercises.'**
  String get awardExercises25Line;

  /// No description provided for @awardMuscles8Name.
  ///
  /// In en, this message translates to:
  /// **'Wide reach'**
  String get awardMuscles8Name;

  /// No description provided for @awardMuscles8Line.
  ///
  /// In en, this message translates to:
  /// **'Train 8 muscle groups in one week.'**
  String get awardMuscles8Line;

  /// No description provided for @awardMusclesAllName.
  ///
  /// In en, this message translates to:
  /// **'Head to toe'**
  String get awardMusclesAllName;

  /// No description provided for @awardMusclesAllLine.
  ///
  /// In en, this message translates to:
  /// **'Train all 14 muscle groups in one week.'**
  String get awardMusclesAllLine;

  /// No description provided for @awardSplitWeekName.
  ///
  /// In en, this message translates to:
  /// **'As planned'**
  String get awardSplitWeekName;

  /// No description provided for @awardSplitWeekLine.
  ///
  /// In en, this message translates to:
  /// **'Train on every day of your plan for a full week.'**
  String get awardSplitWeekLine;

  /// No description provided for @awardSplitMonthName.
  ///
  /// In en, this message translates to:
  /// **'Stuck to it'**
  String get awardSplitMonthName;

  /// No description provided for @awardSplitMonthLine.
  ///
  /// In en, this message translates to:
  /// **'Follow your plan for 4 weeks in a row.'**
  String get awardSplitMonthLine;

  /// No description provided for @awardPlaces2Name.
  ///
  /// In en, this message translates to:
  /// **'New ground'**
  String get awardPlaces2Name;

  /// No description provided for @awardPlaces2Line.
  ///
  /// In en, this message translates to:
  /// **'Save 2 places where you train.'**
  String get awardPlaces2Line;

  /// No description provided for @awardNewYearName.
  ///
  /// In en, this message translates to:
  /// **'Fresh start'**
  String get awardNewYearName;

  /// No description provided for @awardNewYearLine.
  ///
  /// In en, this message translates to:
  /// **'Work out on 1 January.'**
  String get awardNewYearLine;

  /// No description provided for @awardBirthdayName.
  ///
  /// In en, this message translates to:
  /// **'Birthday strong'**
  String get awardBirthdayName;

  /// No description provided for @awardBirthdayLine.
  ///
  /// In en, this message translates to:
  /// **'Work out on your birthday.'**
  String get awardBirthdayLine;

  /// No description provided for @awardWeekend10Name.
  ///
  /// In en, this message translates to:
  /// **'Weekend mover'**
  String get awardWeekend10Name;

  /// No description provided for @awardWeekend10Line.
  ///
  /// In en, this message translates to:
  /// **'Work out 10 times on a weekend.'**
  String get awardWeekend10Line;

  /// No description provided for @awardComebackName.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get awardComebackName;

  /// No description provided for @awardComebackLine.
  ///
  /// In en, this message translates to:
  /// **'Return after a break of two weeks or more.'**
  String get awardComebackLine;

  /// No description provided for @awardNightOwlName.
  ///
  /// In en, this message translates to:
  /// **'Evening regular'**
  String get awardNightOwlName;

  /// No description provided for @awardNightOwlLine.
  ///
  /// In en, this message translates to:
  /// **'Start 10 workouts between 8 and 11 in the evening.'**
  String get awardNightOwlLine;

  /// No description provided for @awardFive40Name.
  ///
  /// In en, this message translates to:
  /// **'5K under 40'**
  String get awardFive40Name;

  /// No description provided for @awardFive40Line.
  ///
  /// In en, this message translates to:
  /// **'Run 5 km in under 40 minutes.'**
  String get awardFive40Line;

  /// No description provided for @awardFive35Name.
  ///
  /// In en, this message translates to:
  /// **'5K under 35'**
  String get awardFive35Name;

  /// No description provided for @awardFive35Line.
  ///
  /// In en, this message translates to:
  /// **'Run 5 km in under 35 minutes.'**
  String get awardFive35Line;

  /// No description provided for @awardFive30Name.
  ///
  /// In en, this message translates to:
  /// **'5K under 30'**
  String get awardFive30Name;

  /// No description provided for @awardFive30Line.
  ///
  /// In en, this message translates to:
  /// **'Run 5 km in under 30 minutes.'**
  String get awardFive30Line;

  /// No description provided for @awardFive25Name.
  ///
  /// In en, this message translates to:
  /// **'5K under 25'**
  String get awardFive25Name;

  /// No description provided for @awardFive25Line.
  ///
  /// In en, this message translates to:
  /// **'Run 5 km in under 25 minutes.'**
  String get awardFive25Line;

  /// No description provided for @awardLong5Name.
  ///
  /// In en, this message translates to:
  /// **'Five in one go'**
  String get awardLong5Name;

  /// No description provided for @awardLong5Line.
  ///
  /// In en, this message translates to:
  /// **'Cover 5 km in a single run.'**
  String get awardLong5Line;

  /// No description provided for @awardLong10Name.
  ///
  /// In en, this message translates to:
  /// **'Ten in one go'**
  String get awardLong10Name;

  /// No description provided for @awardLong10Line.
  ///
  /// In en, this message translates to:
  /// **'Cover 10 km in a single run.'**
  String get awardLong10Line;

  /// No description provided for @awardLong15Name.
  ///
  /// In en, this message translates to:
  /// **'Long hauler'**
  String get awardLong15Name;

  /// No description provided for @awardLong15Line.
  ///
  /// In en, this message translates to:
  /// **'Cover 15 km in a single run.'**
  String get awardLong15Line;

  /// No description provided for @medalCatStart.
  ///
  /// In en, this message translates to:
  /// **'Getting started'**
  String get medalCatStart;

  /// No description provided for @medalCatConsistency.
  ///
  /// In en, this message translates to:
  /// **'Consistency'**
  String get medalCatConsistency;

  /// No description provided for @medalCatStrength.
  ///
  /// In en, this message translates to:
  /// **'Strength'**
  String get medalCatStrength;

  /// No description provided for @medalCatCardio.
  ///
  /// In en, this message translates to:
  /// **'Running and cardio'**
  String get medalCatCardio;

  /// No description provided for @medalCatSports.
  ///
  /// In en, this message translates to:
  /// **'Sports'**
  String get medalCatSports;

  /// No description provided for @medalCatFood.
  ///
  /// In en, this message translates to:
  /// **'Food and water'**
  String get medalCatFood;

  /// No description provided for @medalCatSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get medalCatSleep;

  /// No description provided for @medalCatMind.
  ///
  /// In en, this message translates to:
  /// **'Mind and mood'**
  String get medalCatMind;

  /// No description provided for @medalCatRecovery.
  ///
  /// In en, this message translates to:
  /// **'Recovery'**
  String get medalCatRecovery;

  /// No description provided for @medalCatBody.
  ///
  /// In en, this message translates to:
  /// **'Body tracking'**
  String get medalCatBody;

  /// No description provided for @medalCatExplorer.
  ///
  /// In en, this message translates to:
  /// **'Explorer'**
  String get medalCatExplorer;

  /// No description provided for @medalCatSpecial.
  ///
  /// In en, this message translates to:
  /// **'Special days'**
  String get medalCatSpecial;

  /// No description provided for @medalCatBests.
  ///
  /// In en, this message translates to:
  /// **'Personal bests'**
  String get medalCatBests;

  /// No description provided for @medalsNext.
  ///
  /// In en, this message translates to:
  /// **'Next up'**
  String get medalsNext;

  /// No description provided for @medalsAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get medalsAll;

  /// No description provided for @medalsOf.
  ///
  /// In en, this message translates to:
  /// **'{won} of {total}'**
  String medalsOf(int won, int total);

  /// No description provided for @medalsSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'{n} new medals'**
  String medalsSummaryTitle(int n);

  /// No description provided for @medalsSummaryLine.
  ///
  /// In en, this message translates to:
  /// **'All that effort added up. Here is what you earned.'**
  String get medalsSummaryLine;

  /// No description provided for @medalsSummaryMore.
  ///
  /// In en, this message translates to:
  /// **'and {n} more'**
  String medalsSummaryMore(int n);

  /// No description provided for @medalsSummarySee.
  ///
  /// In en, this message translates to:
  /// **'See my medals'**
  String get medalsSummarySee;

  /// No description provided for @medalMoreWorkouts.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more workout} other{{n} more workouts}}'**
  String medalMoreWorkouts(int n);

  /// No description provided for @medalMoreDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more day} other{{n} more days}}'**
  String medalMoreDays(int n);

  /// No description provided for @medalMoreStreakDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more day in your streak} other{{n} more days in your streak}}'**
  String medalMoreStreakDays(int n);

  /// No description provided for @medalMoreSets.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more set} other{{n} more sets}}'**
  String medalMoreSets(int n);

  /// No description provided for @medalMoreHours.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more hour} other{{n} more hours}}'**
  String medalMoreHours(int n);

  /// No description provided for @medalMoreKm.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more km} other{{n} more km}}'**
  String medalMoreKm(int n);

  /// No description provided for @medalMoreRecords.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more record to beat} other{{n} more records to beat}}'**
  String medalMoreRecords(int n);

  /// No description provided for @medalMoreRuns.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more run} other{{n} more runs}}'**
  String medalMoreRuns(int n);

  /// No description provided for @medalMoreSessions.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more session} other{{n} more sessions}}'**
  String medalMoreSessions(int n);

  /// No description provided for @medalMoreGames.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more game} other{{n} more games}}'**
  String medalMoreGames(int n);

  /// No description provided for @medalMoreSwims.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more swim} other{{n} more swims}}'**
  String medalMoreSwims(int n);

  /// No description provided for @medalMoreRides.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more ride} other{{n} more rides}}'**
  String medalMoreRides(int n);

  /// No description provided for @medalMoreWalks.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more walk} other{{n} more walks}}'**
  String medalMoreWalks(int n);

  /// No description provided for @medalMoreSports.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more sport to try} other{{n} more sports to try}}'**
  String medalMoreSports(int n);

  /// No description provided for @medalMoreWeeks.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more week} other{{n} more weeks}}'**
  String medalMoreWeeks(int n);

  /// No description provided for @medalMoreNights.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more night} other{{n} more nights}}'**
  String medalMoreNights(int n);

  /// No description provided for @medalMoreMuscles.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more muscle group in one week} other{{n} more muscle groups in one week}}'**
  String medalMoreMuscles(int n);

  /// No description provided for @medalMoreExercises.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 new exercise to try} other{{n} new exercises to try}}'**
  String medalMoreExercises(int n);

  /// No description provided for @medalMorePlaces.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more place} other{{n} more places}}'**
  String medalMorePlaces(int n);

  /// No description provided for @medalMoreMonths.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more month} other{{n} more months}}'**
  String medalMoreMonths(int n);

  /// No description provided for @medalMoreFoodDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more day of food logged} other{{n} more days of food logged}}'**
  String medalMoreFoodDays(int n);

  /// No description provided for @medalMoreWaterDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more day of water logged} other{{n} more days of water logged}}'**
  String medalMoreWaterDays(int n);

  /// No description provided for @medalMoreProteinDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more day on your protein target} other{{n} more days on your protein target}}'**
  String medalMoreProteinDays(int n);

  /// No description provided for @medalMoreMoodDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more day of mood notes} other{{n} more days of mood notes}}'**
  String medalMoreMoodDays(int n);

  /// No description provided for @medalMoreRestWeeks.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more balanced week} other{{n} more balanced weeks}}'**
  String medalMoreRestWeeks(int n);

  /// No description provided for @medalMoreGoalWeeks.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more week on your goal} other{{n} more weeks on your goal}}'**
  String medalMoreGoalWeeks(int n);

  /// No description provided for @medalMoreLifted.
  ///
  /// In en, this message translates to:
  /// **'{amount} more to lift'**
  String medalMoreLifted(String amount);

  /// No description provided for @festiveSetting.
  ///
  /// In en, this message translates to:
  /// **'Christmas'**
  String get festiveSetting;

  /// No description provided for @festiveSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Snow, a hat and lights until 6 January'**
  String get festiveSettingHint;

  /// No description provided for @festiveEve.
  ///
  /// In en, this message translates to:
  /// **'Christmas Eve'**
  String get festiveEve;

  /// No description provided for @festiveChristmas.
  ///
  /// In en, this message translates to:
  /// **'Christmas Day'**
  String get festiveChristmas;

  /// No description provided for @festiveNewYearsEve.
  ///
  /// In en, this message translates to:
  /// **'New Year\'s Eve'**
  String get festiveNewYearsEve;

  /// No description provided for @festiveNewYear.
  ///
  /// In en, this message translates to:
  /// **'New Year\'s Day'**
  String get festiveNewYear;

  /// No description provided for @festiveKings.
  ///
  /// In en, this message translates to:
  /// **'Epiphany'**
  String get festiveKings;

  /// No description provided for @yearCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Your {year}'**
  String yearCardTitle(String year);

  /// No description provided for @awardTonnes10Name.
  ///
  /// In en, this message translates to:
  /// **'Ten tonnes'**
  String get awardTonnes10Name;

  /// No description provided for @awardTonnes10Line.
  ///
  /// In en, this message translates to:
  /// **'Ten thousand kilos have gone through your hands.'**
  String get awardTonnes10Line;

  /// No description provided for @awardHours100Name.
  ///
  /// In en, this message translates to:
  /// **'One hundred hours'**
  String get awardHours100Name;

  /// No description provided for @awardHours100Line.
  ///
  /// In en, this message translates to:
  /// **'A hundred hours under the bar, stopwatch in hand.'**
  String get awardHours100Line;

  /// No description provided for @awardWonOn.
  ///
  /// In en, this message translates to:
  /// **'Earned on {date}'**
  String awardWonOn(String date);

  /// No description provided for @badgeName.
  ///
  /// In en, this message translates to:
  /// **'{id, select, gold{Gold} blue{Blue} green{Green} other{Badge}}'**
  String badgeName(String id);

  /// No description provided for @memberSince.
  ///
  /// In en, this message translates to:
  /// **'Since {date}'**
  String memberSince(String date);

  /// No description provided for @levelShort.
  ///
  /// In en, this message translates to:
  /// **'Level {n}'**
  String levelShort(int n);

  /// No description provided for @levelToNext.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 workout to level {next}} other{{n} workouts to level {next}}}'**
  String levelToNext(int n, int next);

  /// No description provided for @heightCm.
  ///
  /// In en, this message translates to:
  /// **'{n} cm'**
  String heightCm(int n);

  /// No description provided for @heatToneName.
  ///
  /// In en, this message translates to:
  /// **'{id, select, ember{Ember} green{Green} blue{Blue} mono{Grey} muscle{By muscle} other{Colour}}'**
  String heatToneName(String id);

  /// No description provided for @setsThisWeek.
  ///
  /// In en, this message translates to:
  /// **'{n} sets'**
  String setsThisWeek(int n);

  /// No description provided for @weekOfGoal.
  ///
  /// In en, this message translates to:
  /// **'{n} of {goal} this week'**
  String weekOfGoal(int n, int goal);

  /// No description provided for @momentCount.
  ///
  /// In en, this message translates to:
  /// **'{n} photos'**
  String momentCount(int n);

  /// No description provided for @photosSelected.
  ///
  /// In en, this message translates to:
  /// **'{n} selected'**
  String photosSelected(int n);

  /// No description provided for @deletePhotosTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {n} photos?'**
  String deletePhotosTitle(int n);

  /// No description provided for @momentsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Snap the gym, the whiteboard, a plate setup. Anything you want to remember. They stay on the phone and only you see them.'**
  String get momentsEmptyHint;

  /// No description provided for @awardStreak100Line.
  ///
  /// In en, this message translates to:
  /// **'A hundred days in a row. That is not motivation any more, that is who you are.'**
  String get awardStreak100Line;

  /// No description provided for @coverLabel.
  ///
  /// In en, this message translates to:
  /// **'COVER'**
  String get coverLabel;

  /// No description provided for @removeCover.
  ///
  /// In en, this message translates to:
  /// **'Remove cover'**
  String get removeCover;

  /// No description provided for @startTitle.
  ///
  /// In en, this message translates to:
  /// **'Start workout'**
  String get startTitle;

  /// No description provided for @logTitle.
  ///
  /// In en, this message translates to:
  /// **'Log a workout'**
  String get logTitle;

  /// No description provided for @logHint.
  ///
  /// In en, this message translates to:
  /// **'No timer, just fill in what you did.'**
  String get logHint;

  /// No description provided for @orStartFrom.
  ///
  /// In en, this message translates to:
  /// **'Or start from'**
  String get orStartFrom;

  /// No description provided for @pickExercisesOption.
  ///
  /// In en, this message translates to:
  /// **'Pick exercises'**
  String get pickExercisesOption;

  /// No description provided for @chooseFocusOption.
  ///
  /// In en, this message translates to:
  /// **'Choose a focus'**
  String get chooseFocusOption;

  /// No description provided for @plannedRoutine.
  ///
  /// In en, this message translates to:
  /// **'PLANNED'**
  String get plannedRoutine;

  /// No description provided for @logWorkoutAction.
  ///
  /// In en, this message translates to:
  /// **'LOG A WORKOUT'**
  String get logWorkoutAction;

  /// No description provided for @logging.
  ///
  /// In en, this message translates to:
  /// **'LOGGING'**
  String get logging;

  /// No description provided for @placesLabel.
  ///
  /// In en, this message translates to:
  /// **'My places'**
  String get placesLabel;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @deleteSet.
  ///
  /// In en, this message translates to:
  /// **'Delete set'**
  String get deleteSet;

  /// No description provided for @setDeleted.
  ///
  /// In en, this message translates to:
  /// **'Set deleted'**
  String get setDeleted;

  /// No description provided for @removeWarmup.
  ///
  /// In en, this message translates to:
  /// **'Remove warm-up'**
  String get removeWarmup;

  /// No description provided for @addWeightAction.
  ///
  /// In en, this message translates to:
  /// **'Add weight'**
  String get addWeightAction;

  /// No description provided for @workoutOverview.
  ///
  /// In en, this message translates to:
  /// **'This workout'**
  String get workoutOverview;

  /// No description provided for @allExercisesShort.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allExercisesShort;

  /// No description provided for @setsDoneOf.
  ///
  /// In en, this message translates to:
  /// **'{done}/{total} sets'**
  String setsDoneOf(int done, int total);

  /// No description provided for @nowLabel.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get nowLabel;

  /// No description provided for @deleteWorkout.
  ///
  /// In en, this message translates to:
  /// **'Delete workout'**
  String get deleteWorkout;

  /// No description provided for @deleteWorkoutBody.
  ///
  /// In en, this message translates to:
  /// **'This workout and all its sets will be removed from your history.'**
  String get deleteWorkoutBody;

  /// No description provided for @themeAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get themeAuto;

  /// No description provided for @themeAutoHint.
  ///
  /// In en, this message translates to:
  /// **'Follows your phone'**
  String get themeAutoHint;

  /// No description provided for @demoSizeTitle.
  ///
  /// In en, this message translates to:
  /// **'Exercise demo while training'**
  String get demoSizeTitle;

  /// No description provided for @demoLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get demoLarge;

  /// No description provided for @demoSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get demoSmall;

  /// No description provided for @demoOff.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get demoOff;

  /// No description provided for @demoLoopTitle.
  ///
  /// In en, this message translates to:
  /// **'Demo animation'**
  String get demoLoopTitle;

  /// No description provided for @demoLoopAlways.
  ///
  /// In en, this message translates to:
  /// **'Loop'**
  String get demoLoopAlways;

  /// No description provided for @demoLoopShort.
  ///
  /// In en, this message translates to:
  /// **'10 seconds'**
  String get demoLoopShort;

  /// No description provided for @demoLoopHint.
  ///
  /// In en, this message translates to:
  /// **'Plays for about 10 seconds and stops on the starting pose. Tap the demo to watch it again.'**
  String get demoLoopHint;

  /// No description provided for @alarmStyleTitle.
  ///
  /// In en, this message translates to:
  /// **'When rest ends'**
  String get alarmStyleTitle;

  /// No description provided for @alarmStyleLoud.
  ///
  /// In en, this message translates to:
  /// **'Always ring'**
  String get alarmStyleLoud;

  /// No description provided for @alarmStyleQuiet.
  ///
  /// In en, this message translates to:
  /// **'Follow silent mode'**
  String get alarmStyleQuiet;

  /// No description provided for @alarmStyleVibrate.
  ///
  /// In en, this message translates to:
  /// **'Vibrate only'**
  String get alarmStyleVibrate;

  /// No description provided for @alarmStyleHint.
  ///
  /// In en, this message translates to:
  /// **'Always ring uses the alarm volume, even on silent. Follow silent mode uses the notification volume and just vibrates when your phone is muted.'**
  String get alarmStyleHint;

  /// No description provided for @suggestedPicks.
  ///
  /// In en, this message translates to:
  /// **'Suggested for you'**
  String get suggestedPicks;

  /// No description provided for @moreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get moreOptions;

  /// No description provided for @suggestInWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Suggest in quick workouts'**
  String get suggestInWorkouts;

  /// No description provided for @suggestInWorkoutsHint.
  ///
  /// In en, this message translates to:
  /// **'Off keeps it out of the picks made for you. You can still add it by hand.'**
  String get suggestInWorkoutsHint;

  /// No description provided for @onbPlaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Where do you train?'**
  String get onbPlaceTitle;

  /// No description provided for @onbPlaceWhy.
  ///
  /// In en, this message translates to:
  /// **'Pick every place you train. We\'ll only suggest what you can do in each one.'**
  String get onbPlaceWhy;

  /// No description provided for @onbPlaceGear.
  ///
  /// In en, this message translates to:
  /// **'What do you have there?'**
  String get onbPlaceGear;

  /// No description provided for @distanceCol.
  ///
  /// In en, this message translates to:
  /// **'DISTANCE ({unit})'**
  String distanceCol(String unit);

  /// No description provided for @timeCol.
  ///
  /// In en, this message translates to:
  /// **'TIME'**
  String get timeCol;

  /// No description provided for @timePerSideCol.
  ///
  /// In en, this message translates to:
  /// **'TIME / SIDE'**
  String get timePerSideCol;

  /// No description provided for @timeMinutesTitle.
  ///
  /// In en, this message translates to:
  /// **'Time (minutes)'**
  String get timeMinutesTitle;

  /// No description provided for @timeSecondsTitle.
  ///
  /// In en, this message translates to:
  /// **'Time (seconds)'**
  String get timeSecondsTitle;

  /// No description provided for @distanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Distance ({unit})'**
  String distanceTitle(String unit);

  /// No description provided for @holdLabel.
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get holdLabel;

  /// No description provided for @stopLabel.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stopLabel;

  /// No description provided for @startHold.
  ///
  /// In en, this message translates to:
  /// **'Start · {time}'**
  String startHold(String time);

  /// No description provided for @exerciseTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Log by'**
  String get exerciseTypeLabel;

  /// No description provided for @typeReps.
  ///
  /// In en, this message translates to:
  /// **'Reps & weight'**
  String get typeReps;

  /// No description provided for @typeTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get typeTime;

  /// No description provided for @typeCardio.
  ///
  /// In en, this message translates to:
  /// **'Distance & time'**
  String get typeCardio;

  /// No description provided for @exerciseTypeHint.
  ///
  /// In en, this message translates to:
  /// **'Cardio like running or swimming logs distance and time. Holds like a plank log time.'**
  String get exerciseTypeHint;

  /// No description provided for @howToLabel.
  ///
  /// In en, this message translates to:
  /// **'How to (optional)'**
  String get howToLabel;

  /// No description provided for @howToHint.
  ///
  /// In en, this message translates to:
  /// **'One step per line'**
  String get howToHint;

  /// No description provided for @editExercise.
  ///
  /// In en, this message translates to:
  /// **'Edit exercise'**
  String get editExercise;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @noStepsYet.
  ///
  /// In en, this message translates to:
  /// **'No steps yet. Write your own so you remember how you do it.'**
  String get noStepsYet;

  /// No description provided for @addSteps.
  ///
  /// In en, this message translates to:
  /// **'Write the steps'**
  String get addSteps;

  /// No description provided for @setTypeRestPause.
  ///
  /// In en, this message translates to:
  /// **'Rest-pause'**
  String get setTypeRestPause;

  /// No description provided for @setTypeNormalInfo.
  ///
  /// In en, this message translates to:
  /// **'A regular set. It counts toward total lifted and records.'**
  String get setTypeNormalInfo;

  /// No description provided for @setTypeWarmupInfo.
  ///
  /// In en, this message translates to:
  /// **'Light sets to get ready. They don\'t count toward total lifted or records.'**
  String get setTypeWarmupInfo;

  /// No description provided for @setTypeDropInfo.
  ///
  /// In en, this message translates to:
  /// **'Straight after a set, lower the weight and keep going without resting.'**
  String get setTypeDropInfo;

  /// No description provided for @setThen.
  ///
  /// In en, this message translates to:
  /// **'then {parts}'**
  String setThen(String parts);

  /// No description provided for @wentLighter.
  ///
  /// In en, this message translates to:
  /// **'Went lighter'**
  String get wentLighter;

  /// No description provided for @wentLighterAgain.
  ///
  /// In en, this message translates to:
  /// **'Lighter again'**
  String get wentLighterAgain;

  /// No description provided for @wentLighterInSet.
  ///
  /// In en, this message translates to:
  /// **'Went lighter in set {n}'**
  String wentLighterInSet(int n);

  /// No description provided for @moreHelpInSet.
  ///
  /// In en, this message translates to:
  /// **'Took more help in set {n}'**
  String moreHelpInSet(int n);

  /// No description provided for @wentLighterInfo.
  ///
  /// In en, this message translates to:
  /// **'Same set, less weight. It still counts as one set.'**
  String get wentLighterInfo;

  /// No description provided for @moreHelpPart.
  ///
  /// In en, this message translates to:
  /// **'Took more help'**
  String get moreHelpPart;

  /// No description provided for @moreHelpAgain.
  ///
  /// In en, this message translates to:
  /// **'More help again'**
  String get moreHelpAgain;

  /// No description provided for @partThen.
  ///
  /// In en, this message translates to:
  /// **'then'**
  String get partThen;

  /// No description provided for @partRemoved.
  ///
  /// In en, this message translates to:
  /// **'Lighter part removed'**
  String get partRemoved;

  /// No description provided for @removePart.
  ///
  /// In en, this message translates to:
  /// **'Remove the lighter part'**
  String get removePart;

  /// No description provided for @partEachSide.
  ///
  /// In en, this message translates to:
  /// **'Reps, each side'**
  String get partEachSide;

  /// No description provided for @partGroup.
  ///
  /// In en, this message translates to:
  /// **'Set {n}, lighter part {p}'**
  String partGroup(int n, int p);

  /// No description provided for @hintLast.
  ///
  /// In en, this message translates to:
  /// **'Last time: {what}.'**
  String hintLast(String what);

  /// No description provided for @hintLastSets.
  ///
  /// In en, this message translates to:
  /// **'{kg}, {sets} × {reps}'**
  String hintLastSets(String kg, int sets, int reps);

  /// No description provided for @hintFirstUp.
  ///
  /// In en, this message translates to:
  /// **'Try {kg} for the first set, about {reps} reps. Then {base}.'**
  String hintFirstUp(String kg, int reps, String base);

  /// No description provided for @hintOnlyUp.
  ///
  /// In en, this message translates to:
  /// **'Try {kg} for about {reps} reps.'**
  String hintOnlyUp(String kg, int reps);

  /// No description provided for @hintAllUp.
  ///
  /// In en, this message translates to:
  /// **'Try {kg} for every set, about {reps} reps.'**
  String hintAllUp(String kg, int reps);

  /// No description provided for @hintMoreReps.
  ///
  /// In en, this message translates to:
  /// **'Stay at {kg} and try one or two more reps.'**
  String hintMoreReps(String kg);

  /// No description provided for @hintMoreRepsBody.
  ///
  /// In en, this message translates to:
  /// **'Try one or two more reps.'**
  String get hintMoreRepsBody;

  /// No description provided for @hintSame.
  ///
  /// In en, this message translates to:
  /// **'The same again is a good plan today.'**
  String get hintSame;

  /// No description provided for @hintPain.
  ///
  /// In en, this message translates to:
  /// **'You wrote about pain last time. Go lighter, or swap this exercise. Stop if it hurts.'**
  String get hintPain;

  /// No description provided for @hintGoLighter.
  ///
  /// In en, this message translates to:
  /// **'Go lighter'**
  String get hintGoLighter;

  /// No description provided for @hintDoFewer.
  ///
  /// In en, this message translates to:
  /// **'Fewer reps'**
  String get hintDoFewer;

  /// No description provided for @hintFirstUpMixed.
  ///
  /// In en, this message translates to:
  /// **'Try {kg} for the first set, about {reps} reps. The other sets as last time.'**
  String hintFirstUpMixed(String kg, int reps);

  /// No description provided for @hintMoreRepsMixed.
  ///
  /// In en, this message translates to:
  /// **'Keep your weights and try one or two more reps.'**
  String get hintMoreRepsMixed;

  /// No description provided for @hintLighterMixed.
  ///
  /// In en, this message translates to:
  /// **'Take one step less weight in every set today.'**
  String get hintLighterMixed;

  /// No description provided for @hintBackMixed.
  ///
  /// In en, this message translates to:
  /// **'Welcome back. Start lighter in every set and see how it feels.'**
  String get hintBackMixed;

  /// No description provided for @hintShortFirst.
  ///
  /// In en, this message translates to:
  /// **'{kg} × {reps}, then {base}'**
  String hintShortFirst(String kg, int reps, String base);

  /// No description provided for @hintShortSet.
  ///
  /// In en, this message translates to:
  /// **'First set: {kg} × {reps}'**
  String hintShortSet(String kg, int reps);

  /// No description provided for @hintShortAll.
  ///
  /// In en, this message translates to:
  /// **'{kg} × {reps} in every set'**
  String hintShortAll(String kg, int reps);

  /// No description provided for @hintShortReps.
  ///
  /// In en, this message translates to:
  /// **'1 or 2 more reps'**
  String get hintShortReps;

  /// No description provided for @hintShortSame.
  ///
  /// In en, this message translates to:
  /// **'Same as last time'**
  String get hintShortSame;

  /// No description provided for @hintShortLighter.
  ///
  /// In en, this message translates to:
  /// **'Lighter today: {kg}'**
  String hintShortLighter(String kg);

  /// No description provided for @hintShortLighterMixed.
  ///
  /// In en, this message translates to:
  /// **'One step lighter today'**
  String get hintShortLighterMixed;

  /// No description provided for @hintShortFewer.
  ///
  /// In en, this message translates to:
  /// **'2 reps fewer in each set'**
  String get hintShortFewer;

  /// No description provided for @hintShortBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back: {kg}'**
  String hintShortBack(String kg);

  /// No description provided for @hintShortBackEasy.
  ///
  /// In en, this message translates to:
  /// **'Welcome back: start easy'**
  String get hintShortBackEasy;

  /// No description provided for @hintShortPain.
  ///
  /// In en, this message translates to:
  /// **'You wrote about pain last time'**
  String get hintShortPain;

  /// No description provided for @slimEnergy.
  ///
  /// In en, this message translates to:
  /// **'Energy?'**
  String get slimEnergy;

  /// No description provided for @slimWarm.
  ///
  /// In en, this message translates to:
  /// **'Warm up'**
  String get slimWarm;

  /// No description provided for @slimAdded.
  ///
  /// In en, this message translates to:
  /// **'1 added'**
  String get slimAdded;

  /// No description provided for @broughtTitle.
  ///
  /// In en, this message translates to:
  /// **'Added from last time'**
  String get broughtTitle;

  /// No description provided for @leftSlim.
  ///
  /// In en, this message translates to:
  /// **'Not done last time: {names}'**
  String leftSlim(String names);

  /// No description provided for @lighterAsk.
  ///
  /// In en, this message translates to:
  /// **'Went lighter in set {n}?'**
  String lighterAsk(int n);

  /// No description provided for @lighterAskAgain.
  ///
  /// In en, this message translates to:
  /// **'Even lighter in set {n}?'**
  String lighterAskAgain(int n);

  /// No description provided for @helpAsk.
  ///
  /// In en, this message translates to:
  /// **'Took more help in set {n}?'**
  String helpAsk(int n);

  /// No description provided for @partCapped.
  ///
  /// In en, this message translates to:
  /// **'A lighter part cannot be heavier than {kg}'**
  String partCapped(String kg);

  /// No description provided for @partCappedHelp.
  ///
  /// In en, this message translates to:
  /// **'This part needs at least {kg} of help'**
  String partCappedHelp(String kg);

  /// No description provided for @exerciseDone.
  ///
  /// In en, this message translates to:
  /// **'This exercise is done'**
  String get exerciseDone;

  /// No description provided for @tickAllExercises.
  ///
  /// In en, this message translates to:
  /// **'Tick all {n} exercises as done'**
  String tickAllExercises(int n);

  /// No description provided for @tickedExercises.
  ///
  /// In en, this message translates to:
  /// **'{n} exercises ticked'**
  String tickedExercises(int n);

  /// No description provided for @finishAskOpen.
  ///
  /// In en, this message translates to:
  /// **'Finish this workout?'**
  String get finishAskOpen;

  /// No description provided for @finishAllSets.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Save the {n} set as done} other{Save all {n} sets as done}}'**
  String finishAllSets(int n);

  /// No description provided for @finishOtherSets.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Save the other set as done too} other{Save the other {n} sets as done too}}'**
  String finishOtherSets(int n);

  /// No description provided for @finishUntouched.
  ///
  /// In en, this message translates to:
  /// **'That includes {names}, where nothing is ticked.'**
  String finishUntouched(String names);

  /// No description provided for @heroFirst.
  ///
  /// In en, this message translates to:
  /// **'Your first workout'**
  String get heroFirst;

  /// No description provided for @heroFirstMoves.
  ///
  /// In en, this message translates to:
  /// **'{n} easy moves for the whole body, no equipment'**
  String heroFirstMoves(int n);

  /// No description provided for @heroFirstStep.
  ///
  /// In en, this message translates to:
  /// **'Workout {n} of 3'**
  String heroFirstStep(int n);

  /// No description provided for @heroNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal suggestions'**
  String get heroNormal;

  /// No description provided for @easyPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'New to barbells?'**
  String get easyPlanTitle;

  /// No description provided for @easyPlanBody.
  ///
  /// In en, this message translates to:
  /// **'This plan uses barbells. You can start with dumbbells and machines instead. The moves stay the same.'**
  String get easyPlanBody;

  /// No description provided for @easyPlanYes.
  ///
  /// In en, this message translates to:
  /// **'Use dumbbells and machines'**
  String get easyPlanYes;

  /// No description provided for @easyPlanNo.
  ///
  /// In en, this message translates to:
  /// **'Keep the barbells'**
  String get easyPlanNo;

  /// No description provided for @factTryShort.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{You did {n} rep} other{You did {n} reps}} with {kg} last time. A few more reps with less weight first will help.'**
  String factTryShort(int n, String kg);

  /// No description provided for @hintLighter.
  ///
  /// In en, this message translates to:
  /// **'Take {kg} today.'**
  String hintLighter(String kg);

  /// No description provided for @hintFewer.
  ///
  /// In en, this message translates to:
  /// **'Keep the weight and do 2 reps fewer in each set today.'**
  String get hintFewer;

  /// No description provided for @hintFewerBody.
  ///
  /// In en, this message translates to:
  /// **'Do 2 reps fewer in each set today.'**
  String get hintFewerBody;

  /// No description provided for @hintBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back. Start with {kg} and see how it feels.'**
  String hintBack(String kg);

  /// No description provided for @hintBackReps.
  ///
  /// In en, this message translates to:
  /// **'Welcome back. Do fewer reps and see how it feels.'**
  String get hintBackReps;

  /// No description provided for @hintRuleSame.
  ///
  /// In en, this message translates to:
  /// **'Your plan goes up today. Staying at {kg} is fine too.'**
  String hintRuleSame(String kg);

  /// No description provided for @hintRuleSameReps.
  ///
  /// In en, this message translates to:
  /// **'Your plan asks for more today. The same as last time is fine too.'**
  String get hintRuleSameReps;

  /// No description provided for @hintHelp.
  ///
  /// In en, this message translates to:
  /// **'{kg} of help'**
  String hintHelp(String kg);

  /// No description provided for @hintNoWeight.
  ///
  /// In en, this message translates to:
  /// **'no extra weight'**
  String get hintNoWeight;

  /// No description provided for @hintUse.
  ///
  /// In en, this message translates to:
  /// **'Use this'**
  String get hintUse;

  /// No description provided for @hintNotToday.
  ///
  /// In en, this message translates to:
  /// **'Not today'**
  String get hintNotToday;

  /// No description provided for @hintOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get hintOk;

  /// No description provided for @hintWhy.
  ///
  /// In en, this message translates to:
  /// **'Why?'**
  String get hintWhy;

  /// No description provided for @hintUsed.
  ///
  /// In en, this message translates to:
  /// **'Numbers changed'**
  String get hintUsed;

  /// No description provided for @hintEnergyAsk.
  ///
  /// In en, this message translates to:
  /// **'How is your energy today?'**
  String get hintEnergyAsk;

  /// No description provided for @hintEnergySkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get hintEnergySkip;

  /// No description provided for @hintWhyTitle.
  ///
  /// In en, this message translates to:
  /// **'Why this hint'**
  String get hintWhyTitle;

  /// No description provided for @hintWhyFoot.
  ///
  /// In en, this message translates to:
  /// **'Only a suggestion from simple rules. You know your body best.'**
  String get hintWhyFoot;

  /// No description provided for @hintUnknown.
  ///
  /// In en, this message translates to:
  /// **'Not known, so not used: {list}.'**
  String hintUnknown(String list);

  /// No description provided for @hintUnknownSleep.
  ///
  /// In en, this message translates to:
  /// **'sleep'**
  String get hintUnknownSleep;

  /// No description provided for @hintUnknownEnergy.
  ///
  /// In en, this message translates to:
  /// **'mood and energy'**
  String get hintUnknownEnergy;

  /// No description provided for @hintUnknownFood.
  ///
  /// In en, this message translates to:
  /// **'food'**
  String get hintUnknownFood;

  /// No description provided for @hintUnknownWeight.
  ///
  /// In en, this message translates to:
  /// **'body weight changes'**
  String get hintUnknownWeight;

  /// No description provided for @hintTurnOff.
  ///
  /// In en, this message translates to:
  /// **'Turn these hints off'**
  String get hintTurnOff;

  /// No description provided for @hintsOffToast.
  ///
  /// In en, this message translates to:
  /// **'Weight hints are off'**
  String get hintsOffToast;

  /// No description provided for @hintsOffToastSub.
  ///
  /// In en, this message translates to:
  /// **'Settings, Training turns them back on'**
  String get hintsOffToastSub;

  /// No description provided for @weightHintsSetting.
  ///
  /// In en, this message translates to:
  /// **'Weight hints'**
  String get weightHintsSetting;

  /// No description provided for @weightHintsHint.
  ///
  /// In en, this message translates to:
  /// **'What to try next, from last time, sleep and energy'**
  String get weightHintsHint;

  /// No description provided for @factAllReps.
  ///
  /// In en, this message translates to:
  /// **'You reached {n} reps in every set last time.'**
  String factAllReps(int n);

  /// No description provided for @factRoomLeft.
  ///
  /// In en, this message translates to:
  /// **'You had reps left in every set last time.'**
  String get factRoomLeft;

  /// No description provided for @factNotAllReps.
  ///
  /// In en, this message translates to:
  /// **'Not every set reached {n} reps yet. Reps first, then weight.'**
  String factNotAllReps(int n);

  /// No description provided for @factTryWorked.
  ///
  /// In en, this message translates to:
  /// **'{kg} went well last time: {n} reps.'**
  String factTryWorked(String kg, int n);

  /// No description provided for @factTryAgain.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{You did {n} rep} other{You did {n} reps}} with {kg} last time. Aim for one more.'**
  String factTryAgain(String kg, int n);

  /// No description provided for @factTwoTries.
  ///
  /// In en, this message translates to:
  /// **'{kg} did not move forward twice. A few more reps first will help.'**
  String factTwoTries(String kg);

  /// No description provided for @factBigStep.
  ///
  /// In en, this message translates to:
  /// **'The next weight is {n}% heavier, a big jump. So only one set.'**
  String factBigStep(int n);

  /// No description provided for @factBigStepReps.
  ///
  /// In en, this message translates to:
  /// **'The next weight is {n}% heavier, a big jump. More reps first make it easier.'**
  String factBigStepReps(int n);

  /// No description provided for @factNoStep.
  ///
  /// In en, this message translates to:
  /// **'There is no next weight on your list, so add reps.'**
  String get factNoStep;

  /// No description provided for @factSleptLess.
  ///
  /// In en, this message translates to:
  /// **'You slept {hours}, less than your usual {usual}.'**
  String factSleptLess(String hours, String usual);

  /// No description provided for @factSleptLessAvg.
  ///
  /// In en, this message translates to:
  /// **'You slept about {hours} a night, less than your usual {usual}.'**
  String factSleptLessAvg(String hours, String usual);

  /// No description provided for @factSleptLessNoUsual.
  ///
  /// In en, this message translates to:
  /// **'You slept {hours}. Your usual is not known yet, so 7 h is used.'**
  String factSleptLessNoUsual(String hours);

  /// No description provided for @factSleptFine.
  ///
  /// In en, this message translates to:
  /// **'Your sleep looks fine: {hours}.'**
  String factSleptFine(String hours);

  /// No description provided for @factLowEnergy.
  ///
  /// In en, this message translates to:
  /// **'You said your energy is low.'**
  String get factLowEnergy;

  /// No description provided for @factGoodEnergy.
  ///
  /// In en, this message translates to:
  /// **'You said your energy is good.'**
  String get factGoodEnergy;

  /// No description provided for @factLowMood.
  ///
  /// In en, this message translates to:
  /// **'You said you feel low.'**
  String get factLowMood;

  /// No description provided for @factGoodMood.
  ///
  /// In en, this message translates to:
  /// **'You said you feel good.'**
  String get factGoodMood;

  /// No description provided for @factFeltTired.
  ///
  /// In en, this message translates to:
  /// **'You noted tired, sore, pain or a bad night.'**
  String get factFeltTired;

  /// No description provided for @factMuscleTired.
  ///
  /// In en, this message translates to:
  /// **'Still recovering from the last workout: {muscle}.'**
  String factMuscleTired(String muscle);

  /// No description provided for @factMuscleRested.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Trained yesterday: {muscle}.} other{Trained {n} days ago: {muscle}.}}'**
  String factMuscleRested(int n, String muscle);

  /// No description provided for @factLegsBusy.
  ///
  /// In en, this message translates to:
  /// **'Your legs did a run or a sport in the last days.'**
  String get factLegsBusy;

  /// No description provided for @factLosingFast.
  ///
  /// In en, this message translates to:
  /// **'Your weight is going down fairly fast.'**
  String get factLosingFast;

  /// No description provided for @factAteLittle.
  ///
  /// In en, this message translates to:
  /// **'You logged less food than planned yesterday.'**
  String get factAteLittle;

  /// No description provided for @factBreakLong.
  ///
  /// In en, this message translates to:
  /// **'Your last workout was {n} days ago.'**
  String factBreakLong(int n);

  /// No description provided for @factLiftLongAgo.
  ///
  /// In en, this message translates to:
  /// **'You last did this exercise {n} days ago.'**
  String factLiftLongAgo(int n);

  /// No description provided for @factLater.
  ///
  /// In en, this message translates to:
  /// **'It comes later in the workout than last time, so a rep or two less is normal.'**
  String get factLater;

  /// No description provided for @factOffSick.
  ///
  /// In en, this message translates to:
  /// **'You marked a sick day recently.'**
  String get factOffSick;

  /// No description provided for @factOffInjury.
  ///
  /// In en, this message translates to:
  /// **'You marked an injury recently.'**
  String get factOffInjury;

  /// No description provided for @factPlanSteady.
  ///
  /// In en, this message translates to:
  /// **'Because of your answers in My plan, this hint never adds weight.'**
  String get factPlanSteady;

  /// No description provided for @factPainNote.
  ///
  /// In en, this message translates to:
  /// **'Your last note for this exercise mentions pain.'**
  String get factPainNote;

  /// No description provided for @setTypeFailureInfo.
  ///
  /// In en, this message translates to:
  /// **'Keep going until you can\'t do another clean rep. Log the reps you actually did.'**
  String get setTypeFailureInfo;

  /// No description provided for @setTypeRestPauseInfo.
  ///
  /// In en, this message translates to:
  /// **'Rest 10 to 20 seconds after the set, then squeeze out a few more reps.'**
  String get setTypeRestPauseInfo;

  /// No description provided for @planFormatNotes.
  ///
  /// In en, this message translates to:
  /// **'Use the exercise names exactly as they appear in the list. \"sets\", \"reps\" (a number or a range like \"8-12\"), \"weight\" (in the unit given), \"rest\" in seconds and \"days\" are optional. For exercises marked cardio or time in the list, use \"time\" (seconds, or like \"30:00\") and \"distance\" (in km) instead of \"reps\"; to give each set its own values, list them in \"plan\", one entry per set with its own \"reps\" and \"weight\". \"type\" marks the kind of set: \"warmup\", \"drop\", \"failure\", \"restpause\" or \"cluster\"; on the exercise it applies to all its working sets, inside \"plan\" to that set only. \"superset\": true links an exercise with the next one, \"jumpset\": true does the same with a rest in between. For several weeks, group the routines inside \"weeks\" like the second example.'**
  String get planFormatNotes;

  /// No description provided for @planSets.
  ///
  /// In en, this message translates to:
  /// **'Plan sets'**
  String get planSets;

  /// No description provided for @planSetsHint.
  ///
  /// In en, this message translates to:
  /// **'Choose the type, reps and weight of each set. Leave the weight on Auto to start from your last session.'**
  String get planSetsHint;

  /// No description provided for @planHintReps.
  ///
  /// In en, this message translates to:
  /// **'Choose the type and reps of each set. Auto starts from your last session.'**
  String get planHintReps;

  /// No description provided for @planHintTime.
  ///
  /// In en, this message translates to:
  /// **'Choose the type and time of each set. Auto starts from your last session.'**
  String get planHintTime;

  /// No description provided for @planHintTimeWeight.
  ///
  /// In en, this message translates to:
  /// **'Choose the type, time and weight of each set. Auto starts from your last session.'**
  String get planHintTimeWeight;

  /// No description provided for @planHintCardio.
  ///
  /// In en, this message translates to:
  /// **'Choose the distance and time of each set. Auto starts from your last session.'**
  String get planHintCardio;

  /// No description provided for @timeOnly.
  ///
  /// In en, this message translates to:
  /// **'Time only'**
  String get timeOnly;

  /// No description provided for @autoValue.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get autoValue;

  /// No description provided for @clearPlan.
  ///
  /// In en, this message translates to:
  /// **'Clear plan'**
  String get clearPlan;

  /// No description provided for @shareRoutine.
  ///
  /// In en, this message translates to:
  /// **'Share routine'**
  String get shareRoutine;

  /// No description provided for @shareWeek.
  ///
  /// In en, this message translates to:
  /// **'Share my week'**
  String get shareWeek;

  /// No description provided for @shareWeekHint.
  ///
  /// In en, this message translates to:
  /// **'All your routines and the day each one is on.'**
  String get shareWeekHint;

  /// No description provided for @shareMessage.
  ///
  /// In en, this message translates to:
  /// **'{name}: open the file with StrideLift to add it.'**
  String shareMessage(String name);

  /// No description provided for @importRoutines.
  ///
  /// In en, this message translates to:
  /// **'Import routines'**
  String get importRoutines;

  /// No description provided for @importPasteHint.
  ///
  /// In en, this message translates to:
  /// **'Paste a routine here: one shared from StrideLift, an AI answer, JSON or CSV.'**
  String get importPasteHint;

  /// No description provided for @pasteAction.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get pasteAction;

  /// No description provided for @routineCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 routine} other{{n} routines}}'**
  String routineCount(int n);

  /// No description provided for @useTheirSchedule.
  ///
  /// In en, this message translates to:
  /// **'Also use its weekly schedule'**
  String get useTheirSchedule;

  /// No description provided for @useTheirScheduleHint.
  ///
  /// In en, this message translates to:
  /// **'The days it brings replace what you have planned on them.'**
  String get useTheirScheduleHint;

  /// No description provided for @addToMyRoutines.
  ///
  /// In en, this message translates to:
  /// **'Add to my routines'**
  String get addToMyRoutines;

  /// No description provided for @routinesAdded.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 routine added} other{{n} routines added}}'**
  String routinesAdded(int n);

  /// No description provided for @nothingToImport.
  ///
  /// In en, this message translates to:
  /// **'Nothing here StrideLift can import'**
  String get nothingToImport;

  /// No description provided for @aiStepCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy the request. It carries your exercise list and the format StrideLift reads.'**
  String get aiStepCopy;

  /// No description provided for @aiStepAsk.
  ///
  /// In en, this message translates to:
  /// **'Paste it into any AI and say what you want: days per week, goal, how many weeks.'**
  String get aiStepAsk;

  /// No description provided for @aiStepPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste its answer below and import it. No file needed.'**
  String get aiStepPaste;

  /// No description provided for @copyForAi.
  ///
  /// In en, this message translates to:
  /// **'Copy for the AI'**
  String get copyForAi;

  /// No description provided for @copiedDone.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copiedDone;

  /// No description provided for @aiPasteHint.
  ///
  /// In en, this message translates to:
  /// **'Paste the AI\'s answer here'**
  String get aiPasteHint;

  /// No description provided for @importAction.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get importAction;

  /// No description provided for @showFormat.
  ///
  /// In en, this message translates to:
  /// **'See the format'**
  String get showFormat;

  /// No description provided for @shareAsFile.
  ///
  /// In en, this message translates to:
  /// **'Share as a file'**
  String get shareAsFile;

  /// No description provided for @recoveryTab.
  ///
  /// In en, this message translates to:
  /// **'Recovery'**
  String get recoveryTab;

  /// No description provided for @recoveryOverall.
  ///
  /// In en, this message translates to:
  /// **'Body {pct}% recovered'**
  String recoveryOverall(int pct);

  /// No description provided for @recoveryAllFresh.
  ///
  /// In en, this message translates to:
  /// **'Everything is recovered. Good day to train anything.'**
  String get recoveryAllFresh;

  /// No description provided for @recoveryStill.
  ///
  /// In en, this message translates to:
  /// **'Still recovering: {muscles}'**
  String recoveryStill(String muscles);

  /// No description provided for @recoveryTired.
  ///
  /// In en, this message translates to:
  /// **'Fatigued'**
  String get recoveryTired;

  /// No description provided for @recoveryFresh.
  ///
  /// In en, this message translates to:
  /// **'Fresh'**
  String get recoveryFresh;

  /// No description provided for @recoveryHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a muscle to see how it is doing, or to say how it feels.'**
  String get recoveryHint;

  /// No description provided for @recoveryPct.
  ///
  /// In en, this message translates to:
  /// **'{pct}% recovered'**
  String recoveryPct(int pct);

  /// No description provided for @readyInHours.
  ///
  /// In en, this message translates to:
  /// **'ready in ~{h} h'**
  String readyInHours(int h);

  /// No description provided for @tplAbcd.
  ///
  /// In en, this message translates to:
  /// **'Four days: chest and triceps, back and biceps, legs, shoulders and abs.'**
  String get tplAbcd;

  /// No description provided for @tplAbcde.
  ///
  /// In en, this message translates to:
  /// **'Five days, one muscle group each: chest, back, legs, shoulders, arms.'**
  String get tplAbcde;

  /// No description provided for @elapsedCaps.
  ///
  /// In en, this message translates to:
  /// **'ELAPSED'**
  String get elapsedCaps;

  /// No description provided for @tapToChange.
  ///
  /// In en, this message translates to:
  /// **'Tap to change'**
  String get tapToChange;

  /// No description provided for @swipeToSkipHint.
  ///
  /// In en, this message translates to:
  /// **'Swipe the timer sideways to skip the rest.'**
  String get swipeToSkipHint;

  /// No description provided for @screenLocked.
  ///
  /// In en, this message translates to:
  /// **'Screen locked'**
  String get screenLocked;

  /// No description provided for @lockedHint.
  ///
  /// In en, this message translates to:
  /// **'Press and hold the fingerprint at the top to unlock'**
  String get lockedHint;

  /// No description provided for @liveDoneSet.
  ///
  /// In en, this message translates to:
  /// **'Set done'**
  String get liveDoneSet;

  /// No description provided for @liveSkipRest.
  ///
  /// In en, this message translates to:
  /// **'Skip rest'**
  String get liveSkipRest;

  /// No description provided for @livePause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get livePause;

  /// No description provided for @liveResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get liveResume;

  /// No description provided for @liveNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get liveNext;

  /// No description provided for @liveUpNext.
  ///
  /// In en, this message translates to:
  /// **'Up next: {name}'**
  String liveUpNext(String name);

  /// No description provided for @stickerOpen.
  ///
  /// In en, this message translates to:
  /// **'Share on a photo'**
  String get stickerOpen;

  /// No description provided for @stickerNoPhoto.
  ///
  /// In en, this message translates to:
  /// **'No photo'**
  String get stickerNoPhoto;

  /// No description provided for @stickerWorkout.
  ///
  /// In en, this message translates to:
  /// **'Workout'**
  String get stickerWorkout;

  /// No description provided for @stickerStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get stickerStreak;

  /// No description provided for @stickerDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get stickerDate;

  /// No description provided for @stickerHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to move it, pinch to resize or turn it'**
  String get stickerHint;

  /// No description provided for @stickerSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved to your gallery'**
  String get stickerSaved;

  /// No description provided for @stickerAnimated.
  ///
  /// In en, this message translates to:
  /// **'Animated'**
  String get stickerAnimated;

  /// No description provided for @stickerMakingVideo.
  ///
  /// In en, this message translates to:
  /// **'Making the video…'**
  String get stickerMakingVideo;

  /// No description provided for @stickerVideoSaved.
  ///
  /// In en, this message translates to:
  /// **'Video saved to your gallery'**
  String get stickerVideoSaved;

  /// No description provided for @stickerMotionDraw.
  ///
  /// In en, this message translates to:
  /// **'Trace'**
  String get stickerMotionDraw;

  /// No description provided for @stickerMotionComet.
  ///
  /// In en, this message translates to:
  /// **'Comet'**
  String get stickerMotionComet;

  /// No description provided for @stickerWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get stickerWeek;

  /// No description provided for @getReady.
  ///
  /// In en, this message translates to:
  /// **'Get ready'**
  String get getReady;

  /// No description provided for @sideOfTwo.
  ///
  /// In en, this message translates to:
  /// **'Side {n} of 2'**
  String sideOfTwo(String n);

  /// No description provided for @switchSides.
  ///
  /// In en, this message translates to:
  /// **'Switch sides'**
  String get switchSides;

  /// No description provided for @stickerGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get stickerGallery;

  /// No description provided for @stickerCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get stickerCamera;

  /// No description provided for @shareIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Share this routine'**
  String get shareIntroTitle;

  /// No description provided for @shareIntroBody.
  ///
  /// In en, this message translates to:
  /// **'Send it to your partner, a friend or your family. They get a small file that opens in StrideLift and adds it in one tap, with its sets and weights.'**
  String get shareIntroBody;

  /// No description provided for @removedFromRoutine.
  ///
  /// In en, this message translates to:
  /// **'Removed from the routine'**
  String get removedFromRoutine;

  /// No description provided for @radarTitle.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get radarTitle;

  /// No description provided for @radarHint.
  ///
  /// In en, this message translates to:
  /// **'See which areas need more work'**
  String get radarHint;

  /// No description provided for @radarEmpty.
  ///
  /// In en, this message translates to:
  /// **'Train a few days to see your balance'**
  String get radarEmpty;

  /// No description provided for @radarBalanced.
  ///
  /// In en, this message translates to:
  /// **'Good balance so far'**
  String get radarBalanced;

  /// No description provided for @radarFocus.
  ///
  /// In en, this message translates to:
  /// **'Next idea: a few sets for {list}'**
  String radarFocus(String list);

  /// No description provided for @countdownReady.
  ///
  /// In en, this message translates to:
  /// **'Get ready'**
  String get countdownReady;

  /// No description provided for @countdownSkip.
  ///
  /// In en, this message translates to:
  /// **'Tap to start now'**
  String get countdownSkip;

  /// No description provided for @countdownSetting.
  ///
  /// In en, this message translates to:
  /// **'Countdown before starting'**
  String get countdownSetting;

  /// No description provided for @effortSetting.
  ///
  /// In en, this message translates to:
  /// **'Log effort per set'**
  String get effortSetting;

  /// No description provided for @effortHint.
  ///
  /// In en, this message translates to:
  /// **'RPE: 10 means nothing left, 8 means two reps to spare. RIR counts the reps you had left. When a set has it, the estimated 1RM uses the RPE chart.'**
  String get effortHint;

  /// No description provided for @rirHint.
  ///
  /// In en, this message translates to:
  /// **'0 is nothing left in the tank, 2 is two reps to spare.'**
  String get rirHint;

  /// No description provided for @addWeekWidget.
  ///
  /// In en, this message translates to:
  /// **'Add week widget'**
  String get addWeekWidget;

  /// No description provided for @gamificationSetting.
  ///
  /// In en, this message translates to:
  /// **'Medals and challenges'**
  String get gamificationSetting;

  /// No description provided for @repCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} rep} other{{n} reps}}'**
  String repCount(int n);

  /// No description provided for @prBestSet.
  ///
  /// In en, this message translates to:
  /// **'Best set'**
  String get prBestSet;

  /// No description provided for @weekStartSetting.
  ///
  /// In en, this message translates to:
  /// **'Week starts on'**
  String get weekStartSetting;

  /// No description provided for @streakByGoalSetting.
  ///
  /// In en, this message translates to:
  /// **'Streak by weekly goal'**
  String get streakByGoalSetting;

  /// No description provided for @stepOutOfWorkout.
  ///
  /// In en, this message translates to:
  /// **'Pause and leave'**
  String get stepOutOfWorkout;

  /// No description provided for @saveToRoutine.
  ///
  /// In en, this message translates to:
  /// **'SAVE CHANGES TO ROUTINE'**
  String get saveToRoutine;

  /// No description provided for @routineUpdated.
  ///
  /// In en, this message translates to:
  /// **'Routine updated'**
  String get routineUpdated;

  /// No description provided for @saveChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Save changes to {name}?'**
  String saveChangesTitle(String name);

  /// No description provided for @saveChangesBody.
  ///
  /// In en, this message translates to:
  /// **'Next time you start it, the routine will have these changes.'**
  String get saveChangesBody;

  /// No description provided for @routineOrderChanged.
  ///
  /// In en, this message translates to:
  /// **'New exercise order'**
  String get routineOrderChanged;

  /// No description provided for @mineOnly.
  ///
  /// In en, this message translates to:
  /// **'Created by you'**
  String get mineOnly;

  /// No description provided for @createNamed.
  ///
  /// In en, this message translates to:
  /// **'Not here? Create “{name}”'**
  String createNamed(String name);

  /// No description provided for @orStartWith.
  ///
  /// In en, this message translates to:
  /// **'Or start with'**
  String get orStartWith;

  /// No description provided for @warmupFocus.
  ///
  /// In en, this message translates to:
  /// **'Warm-up'**
  String get warmupFocus;

  /// No description provided for @warmupFocusHint.
  ///
  /// In en, this message translates to:
  /// **'Mobility and activation, with or without kit'**
  String get warmupFocusHint;

  /// No description provided for @cardioFocus.
  ///
  /// In en, this message translates to:
  /// **'Cardio'**
  String get cardioFocus;

  /// No description provided for @cardioFocusHint.
  ///
  /// In en, this message translates to:
  /// **'Run, bike, row or skip, by distance and time'**
  String get cardioFocusHint;

  /// No description provided for @homeRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended on home'**
  String get homeRecommended;

  /// No description provided for @homeRoutines.
  ///
  /// In en, this message translates to:
  /// **'Routines on home'**
  String get homeRoutines;

  /// No description provided for @homeRoutinesHint.
  ///
  /// In en, this message translates to:
  /// **'Last done first'**
  String get homeRoutinesHint;

  /// No description provided for @homeWeekStats.
  ///
  /// In en, this message translates to:
  /// **'This week on home'**
  String get homeWeekStats;

  /// No description provided for @homeWeekStatsHint.
  ///
  /// In en, this message translates to:
  /// **'Total lifted, sets and records of the week'**
  String get homeWeekStatsHint;

  /// No description provided for @stepsSetting.
  ///
  /// In en, this message translates to:
  /// **'Steps from Health Connect'**
  String get stepsSetting;

  /// No description provided for @stepsSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Today\'s steps on Home'**
  String get stepsSettingHint;

  /// No description provided for @stepsToday.
  ///
  /// In en, this message translates to:
  /// **'Steps today'**
  String get stepsToday;

  /// No description provided for @stepsOfGoal.
  ///
  /// In en, this message translates to:
  /// **'of {goal}'**
  String stepsOfGoal(String goal);

  /// No description provided for @stepsTodayCount.
  ///
  /// In en, this message translates to:
  /// **'{count} steps today'**
  String stepsTodayCount(String count);

  /// No description provided for @stepsGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily step goal'**
  String get stepsGoal;

  /// No description provided for @stepsNoAccess.
  ///
  /// In en, this message translates to:
  /// **'No access to your steps'**
  String get stepsNoAccess;

  /// No description provided for @stepsGrant.
  ///
  /// In en, this message translates to:
  /// **'Tap to allow it in Health Connect'**
  String get stepsGrant;

  /// No description provided for @stepsInfoRead.
  ///
  /// In en, this message translates to:
  /// **'It only reads your step count. It never reads anything else or writes to Health Connect.'**
  String get stepsInfoRead;

  /// No description provided for @stepsInfoLocal.
  ///
  /// In en, this message translates to:
  /// **'Your steps stay on your phone and in your own backups.'**
  String get stepsInfoLocal;

  /// No description provided for @stepsInfoOff.
  ///
  /// In en, this message translates to:
  /// **'Turn it off anytime in Settings or in Health Connect.'**
  String get stepsInfoOff;

  /// No description provided for @stepsManage.
  ///
  /// In en, this message translates to:
  /// **'Manage permission'**
  String get stepsManage;

  /// No description provided for @routineDoneToday.
  ///
  /// In en, this message translates to:
  /// **'Done for today · nice work'**
  String get routineDoneToday;

  /// No description provided for @trainAgain.
  ///
  /// In en, this message translates to:
  /// **'Train again'**
  String get trainAgain;

  /// No description provided for @lastDoneAgo.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{Done today} one{Done yesterday} other{{n} days ago}}'**
  String lastDoneAgo(int n);

  /// No description provided for @archivedFilter.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get archivedFilter;

  /// No description provided for @archiveExercise.
  ///
  /// In en, this message translates to:
  /// **'Archive exercise'**
  String get archiveExercise;

  /// No description provided for @restoreExercise.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restoreExercise;

  /// No description provided for @archivedToast.
  ///
  /// In en, this message translates to:
  /// **'Exercise archived'**
  String get archivedToast;

  /// No description provided for @archivedToastHint.
  ///
  /// In en, this message translates to:
  /// **'Find it under Exercises › Archived'**
  String get archivedToastHint;

  /// No description provided for @archivedBanner.
  ///
  /// In en, this message translates to:
  /// **'Archived. It stays out of lists and suggestions; your history is kept.'**
  String get archivedBanner;

  /// No description provided for @videoMarksHint.
  ///
  /// In en, this message translates to:
  /// **'Pause on a step and tap the pin to jump there next time.'**
  String get videoMarksHint;

  /// No description provided for @videoMarkHere.
  ///
  /// In en, this message translates to:
  /// **'Mark this step here'**
  String get videoMarkHere;

  /// No description provided for @sectionGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get sectionGeneral;

  /// No description provided for @sectionTraining.
  ///
  /// In en, this message translates to:
  /// **'Training'**
  String get sectionTraining;

  /// No description provided for @sectionAlerts.
  ///
  /// In en, this message translates to:
  /// **'Reminders & alarm'**
  String get sectionAlerts;

  /// No description provided for @sectionHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get sectionHome;

  /// No description provided for @sectionWidgets.
  ///
  /// In en, this message translates to:
  /// **'Widgets'**
  String get sectionWidgets;

  /// No description provided for @sectionData.
  ///
  /// In en, this message translates to:
  /// **'Data & backup'**
  String get sectionData;

  /// No description provided for @multiPlanSetting.
  ///
  /// In en, this message translates to:
  /// **'Several routines a day'**
  String get multiPlanSetting;

  /// No description provided for @multiPlanHint.
  ///
  /// In en, this message translates to:
  /// **'Tap every routine for this day. They go in the order you add them.'**
  String get multiPlanHint;

  /// No description provided for @routineOfDay.
  ///
  /// In en, this message translates to:
  /// **'{n} of {total} today'**
  String routineOfDay(int n, int total);

  /// No description provided for @nextToday.
  ///
  /// In en, this message translates to:
  /// **'Next today'**
  String get nextToday;

  /// No description provided for @planAboutMe.
  ///
  /// In en, this message translates to:
  /// **'About me:'**
  String get planAboutMe;

  /// No description provided for @planBody.
  ///
  /// In en, this message translates to:
  /// **'{sex}, {age} years old, {height} tall, {weight}.'**
  String planBody(String sex, int age, String height, String weight);

  /// No description provided for @planDays.
  ///
  /// In en, this message translates to:
  /// **'I want to train {n} days a week.'**
  String planDays(int n);

  /// No description provided for @planNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No workouts logged yet: treat me as a beginner and keep volume and weights conservative.'**
  String get planNoHistory;

  /// No description provided for @planHistory.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 workout logged in the last 30 days.} other{{n} workouts logged in the last 30 days.}}'**
  String planHistory(int n);

  /// No description provided for @planBestLifts.
  ///
  /// In en, this message translates to:
  /// **'Best recent sets'**
  String get planBestLifts;

  /// No description provided for @planAskFirst.
  ///
  /// In en, this message translates to:
  /// **'If you don’t know my goal (strength, muscle, fat loss or general fitness) or how long each session can last, ask me first in one short message. Once you have it, answer with JSON only.'**
  String get planAskFirst;

  /// No description provided for @backToTop.
  ///
  /// In en, this message translates to:
  /// **'Back to top'**
  String get backToTop;

  /// No description provided for @deleteExerciseTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this exercise?'**
  String get deleteExerciseTitle;

  /// No description provided for @deleteExerciseBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will be removed from your library and routines. Your past sets are kept.'**
  String deleteExerciseBody(String name);

  /// No description provided for @exportForStravaHint.
  ///
  /// In en, this message translates to:
  /// **'Upload it in a browser at strava.com/upload/select (the Strava app can\'t import files). It shows up as a Weight Training with your sets.'**
  String get exportForStravaHint;

  /// No description provided for @manualStartTime.
  ///
  /// In en, this message translates to:
  /// **'Start time'**
  String get manualStartTime;

  /// No description provided for @manualDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get manualDuration;

  /// No description provided for @manualDurationUnset.
  ///
  /// In en, this message translates to:
  /// **'Add duration'**
  String get manualDurationUnset;

  /// No description provided for @stravaRow.
  ///
  /// In en, this message translates to:
  /// **'Export to Strava (beta)'**
  String get stravaRow;

  /// No description provided for @stravaBeta.
  ///
  /// In en, this message translates to:
  /// **'BETA'**
  String get stravaBeta;

  /// No description provided for @stravaIntro.
  ///
  /// In en, this message translates to:
  /// **'Pick a workout to take it to Strava. You get a .fit file: upload it in a browser at strava.com/upload/select and it shows up as a Weight Training with your sets.'**
  String get stravaIntro;

  /// No description provided for @shareTo.
  ///
  /// In en, this message translates to:
  /// **'Share to {app}'**
  String shareTo(String app);

  /// No description provided for @shareMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get shareMore;

  /// No description provided for @stravaEmpty.
  ///
  /// In en, this message translates to:
  /// **'No workouts to export yet.'**
  String get stravaEmpty;

  /// No description provided for @tapToPause.
  ///
  /// In en, this message translates to:
  /// **'Tap to pause'**
  String get tapToPause;

  /// No description provided for @holdPausedHint.
  ///
  /// In en, this message translates to:
  /// **'Paused · tap to resume'**
  String get holdPausedHint;

  /// No description provided for @finishHoldNow.
  ///
  /// In en, this message translates to:
  /// **'Finish set now'**
  String get finishHoldNow;

  /// No description provided for @barWeightExercise.
  ///
  /// In en, this message translates to:
  /// **'Bar or sled weight'**
  String get barWeightExercise;

  /// No description provided for @barWeightHint.
  ///
  /// In en, this message translates to:
  /// **'Used by the plate calculator'**
  String get barWeightHint;

  /// No description provided for @barWeightCustom.
  ///
  /// In en, this message translates to:
  /// **'Your own · tap to reset'**
  String get barWeightCustom;

  /// No description provided for @groupRename.
  ///
  /// In en, this message translates to:
  /// **'Rename group'**
  String get groupRename;

  /// No description provided for @groupUngroup.
  ///
  /// In en, this message translates to:
  /// **'Remove group, keep routines'**
  String get groupUngroup;

  /// No description provided for @groupDeleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete group and routines'**
  String get groupDeleteAll;

  /// No description provided for @groupDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”?'**
  String groupDeleteTitle(String name);

  /// No description provided for @groupDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'{count} will be deleted. Your workout history is kept.'**
  String groupDeleteBody(String count);

  /// No description provided for @tplRr.
  ///
  /// In en, this message translates to:
  /// **'The r/bodyweightfitness classic: full body three days a week. Move up a step when it gets easy.'**
  String get tplRr;

  /// No description provided for @levelUpKicker.
  ///
  /// In en, this message translates to:
  /// **'NEXT STEP'**
  String get levelUpKicker;

  /// No description provided for @levelUpBody.
  ///
  /// In en, this message translates to:
  /// **'3×{reps} on {name} two workouts in a row. Ready for the next step?'**
  String levelUpBody(int reps, String name);

  /// No description provided for @levelUpSwap.
  ///
  /// In en, this message translates to:
  /// **'Swap it in {routine}'**
  String levelUpSwap(String routine);

  /// No description provided for @levelUpSee.
  ///
  /// In en, this message translates to:
  /// **'See how it\'s done'**
  String get levelUpSee;

  /// No description provided for @levelUpLater.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get levelUpLater;

  /// No description provided for @levelUpStay.
  ///
  /// In en, this message translates to:
  /// **'Keep this one'**
  String get levelUpStay;

  /// No description provided for @levelUpSwapped.
  ///
  /// In en, this message translates to:
  /// **'{name} is now in {routine}'**
  String levelUpSwapped(String name, String routine);

  /// No description provided for @levelUpStayed.
  ///
  /// In en, this message translates to:
  /// **'No more step-up tips for this one'**
  String get levelUpStayed;

  /// No description provided for @levelHintsSetting.
  ///
  /// In en, this message translates to:
  /// **'Suggest the next step'**
  String get levelHintsSetting;

  /// No description provided for @heatmapLabelsSetting.
  ///
  /// In en, this message translates to:
  /// **'Days and months on the activity map'**
  String get heatmapLabelsSetting;

  /// No description provided for @rmPercent.
  ///
  /// In en, this message translates to:
  /// **'PERCENTAGE'**
  String get rmPercent;

  /// No description provided for @rmAtPercent.
  ///
  /// In en, this message translates to:
  /// **'{pct} of your max'**
  String rmAtPercent(String pct);

  /// No description provided for @copyWorkout.
  ///
  /// In en, this message translates to:
  /// **'Copy as text'**
  String get copyWorkout;

  /// No description provided for @goalSet.
  ///
  /// In en, this message translates to:
  /// **'Set a goal'**
  String get goalSet;

  /// No description provided for @goalTargetReps.
  ///
  /// In en, this message translates to:
  /// **'TARGET REPS'**
  String get goalTargetReps;

  /// No description provided for @goalToGo.
  ///
  /// In en, this message translates to:
  /// **'{value} to go'**
  String goalToGo(String value);

  /// No description provided for @goalReached.
  ///
  /// In en, this message translates to:
  /// **'Goal reached'**
  String get goalReached;

  /// No description provided for @goalDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 day left} other{{n} days left}}'**
  String goalDaysLeft(int n);

  /// No description provided for @goalOverdue.
  ///
  /// In en, this message translates to:
  /// **'Past the date'**
  String get goalOverdue;

  /// No description provided for @goalDeadline.
  ///
  /// In en, this message translates to:
  /// **'DEADLINE'**
  String get goalDeadline;

  /// No description provided for @goalNoDeadline.
  ///
  /// In en, this message translates to:
  /// **'No deadline'**
  String get goalNoDeadline;

  /// No description provided for @goalRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove goal'**
  String get goalRemove;

  /// No description provided for @exerciseNameMissing.
  ///
  /// In en, this message translates to:
  /// **'Give it a name'**
  String get exerciseNameMissing;

  /// No description provided for @aliasesLabel.
  ///
  /// In en, this message translates to:
  /// **'Also called (optional)'**
  String get aliasesLabel;

  /// No description provided for @aliasesHint.
  ///
  /// In en, this message translates to:
  /// **'Other names, separated by commas'**
  String get aliasesHint;

  /// No description provided for @alsoCalled.
  ///
  /// In en, this message translates to:
  /// **'Also: {names}'**
  String alsoCalled(String names);

  /// No description provided for @addToRoutine.
  ///
  /// In en, this message translates to:
  /// **'Add to routine'**
  String get addToRoutine;

  /// No description provided for @inRoutines.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{Not in any routine yet} one{In 1 routine} other{In {n} routines}}'**
  String inRoutines(int n);

  /// No description provided for @alreadyInRoutine.
  ///
  /// In en, this message translates to:
  /// **'Already in it'**
  String get alreadyInRoutine;

  /// No description provided for @restInRoutine.
  ///
  /// In en, this message translates to:
  /// **'Rest in this routine'**
  String get restInRoutine;

  /// No description provided for @restInRoutineHint.
  ///
  /// In en, this message translates to:
  /// **'Same as the exercise'**
  String get restInRoutineHint;

  /// No description provided for @restInRoutineReset.
  ///
  /// In en, this message translates to:
  /// **'Only here · tap to undo'**
  String get restInRoutineReset;

  /// No description provided for @swapExercise.
  ///
  /// In en, this message translates to:
  /// **'Swap exercise'**
  String get swapExercise;

  /// No description provided for @swapShort.
  ///
  /// In en, this message translates to:
  /// **'Swap'**
  String get swapShort;

  /// No description provided for @swapHint.
  ///
  /// In en, this message translates to:
  /// **'Instead of {name}, only for today. When you finish, you can keep it in the routine.'**
  String swapHint(String name);

  /// No description provided for @swapKeepsDone.
  ///
  /// In en, this message translates to:
  /// **'The sets you already did stay logged; the new one picks up the rest.'**
  String get swapKeepsDone;

  /// No description provided for @swapSameMuscle.
  ///
  /// In en, this message translates to:
  /// **'Same muscle · {muscle}'**
  String swapSameMuscle(String muscle);

  /// No description provided for @swapDoneBefore.
  ///
  /// In en, this message translates to:
  /// **'Done before'**
  String get swapDoneBefore;

  /// No description provided for @multiPlanSettingHint.
  ///
  /// In en, this message translates to:
  /// **'More than one routine on the same weekday'**
  String get multiPlanSettingHint;

  /// No description provided for @levelHintsHint.
  ///
  /// In en, this message translates to:
  /// **'Suggests the harder version'**
  String get levelHintsHint;

  /// No description provided for @focusCardHint.
  ///
  /// In en, this message translates to:
  /// **'Today’s routine, at the top of Home'**
  String get focusCardHint;

  /// No description provided for @gamificationHint.
  ///
  /// In en, this message translates to:
  /// **'Medals, missions, challenges, levels and celebrations'**
  String get gamificationHint;

  /// No description provided for @exerciseSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings for this exercise'**
  String get exerciseSettings;

  /// No description provided for @exerciseSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'Rest, progression, warm-up and more'**
  String get exerciseSettingsHint;

  /// No description provided for @appIcon.
  ///
  /// In en, this message translates to:
  /// **'App icon'**
  String get appIcon;

  /// No description provided for @appIconHint.
  ///
  /// In en, this message translates to:
  /// **'How StrideLift looks on your home screen'**
  String get appIconHint;

  /// No description provided for @appIconColors.
  ///
  /// In en, this message translates to:
  /// **'Colors'**
  String get appIconColors;

  /// No description provided for @appIconDesigns.
  ///
  /// In en, this message translates to:
  /// **'Designs'**
  String get appIconDesigns;

  /// No description provided for @appIconNote.
  ///
  /// In en, this message translates to:
  /// **'Your home screen may take a few seconds to show the change.'**
  String get appIconNote;

  /// No description provided for @appIconDefault.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get appIconDefault;

  /// No description provided for @appIconLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get appIconLight;

  /// No description provided for @appIconSand.
  ///
  /// In en, this message translates to:
  /// **'Sand'**
  String get appIconSand;

  /// No description provided for @appIconGraphite.
  ///
  /// In en, this message translates to:
  /// **'Graphite'**
  String get appIconGraphite;

  /// No description provided for @appIconSage.
  ///
  /// In en, this message translates to:
  /// **'Sage'**
  String get appIconSage;

  /// No description provided for @appIconNight.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get appIconNight;

  /// No description provided for @appIconMaterial.
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get appIconMaterial;

  /// No description provided for @appIconMedal.
  ///
  /// In en, this message translates to:
  /// **'Medal'**
  String get appIconMedal;

  /// No description provided for @appIconGlass.
  ///
  /// In en, this message translates to:
  /// **'Glass'**
  String get appIconGlass;

  /// No description provided for @appIconStopwatch.
  ///
  /// In en, this message translates to:
  /// **'Stopwatch'**
  String get appIconStopwatch;

  /// No description provided for @appIconMarble.
  ///
  /// In en, this message translates to:
  /// **'Marble'**
  String get appIconMarble;

  /// No description provided for @nfcRow.
  ///
  /// In en, this message translates to:
  /// **'NFC sticker'**
  String get nfcRow;

  /// No description provided for @nfcRowHint.
  ///
  /// In en, this message translates to:
  /// **'Tap your phone on it to see today\'s workout'**
  String get nfcRowHint;

  /// No description provided for @nfcTitle.
  ///
  /// In en, this message translates to:
  /// **'NFC sticker'**
  String get nfcTitle;

  /// No description provided for @nfcSubtitle.
  ///
  /// In en, this message translates to:
  /// **'One sticker for every day of the week'**
  String get nfcSubtitle;

  /// No description provided for @nfcPoint1.
  ///
  /// In en, this message translates to:
  /// **'Today\'s workout, ready'**
  String get nfcPoint1;

  /// No description provided for @nfcPoint1Body.
  ///
  /// In en, this message translates to:
  /// **'Tap your phone on it and today\'s routine opens with its exercises. You start it when you are ready.'**
  String get nfcPoint1Body;

  /// No description provided for @nfcPoint2.
  ///
  /// In en, this message translates to:
  /// **'On rest days, it tells you'**
  String get nfcPoint2;

  /// No description provided for @nfcPoint2Body.
  ///
  /// In en, this message translates to:
  /// **'If today is a rest day you will see it, and you can still train if you want.'**
  String get nfcPoint2Body;

  /// No description provided for @nfcPoint3.
  ///
  /// In en, this message translates to:
  /// **'Write it once'**
  String get nfcPoint3;

  /// No description provided for @nfcPoint3Body.
  ///
  /// In en, this message translates to:
  /// **'Change your plan whenever you like: the sticker always opens what is planned for today.'**
  String get nfcPoint3Body;

  /// No description provided for @nfcUse.
  ///
  /// In en, this message translates to:
  /// **'Use the sticker'**
  String get nfcUse;

  /// No description provided for @nfcUseHint.
  ///
  /// In en, this message translates to:
  /// **'When it is off, tapping the sticker does nothing'**
  String get nfcUseHint;

  /// No description provided for @nfcWrite.
  ///
  /// In en, this message translates to:
  /// **'Write a sticker'**
  String get nfcWrite;

  /// No description provided for @nfcOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get nfcOn;

  /// No description provided for @nfcOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get nfcOff;

  /// No description provided for @todayRestBody.
  ///
  /// In en, this message translates to:
  /// **'Resting is part of the plan. Your muscles grow while you recover.'**
  String get todayRestBody;

  /// No description provided for @todayNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get todayNotNow;

  /// No description provided for @nfcWaitTitle.
  ///
  /// In en, this message translates to:
  /// **'Hold the sticker to your phone'**
  String get nfcWaitTitle;

  /// No description provided for @nfcWaitBody.
  ///
  /// In en, this message translates to:
  /// **'Hold it against the back of your phone, near the camera, until it buzzes.'**
  String get nfcWaitBody;

  /// No description provided for @nfcTip.
  ///
  /// In en, this message translates to:
  /// **'Any NTAG213, 215 or 216 sticker works. They are the most common and cost very little.'**
  String get nfcTip;

  /// No description provided for @nfcDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Sticker ready'**
  String get nfcDoneTitle;

  /// No description provided for @nfcDoneBody.
  ///
  /// In en, this message translates to:
  /// **'Stick it where you will see it when you arrive: your gym bag, bottle or locker.'**
  String get nfcDoneBody;

  /// No description provided for @nfcOffTitle.
  ///
  /// In en, this message translates to:
  /// **'NFC is off'**
  String get nfcOffTitle;

  /// No description provided for @nfcOffBody.
  ///
  /// In en, this message translates to:
  /// **'Turn on NFC in your phone settings to write the sticker.'**
  String get nfcOffBody;

  /// No description provided for @nfcOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get nfcOpenSettings;

  /// No description provided for @nfcFailTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t write it'**
  String get nfcFailTitle;

  /// No description provided for @nfcErrLocked.
  ///
  /// In en, this message translates to:
  /// **'This sticker is locked and cannot be written.'**
  String get nfcErrLocked;

  /// No description provided for @nfcErrSmall.
  ///
  /// In en, this message translates to:
  /// **'It doesn\'t fit on this sticker. Use an NTAG213 or bigger.'**
  String get nfcErrSmall;

  /// No description provided for @nfcErrLost.
  ///
  /// In en, this message translates to:
  /// **'The sticker moved before it was done. Hold it still and try again.'**
  String get nfcErrLost;

  /// No description provided for @nfcErrUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This sticker isn\'t supported. Use an NTAG213, 215 or 216.'**
  String get nfcErrUnsupported;

  /// No description provided for @nfcRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get nfcRetry;

  /// No description provided for @raceTitle.
  ///
  /// In en, this message translates to:
  /// **'Against your last session'**
  String get raceTitle;

  /// No description provided for @raceSince.
  ///
  /// In en, this message translates to:
  /// **'Compared with {date}'**
  String raceSince(String date);

  /// No description provided for @raceAhead.
  ///
  /// In en, this message translates to:
  /// **'You\'re ahead'**
  String get raceAhead;

  /// No description provided for @raceBehind.
  ///
  /// In en, this message translates to:
  /// **'Still catching up'**
  String get raceBehind;

  /// No description provided for @raceEven.
  ///
  /// In en, this message translates to:
  /// **'Neck and neck'**
  String get raceEven;

  /// No description provided for @raceToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get raceToday;

  /// No description provided for @raceThen.
  ///
  /// In en, this message translates to:
  /// **'Then'**
  String get raceThen;

  /// No description provided for @raceHint.
  ///
  /// In en, this message translates to:
  /// **'Only the same sets are compared: if you have done 2, against your first 2 that day.'**
  String get raceHint;

  /// No description provided for @placeActiveNow.
  ///
  /// In en, this message translates to:
  /// **'You’re here'**
  String get placeActiveNow;

  /// No description provided for @placeTapToUse.
  ///
  /// In en, this message translates to:
  /// **'tap to train here'**
  String get placeTapToUse;

  /// No description provided for @intervalDays.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get intervalDays;

  /// No description provided for @goalDaysShort.
  ///
  /// In en, this message translates to:
  /// **'{done}/{target} days'**
  String goalDaysShort(int done, int target);

  /// No description provided for @toolNameRpe.
  ///
  /// In en, this message translates to:
  /// **'RPE load'**
  String get toolNameRpe;

  /// No description provided for @toolTitleRpe.
  ///
  /// In en, this message translates to:
  /// **'Load by RPE'**
  String get toolTitleRpe;

  /// No description provided for @toolDescRpe.
  ///
  /// In en, this message translates to:
  /// **'How heavy to go for the effort you want'**
  String get toolDescRpe;

  /// No description provided for @toolNameDots.
  ///
  /// In en, this message translates to:
  /// **'Strength level'**
  String get toolNameDots;

  /// No description provided for @toolTitleDots.
  ///
  /// In en, this message translates to:
  /// **'Strength level (DOTS)'**
  String get toolTitleDots;

  /// No description provided for @toolDescDots.
  ///
  /// In en, this message translates to:
  /// **'Your strength for your bodyweight'**
  String get toolDescDots;

  /// No description provided for @rpeResultHint.
  ///
  /// In en, this message translates to:
  /// **'For {reps} reps at RPE {rpe}'**
  String rpeResultHint(int reps, String rpe);

  /// No description provided for @rpeYourSet.
  ///
  /// In en, this message translates to:
  /// **'A set you just did'**
  String get rpeYourSet;

  /// No description provided for @rpeGoal.
  ///
  /// In en, this message translates to:
  /// **'What you want to do'**
  String get rpeGoal;

  /// No description provided for @rpeOneRmLine.
  ///
  /// In en, this message translates to:
  /// **'Estimated 1RM: {value}'**
  String rpeOneRmLine(String value);

  /// No description provided for @rpeExplain.
  ///
  /// In en, this message translates to:
  /// **'RPE 10 means you couldn’t do one more; 8 means you had two left.'**
  String get rpeExplain;

  /// No description provided for @dotsBestLifts.
  ///
  /// In en, this message translates to:
  /// **'Your best lifts'**
  String get dotsBestLifts;

  /// No description provided for @dotsSquat.
  ///
  /// In en, this message translates to:
  /// **'SQUAT'**
  String get dotsSquat;

  /// No description provided for @dotsBench.
  ///
  /// In en, this message translates to:
  /// **'BENCH PRESS'**
  String get dotsBench;

  /// No description provided for @dotsDeadlift.
  ///
  /// In en, this message translates to:
  /// **'DEADLIFT'**
  String get dotsDeadlift;

  /// No description provided for @dotsTotalLine.
  ///
  /// In en, this message translates to:
  /// **'Total: {value}'**
  String dotsTotalLine(String value);

  /// No description provided for @dotsExplain.
  ///
  /// In en, this message translates to:
  /// **'Compares your strength with anyone’s, whatever they weigh. Use your best single rep, or your estimated 1RM.'**
  String get dotsExplain;

  /// No description provided for @dotsLevel0.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get dotsLevel0;

  /// No description provided for @dotsLevel1.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get dotsLevel1;

  /// No description provided for @dotsLevel2.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get dotsLevel2;

  /// No description provided for @dotsLevel3.
  ///
  /// In en, this message translates to:
  /// **'Very advanced'**
  String get dotsLevel3;

  /// No description provided for @dotsLevel4.
  ///
  /// In en, this message translates to:
  /// **'Elite'**
  String get dotsLevel4;

  /// No description provided for @toolNameWilks.
  ///
  /// In en, this message translates to:
  /// **'Wilks'**
  String get toolNameWilks;

  /// No description provided for @toolTitleWilks.
  ///
  /// In en, this message translates to:
  /// **'Wilks score'**
  String get toolTitleWilks;

  /// No description provided for @toolDescWilks.
  ///
  /// In en, this message translates to:
  /// **'Compares lifting strength across body weights'**
  String get toolDescWilks;

  /// No description provided for @wilksExplain.
  ///
  /// In en, this message translates to:
  /// **'The classic powerlifting formula. DOTS replaced it in 2020, but many meets and rankings still use it.'**
  String get wilksExplain;

  /// No description provided for @toolNameFfmi.
  ///
  /// In en, this message translates to:
  /// **'FFMI'**
  String get toolNameFfmi;

  /// No description provided for @toolTitleFfmi.
  ///
  /// In en, this message translates to:
  /// **'Fat-free mass index'**
  String get toolTitleFfmi;

  /// No description provided for @toolDescFfmi.
  ///
  /// In en, this message translates to:
  /// **'Muscle for your height, from body fat'**
  String get toolDescFfmi;

  /// No description provided for @ffmiBodyFat.
  ///
  /// In en, this message translates to:
  /// **'BODY FAT'**
  String get ffmiBodyFat;

  /// No description provided for @ffmiLeanLine.
  ///
  /// In en, this message translates to:
  /// **'Lean mass: {value}'**
  String ffmiLeanLine(String value);

  /// No description provided for @ffmiExplain.
  ///
  /// In en, this message translates to:
  /// **'Like BMI, but without the fat: it only counts your lean mass. Adjusted to your height so tall and short people compare fairly.'**
  String get ffmiExplain;

  /// No description provided for @ffmiLevel0.
  ///
  /// In en, this message translates to:
  /// **'Below average'**
  String get ffmiLevel0;

  /// No description provided for @ffmiLevel1.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get ffmiLevel1;

  /// No description provided for @ffmiLevel2.
  ///
  /// In en, this message translates to:
  /// **'Above average'**
  String get ffmiLevel2;

  /// No description provided for @ffmiLevel3.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get ffmiLevel3;

  /// No description provided for @ffmiLevel4.
  ///
  /// In en, this message translates to:
  /// **'Exceptional'**
  String get ffmiLevel4;

  /// No description provided for @rpeEffortLabel.
  ///
  /// In en, this message translates to:
  /// **'Effort (RPE)'**
  String get rpeEffortLabel;

  /// No description provided for @restRowHint.
  ///
  /// In en, this message translates to:
  /// **'Between sets, unless the exercise has its own'**
  String get restRowHint;

  /// No description provided for @effortRowHint.
  ///
  /// In en, this message translates to:
  /// **'Log RPE or RIR on each set'**
  String get effortRowHint;

  /// No description provided for @countdownHint.
  ///
  /// In en, this message translates to:
  /// **'3, 2, 1 before the first set'**
  String get countdownHint;

  /// No description provided for @keepScreenOnHint.
  ///
  /// In en, this message translates to:
  /// **'The screen stays on while you train'**
  String get keepScreenOnHint;

  /// No description provided for @librePodsHrmSetting.
  ///
  /// In en, this message translates to:
  /// **'Control AirPods heart rate with LibrePods'**
  String get librePodsHrmSetting;

  /// No description provided for @librePodsHrmHint.
  ///
  /// In en, this message translates to:
  /// **'Starts heart rate on your AirPods Pro 3 with the workout, shows it live and stops it at the end'**
  String get librePodsHrmHint;

  /// No description provided for @librePodsHrmMissing.
  ///
  /// In en, this message translates to:
  /// **'LibrePods isn\'t installed, so this does nothing yet'**
  String get librePodsHrmMissing;

  /// No description provided for @demoSizeRowHint.
  ///
  /// In en, this message translates to:
  /// **'The exercise drawing during the workout'**
  String get demoSizeRowHint;

  /// No description provided for @demoLoopRowHint.
  ///
  /// In en, this message translates to:
  /// **'Whether the animation repeats or stops'**
  String get demoLoopRowHint;

  /// No description provided for @trainReminderRowHint.
  ///
  /// In en, this message translates to:
  /// **'A nudge on the days you train'**
  String get trainReminderRowHint;

  /// No description provided for @alarmSoundRowHint.
  ///
  /// In en, this message translates to:
  /// **'What plays when the rest ends'**
  String get alarmSoundRowHint;

  /// No description provided for @alarmStyleRowHint.
  ///
  /// In en, this message translates to:
  /// **'Whether it rings in silent mode'**
  String get alarmStyleRowHint;

  /// No description provided for @recommendedRowHint.
  ///
  /// In en, this message translates to:
  /// **'Exercises we suggest on Home'**
  String get recommendedRowHint;

  /// No description provided for @weightStepSetting.
  ///
  /// In en, this message translates to:
  /// **'Weight step'**
  String get weightStepSetting;

  /// No description provided for @weightStepHint.
  ///
  /// In en, this message translates to:
  /// **'What the − and + buttons add'**
  String get weightStepHint;

  /// No description provided for @prBestWorkout.
  ///
  /// In en, this message translates to:
  /// **'Best workout'**
  String get prBestWorkout;

  /// No description provided for @mergeExercise.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get mergeExercise;

  /// No description provided for @mergeExerciseInto.
  ///
  /// In en, this message translates to:
  /// **'Merge {name} into…'**
  String mergeExerciseInto(String name);

  /// No description provided for @mergeExerciseTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge exercises?'**
  String get mergeExerciseTitle;

  /// No description provided for @mergeExerciseBody.
  ///
  /// In en, this message translates to:
  /// **'All the history of \"{from}\" moves to \"{to}\". \"{from}\" stays in your library. This can\'t be undone.'**
  String mergeExerciseBody(String from, String to);

  /// No description provided for @mergedToast.
  ///
  /// In en, this message translates to:
  /// **'History merged'**
  String get mergedToast;

  /// No description provided for @nutrition.
  ///
  /// In en, this message translates to:
  /// **'Nutrition'**
  String get nutrition;

  /// No description provided for @nutritionHomeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Water, protein and calories'**
  String get nutritionHomeEmpty;

  /// No description provided for @nutritionHomeDetail.
  ///
  /// In en, this message translates to:
  /// **'{energy} · {protein} g protein'**
  String nutritionHomeDetail(String energy, int protein);

  /// No description provided for @nutritionToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get nutritionToday;

  /// No description provided for @nutritionYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get nutritionYesterday;

  /// No description provided for @foodAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Tell us a little about you and get your own number'**
  String get foodAskTitle;

  /// No description provided for @foodAskBody.
  ///
  /// In en, this message translates to:
  /// **'A few short questions. Until then you simply see what you ate.'**
  String get foodAskBody;

  /// No description provided for @foodOwnNumber.
  ///
  /// In en, this message translates to:
  /// **'I know my number'**
  String get foodOwnNumber;

  /// No description provided for @foodOwnNumberHint.
  ///
  /// In en, this message translates to:
  /// **'Type the calories you want to aim for'**
  String get foodOwnNumberHint;

  /// No description provided for @foodPlanLine.
  ///
  /// In en, this message translates to:
  /// **'{goal}, {energy}'**
  String foodPlanLine(String goal, String energy);

  /// No description provided for @foodMore.
  ///
  /// In en, this message translates to:
  /// **'More about this food'**
  String get foodMore;

  /// No description provided for @foodAdded.
  ///
  /// In en, this message translates to:
  /// **'Added. Anything else?'**
  String get foodAdded;

  /// No description provided for @foodRemoveAdded.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}'**
  String foodRemoveAdded(String name);

  /// No description provided for @foodUseAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter {unit} instead'**
  String foodUseAmount(String unit);

  /// No description provided for @unitGrams.
  ///
  /// In en, this message translates to:
  /// **'grams'**
  String get unitGrams;

  /// No description provided for @epYouNew.
  ///
  /// In en, this message translates to:
  /// **'A little about you'**
  String get epYouNew;

  /// No description provided for @foodUsePortions.
  ///
  /// In en, this message translates to:
  /// **'Count portions instead'**
  String get foodUsePortions;

  /// No description provided for @foodOffStyle.
  ///
  /// In en, this message translates to:
  /// **'Not in your eating style ({style})'**
  String foodOffStyle(String style);

  /// No description provided for @highTitle.
  ///
  /// In en, this message translates to:
  /// **'That looks high. Is it right?'**
  String get highTitle;

  /// No description provided for @lowTitle.
  ///
  /// In en, this message translates to:
  /// **'That looks low. Is it right?'**
  String get lowTitle;

  /// No description provided for @typedRange.
  ///
  /// In en, this message translates to:
  /// **'Please type a number from {low} to {high}'**
  String typedRange(String low, String high);

  /// No description provided for @typeNumber.
  ///
  /// In en, this message translates to:
  /// **'Type the number'**
  String get typeNumber;

  /// No description provided for @waterAdded.
  ///
  /// In en, this message translates to:
  /// **'{amount} of water added'**
  String waterAdded(String amount);

  /// No description provided for @waterHold.
  ///
  /// In en, this message translates to:
  /// **'Hold for other amounts'**
  String get waterHold;

  /// No description provided for @waterOneMore.
  ///
  /// In en, this message translates to:
  /// **'Adds {amount}'**
  String waterOneMore(String amount);

  /// No description provided for @epFillIn.
  ///
  /// In en, this message translates to:
  /// **'Fill in the open lines'**
  String get epFillIn;

  /// No description provided for @epFoodsPick.
  ///
  /// In en, this message translates to:
  /// **'Pick two or three of these. You need about {goal} g of protein a day.'**
  String epFoodsPick(int goal);

  /// No description provided for @nutritionGoals.
  ///
  /// In en, this message translates to:
  /// **'Daily goals'**
  String get nutritionGoals;

  /// No description provided for @kcalLabel.
  ///
  /// In en, this message translates to:
  /// **'CALORIES'**
  String get kcalLabel;

  /// No description provided for @kcalOver.
  ///
  /// In en, this message translates to:
  /// **'over'**
  String get kcalOver;

  /// No description provided for @waterLabel.
  ///
  /// In en, this message translates to:
  /// **'WATER'**
  String get waterLabel;

  /// No description provided for @waterDone.
  ///
  /// In en, this message translates to:
  /// **'Goal reached'**
  String get waterDone;

  /// No description provided for @waterCustom.
  ///
  /// In en, this message translates to:
  /// **'Other amount'**
  String get waterCustom;

  /// No description provided for @glassSize.
  ///
  /// In en, this message translates to:
  /// **'Glass size'**
  String get glassSize;

  /// No description provided for @supplementsLabel.
  ///
  /// In en, this message translates to:
  /// **'SUPPLEMENTS'**
  String get supplementsLabel;

  /// No description provided for @supplementsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Tap one to add it, or + for your own.'**
  String get supplementsEmpty;

  /// No description provided for @addSupplement.
  ///
  /// In en, this message translates to:
  /// **'New supplement'**
  String get addSupplement;

  /// No description provided for @supplementNameHint.
  ///
  /// In en, this message translates to:
  /// **'Creatine, vitamin D…'**
  String get supplementNameHint;

  /// No description provided for @removeSupplementTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}?'**
  String removeSupplementTitle(String name);

  /// No description provided for @removeSupplementBody.
  ///
  /// In en, this message translates to:
  /// **'The days you marked it as taken go with it.'**
  String get removeSupplementBody;

  /// No description provided for @suppCreatine.
  ///
  /// In en, this message translates to:
  /// **'Creatine'**
  String get suppCreatine;

  /// No description provided for @suppVitaminD.
  ///
  /// In en, this message translates to:
  /// **'Vitamin D'**
  String get suppVitaminD;

  /// No description provided for @suppOmega3.
  ///
  /// In en, this message translates to:
  /// **'Omega-3'**
  String get suppOmega3;

  /// No description provided for @suppMagnesium.
  ///
  /// In en, this message translates to:
  /// **'Magnesium'**
  String get suppMagnesium;

  /// No description provided for @suppMultivitamin.
  ///
  /// In en, this message translates to:
  /// **'Multivitamin'**
  String get suppMultivitamin;

  /// No description provided for @suppCaffeine.
  ///
  /// In en, this message translates to:
  /// **'Caffeine'**
  String get suppCaffeine;

  /// No description provided for @myFoods.
  ///
  /// In en, this message translates to:
  /// **'My foods'**
  String get myFoods;

  /// No description provided for @newFood.
  ///
  /// In en, this message translates to:
  /// **'New food'**
  String get newFood;

  /// No description provided for @editFood.
  ///
  /// In en, this message translates to:
  /// **'Edit food'**
  String get editFood;

  /// No description provided for @foodNameHint.
  ///
  /// In en, this message translates to:
  /// **'Whey protein, oats, bread…'**
  String get foodNameHint;

  /// No description provided for @servingLabel.
  ///
  /// In en, this message translates to:
  /// **'SERVING'**
  String get servingLabel;

  /// No description provided for @servingHint.
  ///
  /// In en, this message translates to:
  /// **'1 scoop · 30 g'**
  String get servingHint;

  /// No description provided for @perServing.
  ///
  /// In en, this message translates to:
  /// **'PER SERVING'**
  String get perServing;

  /// No description provided for @servingsLabel.
  ///
  /// In en, this message translates to:
  /// **'Servings'**
  String get servingsLabel;

  /// No description provided for @foodPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'On a plain background it turns into a sticker.'**
  String get foodPhotoHint;

  /// No description provided for @cutoutWorking.
  ///
  /// In en, this message translates to:
  /// **'Cutting out…'**
  String get cutoutWorking;

  /// No description provided for @cutoutTry.
  ///
  /// In en, this message translates to:
  /// **'Cut out'**
  String get cutoutTry;

  /// No description provided for @cutoutKeep.
  ///
  /// In en, this message translates to:
  /// **'Whole photo'**
  String get cutoutKeep;

  /// No description provided for @deleteFoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String deleteFoodTitle(String name);

  /// No description provided for @deleteFoodBody.
  ///
  /// In en, this message translates to:
  /// **'It leaves your foods. What you already logged stays.'**
  String get deleteFoodBody;

  /// No description provided for @mealBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get mealBreakfast;

  /// No description provided for @mealLunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get mealLunch;

  /// No description provided for @mealDinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get mealDinner;

  /// No description provided for @mealSnacks.
  ///
  /// In en, this message translates to:
  /// **'Snacks'**
  String get mealSnacks;

  /// No description provided for @nothingLogged.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged yet.'**
  String get nothingLogged;

  /// No description provided for @addToMeal.
  ///
  /// In en, this message translates to:
  /// **'Add to {meal}'**
  String addToMeal(String meal);

  /// No description provided for @quickAdd.
  ///
  /// In en, this message translates to:
  /// **'Quick add'**
  String get quickAdd;

  /// No description provided for @quickAddHint.
  ///
  /// In en, this message translates to:
  /// **'Just the numbers, without saving a food.'**
  String get quickAddHint;

  /// No description provided for @quickAddName.
  ///
  /// In en, this message translates to:
  /// **'What was it? (optional)'**
  String get quickAddName;

  /// No description provided for @logFood.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get logFood;

  /// No description provided for @loggedToast.
  ///
  /// In en, this message translates to:
  /// **'Added to {meal}'**
  String loggedToast(String meal);

  /// No description provided for @entryRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed'**
  String get entryRemoved;

  /// No description provided for @goalsFromProfile.
  ///
  /// In en, this message translates to:
  /// **'Calculate from my profile'**
  String get goalsFromProfile;

  /// No description provided for @goalsFromProfileHint.
  ///
  /// In en, this message translates to:
  /// **'Calories from your profile, 1.8 g of protein and 35 ml of water per kg of bodyweight.'**
  String get goalsFromProfileHint;

  /// No description provided for @epTitle.
  ///
  /// In en, this message translates to:
  /// **'My plan'**
  String get epTitle;

  /// No description provided for @epCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Make a plan for your goal'**
  String get epCardTitle;

  /// No description provided for @epCardBody.
  ///
  /// In en, this message translates to:
  /// **'A few questions, then daily calories and protein that fit you.'**
  String get epCardBody;

  /// No description provided for @epCardStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get epCardStart;

  /// No description provided for @epCardHide.
  ///
  /// In en, this message translates to:
  /// **'Hide this card'**
  String get epCardHide;

  /// No description provided for @epCardReview.
  ///
  /// In en, this message translates to:
  /// **'Your plan has a suggestion'**
  String get epCardReview;

  /// No description provided for @epCardReviewBody.
  ///
  /// In en, this message translates to:
  /// **'A small change to your daily target. Take a look when you like.'**
  String get epCardReviewBody;

  /// No description provided for @epRowNone.
  ///
  /// In en, this message translates to:
  /// **'Answer a few questions and get your numbers'**
  String get epRowNone;

  /// No description provided for @epRowHabits.
  ///
  /// In en, this message translates to:
  /// **'Habits first, no strict numbers'**
  String get epRowHabits;

  /// No description provided for @epOnboarding.
  ///
  /// In en, this message translates to:
  /// **'Finish and make my food plan'**
  String get epOnboarding;

  /// No description provided for @epStep.
  ///
  /// In en, this message translates to:
  /// **'Step {n} of {all}'**
  String epStep(int n, int all);

  /// No description provided for @epNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get epNext;

  /// No description provided for @epSeePlan.
  ///
  /// In en, this message translates to:
  /// **'See my plan'**
  String get epSeePlan;

  /// No description provided for @epGoalQ.
  ///
  /// In en, this message translates to:
  /// **'What would you like most?'**
  String get epGoalQ;

  /// No description provided for @epGoalWhy.
  ///
  /// In en, this message translates to:
  /// **'You can change this any time.'**
  String get epGoalWhy;

  /// No description provided for @epGoalLose.
  ///
  /// In en, this message translates to:
  /// **'Lose fat'**
  String get epGoalLose;

  /// No description provided for @epGoalLoseHint.
  ///
  /// In en, this message translates to:
  /// **'Slowly, while keeping your strength'**
  String get epGoalLoseHint;

  /// No description provided for @epGoalMuscle.
  ///
  /// In en, this message translates to:
  /// **'Build muscle'**
  String get epGoalMuscle;

  /// No description provided for @epGoalMuscleHint.
  ///
  /// In en, this message translates to:
  /// **'A little more food, enough protein and training'**
  String get epGoalMuscleHint;

  /// No description provided for @epGoalGain.
  ///
  /// In en, this message translates to:
  /// **'Gain weight'**
  String get epGoalGain;

  /// No description provided for @epGoalGainHint.
  ///
  /// In en, this message translates to:
  /// **'A steady climb with enough food'**
  String get epGoalGainHint;

  /// No description provided for @epGoalRecomp.
  ///
  /// In en, this message translates to:
  /// **'Lose fat and build muscle'**
  String get epGoalRecomp;

  /// No description provided for @epGoalRecompHint.
  ///
  /// In en, this message translates to:
  /// **'Weight stays close to now while your body changes'**
  String get epGoalRecompHint;

  /// No description provided for @epGoalHealthy.
  ///
  /// In en, this message translates to:
  /// **'Stay healthy'**
  String get epGoalHealthy;

  /// No description provided for @epGoalHealthyHint.
  ///
  /// In en, this message translates to:
  /// **'Keep your weight and eat well'**
  String get epGoalHealthyHint;

  /// No description provided for @epYouQ.
  ///
  /// In en, this message translates to:
  /// **'Is this right?'**
  String get epYouQ;

  /// No description provided for @epYouWhy.
  ///
  /// In en, this message translates to:
  /// **'These set how much energy your body uses. Tap a line to change it.'**
  String get epYouWhy;

  /// No description provided for @epBodyFat.
  ///
  /// In en, this message translates to:
  /// **'Body fat'**
  String get epBodyFat;

  /// No description provided for @epBodyFatNone.
  ///
  /// In en, this message translates to:
  /// **'Not sure'**
  String get epBodyFatNone;

  /// No description provided for @epBodyFatHint.
  ///
  /// In en, this message translates to:
  /// **'Only if you have measured it. It makes the estimate closer.'**
  String get epBodyFatHint;

  /// No description provided for @epBodyFatClear.
  ///
  /// In en, this message translates to:
  /// **'I don\'t know'**
  String get epBodyFatClear;

  /// No description provided for @epMoveQ.
  ///
  /// In en, this message translates to:
  /// **'How do you spend most days?'**
  String get epMoveQ;

  /// No description provided for @epMoveWhy.
  ///
  /// In en, this message translates to:
  /// **'Leave training out. We ask about that next.'**
  String get epMoveWhy;

  /// No description provided for @epMoveSitting.
  ///
  /// In en, this message translates to:
  /// **'Mostly sitting'**
  String get epMoveSitting;

  /// No description provided for @epMoveSittingHint.
  ///
  /// In en, this message translates to:
  /// **'Desk work, study, driving'**
  String get epMoveSittingHint;

  /// No description provided for @epMoveLight.
  ///
  /// In en, this message translates to:
  /// **'Some walking'**
  String get epMoveLight;

  /// No description provided for @epMoveLightHint.
  ///
  /// In en, this message translates to:
  /// **'Errands, housework, a walk most days'**
  String get epMoveLightHint;

  /// No description provided for @epMoveFeet.
  ///
  /// In en, this message translates to:
  /// **'On my feet'**
  String get epMoveFeet;

  /// No description provided for @epMoveFeetHint.
  ///
  /// In en, this message translates to:
  /// **'Teaching, shop work, nursing'**
  String get epMoveFeetHint;

  /// No description provided for @epMoveHeavy.
  ///
  /// In en, this message translates to:
  /// **'Hard physical work'**
  String get epMoveHeavy;

  /// No description provided for @epMoveHeavyHint.
  ///
  /// In en, this message translates to:
  /// **'Farm, building site, loading'**
  String get epMoveHeavyHint;

  /// No description provided for @epTrainQ.
  ///
  /// In en, this message translates to:
  /// **'How often do you train?'**
  String get epTrainQ;

  /// No description provided for @epTrainWhy.
  ///
  /// In en, this message translates to:
  /// **'Count what you really do in most weeks.'**
  String get epTrainWhy;

  /// No description provided for @epTrainLog.
  ///
  /// In en, this message translates to:
  /// **'Filled in from your last four weeks.'**
  String get epTrainLog;

  /// No description provided for @epTrainTimes.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{No training yet} =1{Once a week} other{{n} times a week}}'**
  String epTrainTimes(int n);

  /// No description provided for @epYearsQ.
  ///
  /// In en, this message translates to:
  /// **'How long have you lifted weights?'**
  String get epYearsQ;

  /// No description provided for @epYearsWhy.
  ///
  /// In en, this message translates to:
  /// **'Muscle comes faster in the beginning, so the plan fits that.'**
  String get epYearsWhy;

  /// No description provided for @epYearsFresh.
  ///
  /// In en, this message translates to:
  /// **'Less than 6 months'**
  String get epYearsFresh;

  /// No description provided for @epYearsSome.
  ///
  /// In en, this message translates to:
  /// **'6 months to 3 years'**
  String get epYearsSome;

  /// No description provided for @epYearsLong.
  ///
  /// In en, this message translates to:
  /// **'More than 3 years'**
  String get epYearsLong;

  /// No description provided for @epTargetQ.
  ///
  /// In en, this message translates to:
  /// **'Is there a weight you have in mind?'**
  String get epTargetQ;

  /// No description provided for @epTargetWhy.
  ///
  /// In en, this message translates to:
  /// **'It is fine to leave this open.'**
  String get epTargetWhy;

  /// No description provided for @epTargetNone.
  ///
  /// In en, this message translates to:
  /// **'No target, just start'**
  String get epTargetNone;

  /// No description provided for @epTargetPick.
  ///
  /// In en, this message translates to:
  /// **'Pick a weight'**
  String get epTargetPick;

  /// No description provided for @epTargetLow.
  ///
  /// In en, this message translates to:
  /// **'{kg} is the lowest target here for your height.'**
  String epTargetLow(String kg);

  /// No description provided for @epTargetNoRoom.
  ///
  /// In en, this message translates to:
  /// **'You are already near the low end for your height, so the plan will keep your weight steady.'**
  String get epTargetNoRoom;

  /// No description provided for @epStyleQ.
  ///
  /// In en, this message translates to:
  /// **'What do you eat?'**
  String get epStyleQ;

  /// No description provided for @epStyleWhy.
  ///
  /// In en, this message translates to:
  /// **'So the food ideas suit you.'**
  String get epStyleWhy;

  /// No description provided for @epStyleAnything.
  ///
  /// In en, this message translates to:
  /// **'Anything'**
  String get epStyleAnything;

  /// No description provided for @epStyleVegetarian.
  ///
  /// In en, this message translates to:
  /// **'Vegetarian'**
  String get epStyleVegetarian;

  /// No description provided for @epStyleEggs.
  ///
  /// In en, this message translates to:
  /// **'Eggs, but no meat'**
  String get epStyleEggs;

  /// No description provided for @epStyleVegan.
  ///
  /// In en, this message translates to:
  /// **'Vegan'**
  String get epStyleVegan;

  /// No description provided for @epStyleJain.
  ///
  /// In en, this message translates to:
  /// **'Jain'**
  String get epStyleJain;

  /// No description provided for @epHealthQ.
  ///
  /// In en, this message translates to:
  /// **'Does any of this fit you?'**
  String get epHealthQ;

  /// No description provided for @epHealthWhy.
  ///
  /// In en, this message translates to:
  /// **'It keeps the plan safe. Your answer stays on this phone, is not in backups, and you can delete it.'**
  String get epHealthWhy;

  /// No description provided for @epFactPregnant.
  ///
  /// In en, this message translates to:
  /// **'Pregnant or breastfeeding'**
  String get epFactPregnant;

  /// No description provided for @epFactEating.
  ///
  /// In en, this message translates to:
  /// **'An eating disorder, now or in the past'**
  String get epFactEating;

  /// No description provided for @epFactDiabetes.
  ///
  /// In en, this message translates to:
  /// **'Diabetes'**
  String get epFactDiabetes;

  /// No description provided for @epFactKidney.
  ///
  /// In en, this message translates to:
  /// **'Kidney disease'**
  String get epFactKidney;

  /// No description provided for @epFactHeart.
  ///
  /// In en, this message translates to:
  /// **'Heart disease'**
  String get epFactHeart;

  /// No description provided for @epFactNone.
  ///
  /// In en, this message translates to:
  /// **'None of these'**
  String get epFactNone;

  /// No description provided for @epFactUnsaid.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to say'**
  String get epFactUnsaid;

  /// No description provided for @epPickOne.
  ///
  /// In en, this message translates to:
  /// **'Pick one to go on'**
  String get epPickOne;

  /// No description provided for @epResultQ.
  ///
  /// In en, this message translates to:
  /// **'Your plan'**
  String get epResultQ;

  /// No description provided for @epUses.
  ///
  /// In en, this message translates to:
  /// **'Your body uses about {energy} a day.'**
  String epUses(String energy);

  /// No description provided for @epUsesHow.
  ///
  /// In en, this message translates to:
  /// **'At rest about {rest}. Your days add {move}, and training adds {train} when spread over the week.'**
  String epUsesHow(String rest, String move, String train);

  /// No description provided for @epUsesFat.
  ///
  /// In en, this message translates to:
  /// **'Worked out with your body fat.'**
  String get epUsesFat;

  /// No description provided for @epPaceGentle.
  ///
  /// In en, this message translates to:
  /// **'Gentle'**
  String get epPaceGentle;

  /// No description provided for @epPaceSteady.
  ///
  /// In en, this message translates to:
  /// **'Steady'**
  String get epPaceSteady;

  /// No description provided for @epPaceFaster.
  ///
  /// In en, this message translates to:
  /// **'Faster'**
  String get epPaceFaster;

  /// No description provided for @epHold.
  ///
  /// In en, this message translates to:
  /// **'Keep steady'**
  String get epHold;

  /// No description provided for @epBest.
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get epBest;

  /// No description provided for @epPerDay.
  ///
  /// In en, this message translates to:
  /// **'{energy} a day'**
  String epPerDay(String energy);

  /// No description provided for @epWeeklyLoss.
  ///
  /// In en, this message translates to:
  /// **'About {kg} less a week'**
  String epWeeklyLoss(String kg);

  /// No description provided for @epWeeklyGain.
  ///
  /// In en, this message translates to:
  /// **'About {kg} more a week'**
  String epWeeklyGain(String kg);

  /// No description provided for @epWeeklySame.
  ///
  /// In en, this message translates to:
  /// **'Weight stays about the same'**
  String get epWeeklySame;

  /// No description provided for @epReach.
  ///
  /// In en, this message translates to:
  /// **'{kg} around {from} to {to}'**
  String epReach(String kg, String from, String to);

  /// No description provided for @epReachLong.
  ///
  /// In en, this message translates to:
  /// **'{kg} takes more than {n} months'**
  String epReachLong(String kg, int n);

  /// No description provided for @epReachOpen.
  ///
  /// In en, this message translates to:
  /// **'{kg} from {from}, maybe later'**
  String epReachOpen(String kg, String from);

  /// No description provided for @epWhyBestLose.
  ///
  /// In en, this message translates to:
  /// **'Steady is easier to keep up than fast, and it protects your muscle.'**
  String get epWhyBestLose;

  /// No description provided for @epWhyBestGentle.
  ///
  /// In en, this message translates to:
  /// **'A small change suits you best right now, and small changes last.'**
  String get epWhyBestGentle;

  /// No description provided for @epWhyBestGain.
  ///
  /// In en, this message translates to:
  /// **'Enough extra to grow, not so much that most of it becomes fat.'**
  String get epWhyBestGain;

  /// No description provided for @epWhyBestRecomp.
  ///
  /// In en, this message translates to:
  /// **'A touch under what you use, with plenty of protein.'**
  String get epWhyBestRecomp;

  /// No description provided for @epWhyBestHold.
  ///
  /// In en, this message translates to:
  /// **'Eating about what you use keeps your weight where it is.'**
  String get epWhyBestHold;

  /// No description provided for @epAdjust.
  ///
  /// In en, this message translates to:
  /// **'Your day in numbers'**
  String get epAdjust;

  /// No description provided for @epAdjustHint.
  ///
  /// In en, this message translates to:
  /// **'Change anything you like. We stay inside safe limits.'**
  String get epAdjustHint;

  /// No description provided for @epWhyKcalLess.
  ///
  /// In en, this message translates to:
  /// **'{energy} less than your body uses.'**
  String epWhyKcalLess(String energy);

  /// No description provided for @epWhyKcalMore.
  ///
  /// In en, this message translates to:
  /// **'{energy} more than your body uses.'**
  String epWhyKcalMore(String energy);

  /// No description provided for @epWhyKcalSame.
  ///
  /// In en, this message translates to:
  /// **'About what your body uses.'**
  String get epWhyKcalSame;

  /// No description provided for @epWhyProtein.
  ///
  /// In en, this message translates to:
  /// **'{g} g per kg of body weight. It keeps you full and looks after your muscle.'**
  String epWhyProtein(String g);

  /// No description provided for @epWhyProteinRef.
  ///
  /// In en, this message translates to:
  /// **'{g} g per kg, counted on {kg}, because extra body fat needs little protein.'**
  String epWhyProteinRef(String g, String kg);

  /// No description provided for @epWhyProteinKidney.
  ///
  /// In en, this message translates to:
  /// **'Kept low because of your kidneys. Your doctor\'s number comes first.'**
  String get epWhyProteinKidney;

  /// No description provided for @epWhyFat.
  ///
  /// In en, this message translates to:
  /// **'Your body needs some fat for hormones and vitamins.'**
  String get epWhyFat;

  /// No description provided for @epWhyCarbs.
  ///
  /// In en, this message translates to:
  /// **'The rest of your energy, and fuel for training.'**
  String get epWhyCarbs;

  /// No description provided for @epWhyFiber.
  ///
  /// In en, this message translates to:
  /// **'About 14 g for every 1,000 kcal. Good for digestion and feeling full.'**
  String get epWhyFiber;

  /// No description provided for @epWhyWater.
  ///
  /// In en, this message translates to:
  /// **'About 35 ml per kg. Drink more when it is hot or you sweat.'**
  String get epWhyWater;

  /// No description provided for @epWaterAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask your doctor how much to drink. We leave your water goal as it is.'**
  String get epWaterAsk;

  /// No description provided for @epEstimate.
  ///
  /// In en, this message translates to:
  /// **'This is an estimate, not medical advice. Real needs can differ by 10 percent or more, so the plan checks itself against your weight.'**
  String get epEstimate;

  /// No description provided for @epBurnedOff.
  ///
  /// In en, this message translates to:
  /// **'Training is already counted in these numbers, so adding burned calories will be switched off.'**
  String get epBurnedOff;

  /// No description provided for @epRestOff.
  ///
  /// In en, this message translates to:
  /// **'One target for every day replaces your separate rest day goals.'**
  String get epRestOff;

  /// No description provided for @epUse.
  ///
  /// In en, this message translates to:
  /// **'Use this plan'**
  String get epUse;

  /// No description provided for @epUsed.
  ///
  /// In en, this message translates to:
  /// **'Your plan is set'**
  String get epUsed;

  /// No description provided for @epNoteMinor.
  ///
  /// In en, this message translates to:
  /// **'You are still growing, so there are no calorie cuts here. Good habits do more for you. If weight is on your mind, a parent and a doctor can help.'**
  String get epNoteMinor;

  /// No description provided for @epNotePregnant.
  ///
  /// In en, this message translates to:
  /// **'Your body needs extra energy and care now, so there are no calorie cuts here. Your doctor or midwife can tell you what fits.'**
  String get epNotePregnant;

  /// No description provided for @epNoteEating.
  ///
  /// In en, this message translates to:
  /// **'Thank you for telling us. Counting can be hard after an eating disorder, so this plan has habits and no numbers. A doctor or dietitian you trust is the best guide.'**
  String get epNoteEating;

  /// No description provided for @epNoteUnderweight.
  ///
  /// In en, this message translates to:
  /// **'Your weight is on the low side for your height, so this plan does not cut calories. Gaining a little may help you feel stronger. A doctor or dietitian can check with you.'**
  String get epNoteUnderweight;

  /// No description provided for @epNoteUnsaid.
  ///
  /// In en, this message translates to:
  /// **'You chose not to answer the health question, so this plan does not cut calories. You can answer any time to see more.'**
  String get epNoteUnsaid;

  /// No description provided for @epNoteDiabetes.
  ///
  /// In en, this message translates to:
  /// **'Food changes can change your blood sugar and how your medicine works. Please talk with your doctor before you start.'**
  String get epNoteDiabetes;

  /// No description provided for @epNoteKidney.
  ///
  /// In en, this message translates to:
  /// **'Protein, salt and drinks matter with kidney disease. Please go by your doctor or dietitian before these numbers.'**
  String get epNoteKidney;

  /// No description provided for @epNoteHeart.
  ///
  /// In en, this message translates to:
  /// **'Please show this plan to your doctor before you start, also for how much to drink and how hard to train.'**
  String get epNoteHeart;

  /// No description provided for @epNoteOlder.
  ///
  /// In en, this message translates to:
  /// **'After 65, keeping muscle matters most. Eat protein at each meal, train your strength, and talk with your doctor before losing weight.'**
  String get epNoteOlder;

  /// No description provided for @epNoteLowRoom.
  ///
  /// In en, this message translates to:
  /// **'You are already near the low end for your height, so this plan keeps your weight steady.'**
  String get epNoteLowRoom;

  /// No description provided for @epNoteAtFloor.
  ///
  /// In en, this message translates to:
  /// **'We do not go below {energy} a day. Walking more is a kinder way to speed up than eating less.'**
  String epNoteAtFloor(String energy);

  /// No description provided for @epNoteTargetRaised.
  ///
  /// In en, this message translates to:
  /// **'Your target was moved to {kg}, the lowest one here for your height.'**
  String epNoteTargetRaised(String kg);

  /// No description provided for @epNoteNeedsTraining.
  ///
  /// In en, this message translates to:
  /// **'Muscle needs a reason to grow. Two or three strength days a week make this work.'**
  String get epNoteNeedsTraining;

  /// No description provided for @epNoteLongRoad.
  ///
  /// In en, this message translates to:
  /// **'This is a long road, and that is fine. Think in steps of a few months and take breaks at a steady weight.'**
  String get epNoteLongRoad;

  /// No description provided for @epNoteRecompSlow.
  ///
  /// In en, this message translates to:
  /// **'The scale may hardly move. Watch your waist, your photos and your lifts.'**
  String get epNoteRecompSlow;

  /// No description provided for @epHabitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Habits first'**
  String get epHabitsTitle;

  /// No description provided for @epHabitsBody.
  ///
  /// In en, this message translates to:
  /// **'No strict numbers. Pick one or two and let them grow.'**
  String get epHabitsBody;

  /// No description provided for @epHabitMeals.
  ///
  /// In en, this message translates to:
  /// **'Eat at regular times, about three meals and a snack'**
  String get epHabitMeals;

  /// No description provided for @epHabitProtein.
  ///
  /// In en, this message translates to:
  /// **'Have some protein at each meal'**
  String get epHabitProtein;

  /// No description provided for @epHabitPlants.
  ///
  /// In en, this message translates to:
  /// **'Add a fruit or a vegetable to every meal'**
  String get epHabitPlants;

  /// No description provided for @epHabitMove.
  ///
  /// In en, this message translates to:
  /// **'Move in a way you enjoy on most days'**
  String get epHabitMove;

  /// No description provided for @epHabitSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep enough and drink when you are thirsty'**
  String get epHabitSleep;

  /// No description provided for @epHideNumbers.
  ///
  /// In en, this message translates to:
  /// **'Hide calories and weight in the app'**
  String get epHideNumbers;

  /// No description provided for @epHideNumbersHint.
  ///
  /// In en, this message translates to:
  /// **'You can bring them back with the sliders button on Food.'**
  String get epHideNumbersHint;

  /// No description provided for @epToday.
  ///
  /// In en, this message translates to:
  /// **'Your target today'**
  String get epToday;

  /// No description provided for @epEditedNote.
  ///
  /// In en, this message translates to:
  /// **'You changed the numbers by hand. The plan says {energy}.'**
  String epEditedNote(String energy);

  /// No description provided for @epUsePlanNumbers.
  ///
  /// In en, this message translates to:
  /// **'Use the plan\'s numbers'**
  String get epUsePlanNumbers;

  /// No description provided for @epWhyTitle.
  ///
  /// In en, this message translates to:
  /// **'Why these numbers'**
  String get epWhyTitle;

  /// No description provided for @epBurnedOn.
  ///
  /// In en, this message translates to:
  /// **'Adding burned calories is on. Training is already in your target, so it counts twice.'**
  String get epBurnedOn;

  /// No description provided for @epBurnedFix.
  ///
  /// In en, this message translates to:
  /// **'Turn it off'**
  String get epBurnedFix;

  /// No description provided for @epBurnedHint.
  ///
  /// In en, this message translates to:
  /// **'Your plan already includes training, so leave this off.'**
  String get epBurnedHint;

  /// No description provided for @epTrainingIn.
  ///
  /// In en, this message translates to:
  /// **'Training is already counted and spread over the week, so you do not need to add it.'**
  String get epTrainingIn;

  /// No description provided for @epTrendTitle.
  ///
  /// In en, this message translates to:
  /// **'Expected and real weight'**
  String get epTrendTitle;

  /// No description provided for @epExpected.
  ///
  /// In en, this message translates to:
  /// **'Expected'**
  String get epExpected;

  /// No description provided for @epActual.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get epActual;

  /// No description provided for @epTrendEmpty.
  ///
  /// In en, this message translates to:
  /// **'Weigh in two or three times a week. After two weeks you can see how it goes.'**
  String get epTrendEmpty;

  /// No description provided for @epWeighIn.
  ///
  /// In en, this message translates to:
  /// **'Add weight'**
  String get epWeighIn;

  /// No description provided for @epCheckTitle.
  ///
  /// In en, this message translates to:
  /// **'How it is going'**
  String get epCheckTitle;

  /// No description provided for @epCheckEarly.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Give it one more day before judging.} other{Give it {n} more days before judging. Weight jumps around from day to day.}}'**
  String epCheckEarly(int n);

  /// No description provided for @epCheckNeed.
  ///
  /// In en, this message translates to:
  /// **'To compare, we need at least four weigh-ins over ten days or more.'**
  String get epCheckNeed;

  /// No description provided for @epCheckOn.
  ///
  /// In en, this message translates to:
  /// **'You are moving about as planned. Keep going like this.'**
  String get epCheckOn;

  /// No description provided for @epCheckPace.
  ///
  /// In en, this message translates to:
  /// **'Expected {expected} a week, real {actual} a week.'**
  String epCheckPace(String expected, String actual);

  /// No description provided for @epCheckLess.
  ///
  /// In en, this message translates to:
  /// **'Your body seems to use a bit less than we guessed. We suggest {energy} a day from now on.'**
  String epCheckLess(String energy);

  /// No description provided for @epCheckMore.
  ///
  /// In en, this message translates to:
  /// **'Your body seems to use a bit more than we guessed. We suggest {energy} a day from now on.'**
  String epCheckMore(String energy);

  /// No description provided for @epCheckNoLogs.
  ///
  /// In en, this message translates to:
  /// **'There are few food logs, so this goes by weight alone.'**
  String get epCheckNoLogs;

  /// No description provided for @epCheckGap.
  ///
  /// In en, this message translates to:
  /// **'You logged about {logged} a day and the target is {target}. The numbers may be fine as they are, so we would not change them yet.'**
  String epCheckGap(String logged, String target);

  /// No description provided for @epCheckFloor.
  ///
  /// In en, this message translates to:
  /// **'Progress is slower than planned, and eating less would go under the safe limit. A few more walks, or a week or two at a steady weight, are better next steps.'**
  String get epCheckFloor;

  /// No description provided for @epCheckLow.
  ///
  /// In en, this message translates to:
  /// **'Your target is below what we would suggest for you now. {energy} a day would keep your weight steady.'**
  String epCheckLow(String energy);

  /// No description provided for @epCheckReached.
  ///
  /// In en, this message translates to:
  /// **'You reached the weight you had in mind. A plan that keeps it steady is a good next step.'**
  String get epCheckReached;

  /// No description provided for @epCheckHabits.
  ///
  /// In en, this message translates to:
  /// **'Nothing to measure here. How you feel is a good sign too.'**
  String get epCheckHabits;

  /// No description provided for @epAccept.
  ///
  /// In en, this message translates to:
  /// **'Change it'**
  String get epAccept;

  /// No description provided for @epNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get epNotNow;

  /// No description provided for @epNextPlan.
  ///
  /// In en, this message translates to:
  /// **'Make the next plan'**
  String get epNextPlan;

  /// No description provided for @epAccepted.
  ///
  /// In en, this message translates to:
  /// **'Target changed'**
  String get epAccepted;

  /// No description provided for @epFoodsTitle.
  ///
  /// In en, this message translates to:
  /// **'Protein ideas'**
  String get epFoodsTitle;

  /// No description provided for @epFoodsAbout.
  ///
  /// In en, this message translates to:
  /// **'Portions are a guide.'**
  String get epFoodsAbout;

  /// No description provided for @epFoodsJain.
  ///
  /// In en, this message translates to:
  /// **'Cook without onion, garlic and other roots.'**
  String get epFoodsJain;

  /// No description provided for @epFoodLine.
  ///
  /// In en, this message translates to:
  /// **'{amount}, {energy}'**
  String epFoodLine(String amount, String energy);

  /// No description provided for @epChange.
  ///
  /// In en, this message translates to:
  /// **'Change my answers'**
  String get epChange;

  /// No description provided for @epForget.
  ///
  /// In en, this message translates to:
  /// **'Delete my health answers'**
  String get epForget;

  /// No description provided for @epForgetHint.
  ///
  /// In en, this message translates to:
  /// **'They are only on this phone'**
  String get epForgetHint;

  /// No description provided for @epForgetBody.
  ///
  /// In en, this message translates to:
  /// **'The app will not suggest eating less until you answer again.'**
  String get epForgetBody;

  /// No description provided for @epForgot.
  ///
  /// In en, this message translates to:
  /// **'Health answers deleted'**
  String get epForgot;

  /// No description provided for @epDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete this plan'**
  String get epDelete;

  /// No description provided for @epDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Your food goals stay as they are until you change them.'**
  String get epDeleteBody;

  /// No description provided for @kcalEaten.
  ///
  /// In en, this message translates to:
  /// **'Eaten'**
  String get kcalEaten;

  /// No description provided for @kcalRemaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get kcalRemaining;

  /// No description provided for @waterTapHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the glass: + {amount}'**
  String waterTapHint(String amount);

  /// No description provided for @shakeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Tap to pick your shake'**
  String get shakeEmpty;

  /// No description provided for @shakeTapHint.
  ///
  /// In en, this message translates to:
  /// **'Tap: + {name}'**
  String shakeTapHint(String name);

  /// No description provided for @shakePick.
  ///
  /// In en, this message translates to:
  /// **'Your shake'**
  String get shakePick;

  /// No description provided for @shakePickHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the shaker and it gets logged in one go.'**
  String get shakePickHint;

  /// No description provided for @proteinLetter.
  ///
  /// In en, this message translates to:
  /// **'P'**
  String get proteinLetter;

  /// No description provided for @carbsLetter.
  ///
  /// In en, this message translates to:
  /// **'C'**
  String get carbsLetter;

  /// No description provided for @fatLetter.
  ///
  /// In en, this message translates to:
  /// **'F'**
  String get fatLetter;

  /// No description provided for @addBurnedLabel.
  ///
  /// In en, this message translates to:
  /// **'Add burned calories'**
  String get addBurnedLabel;

  /// No description provided for @addBurnedHint.
  ///
  /// In en, this message translates to:
  /// **'Your goal already counts your usual activity. Turn this on only if you set yourself as sedentary: it adds what each workout burns on top of resting.'**
  String get addBurnedHint;

  /// No description provided for @amountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amountLabel;

  /// No description provided for @amountIn.
  ///
  /// In en, this message translates to:
  /// **'Amount ({unit})'**
  String amountIn(String unit);

  /// No description provided for @bodyweightLabel.
  ///
  /// In en, this message translates to:
  /// **'Bodyweight'**
  String get bodyweightLabel;

  /// No description provided for @copiedMealToast.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 food copied} other{{count} foods copied}}'**
  String copiedMealToast(int count);

  /// No description provided for @deleteSavedMealBody.
  ///
  /// In en, this message translates to:
  /// **'What you already logged stays as it is.'**
  String get deleteSavedMealBody;

  /// No description provided for @fiberLabel.
  ///
  /// In en, this message translates to:
  /// **'Fiber'**
  String get fiberLabel;

  /// No description provided for @sugarLabel.
  ///
  /// In en, this message translates to:
  /// **'Sugar'**
  String get sugarLabel;

  /// No description provided for @sodiumLabel.
  ///
  /// In en, this message translates to:
  /// **'Sodium'**
  String get sodiumLabel;

  /// No description provided for @foodDatabase.
  ///
  /// In en, this message translates to:
  /// **'Food database'**
  String get foodDatabase;

  /// No description provided for @kcalBurned.
  ///
  /// In en, this message translates to:
  /// **'Burned'**
  String get kcalBurned;

  /// No description provided for @mealOptions.
  ///
  /// In en, this message translates to:
  /// **'Meal options'**
  String get mealOptions;

  /// No description provided for @moreNutrients.
  ///
  /// In en, this message translates to:
  /// **'Fiber, sugar and sodium'**
  String get moreNutrients;

  /// No description provided for @ofGoal.
  ///
  /// In en, this message translates to:
  /// **'of {goal} {unit}'**
  String ofGoal(int goal, String unit);

  /// No description provided for @per100.
  ///
  /// In en, this message translates to:
  /// **'per 100 {unit}'**
  String per100(String unit);

  /// No description provided for @perServingShort.
  ///
  /// In en, this message translates to:
  /// **'per serving'**
  String get perServingShort;

  /// No description provided for @foodCategory.
  ///
  /// In en, this message translates to:
  /// **'CATEGORY'**
  String get foodCategory;

  /// No description provided for @portionUnit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 piece} other{{count} pieces}}'**
  String portionUnit(int count);

  /// No description provided for @portionSlice.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 slice} other{{count} slices}}'**
  String portionSlice(int count);

  /// No description provided for @portionScoop.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 scoop} other{{count} scoops}}'**
  String portionScoop(int count);

  /// No description provided for @portionTbsp.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 tbsp} other{{count} tbsp}}'**
  String portionTbsp(int count);

  /// No description provided for @portionTsp.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 tsp} other{{count} tsp}}'**
  String portionTsp(int count);

  /// No description provided for @portionCup.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 cup} other{{count} cups}}'**
  String portionCup(int count);

  /// No description provided for @portionGlass.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 glass} other{{count} glasses}}'**
  String portionGlass(int count);

  /// No description provided for @recentFoods.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get recentFoods;

  /// No description provided for @recipeItems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 food} other{{count} foods}}'**
  String recipeItems(int count);

  /// No description provided for @renameLabel.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get renameLabel;

  /// No description provided for @repeatFrom.
  ///
  /// In en, this message translates to:
  /// **'Repeat from'**
  String get repeatFrom;

  /// No description provided for @repeatNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged for this meal on other days yet.'**
  String get repeatNone;

  /// No description provided for @restDayGoals.
  ///
  /// In en, this message translates to:
  /// **'Different goals on rest days'**
  String get restDayGoals;

  /// No description provided for @trainingDays.
  ///
  /// In en, this message translates to:
  /// **'Training days'**
  String get trainingDays;

  /// No description provided for @restDays.
  ///
  /// In en, this message translates to:
  /// **'Rest days'**
  String get restDays;

  /// No description provided for @trainingDay.
  ///
  /// In en, this message translates to:
  /// **'Training day'**
  String get trainingDay;

  /// No description provided for @saveAsMeal.
  ///
  /// In en, this message translates to:
  /// **'Save as a meal'**
  String get saveAsMeal;

  /// No description provided for @savedMealNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Usual breakfast'**
  String get savedMealNameHint;

  /// No description provided for @savedMealToast.
  ///
  /// In en, this message translates to:
  /// **'Meal saved'**
  String get savedMealToast;

  /// No description provided for @savedMeals.
  ///
  /// In en, this message translates to:
  /// **'Saved meals'**
  String get savedMeals;

  /// No description provided for @searchFoodsHint.
  ///
  /// In en, this message translates to:
  /// **'Search foods'**
  String get searchFoodsHint;

  /// No description provided for @searchFoodsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Search over 500 foods with photos, add your own, or type a whole meal: 2 roti, dal, curd.'**
  String get searchFoodsEmpty;

  /// No description provided for @searchFoodsNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing found for \"{query}\". Create it as your own food.'**
  String searchFoodsNone(String query);

  /// No description provided for @servingWeight.
  ///
  /// In en, this message translates to:
  /// **'GRAMS'**
  String get servingWeight;

  /// No description provided for @weekAverage.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get weekAverage;

  /// No description provided for @weekAvgEnergy.
  ///
  /// In en, this message translates to:
  /// **'Daily average'**
  String get weekAvgEnergy;

  /// No description provided for @weekAvgProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein per day'**
  String get weekAvgProtein;

  /// No description provided for @weekEnergyOnTarget.
  ///
  /// In en, this message translates to:
  /// **'Calories on target'**
  String get weekEnergyOnTarget;

  /// No description provided for @weekProteinOnTarget.
  ///
  /// In en, this message translates to:
  /// **'Protein on target'**
  String get weekProteinOnTarget;

  /// No description provided for @weekProteinAvg.
  ///
  /// In en, this message translates to:
  /// **'{grams} g protein a day'**
  String weekProteinAvg(int grams);

  /// No description provided for @weekDaysOnTarget.
  ///
  /// In en, this message translates to:
  /// **'{met} of {days} days on target'**
  String weekDaysOnTarget(int met, int days);

  /// No description provided for @weekLoggedDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 day logged} other{{count} days logged}}'**
  String weekLoggedDays(int count);

  /// No description provided for @weekNoData.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged yet'**
  String get weekNoData;

  /// No description provided for @weekOnTargetHint.
  ///
  /// In en, this message translates to:
  /// **'On target: calories within 10% of the goal and at least 90% of the protein.'**
  String get weekOnTargetHint;

  /// No description provided for @weightGoalLabel.
  ///
  /// In en, this message translates to:
  /// **'Goal weight'**
  String get weightGoalLabel;

  /// No description provided for @weightGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Goal weight ({unit})'**
  String weightGoalTitle(String unit);

  /// No description provided for @weightGoalLine.
  ///
  /// In en, this message translates to:
  /// **'Goal {weight}'**
  String weightGoalLine(String weight);

  /// No description provided for @weightGoalNone.
  ///
  /// In en, this message translates to:
  /// **'Hold to set a goal'**
  String get weightGoalNone;

  /// No description provided for @weightGoalReached.
  ///
  /// In en, this message translates to:
  /// **'Goal reached'**
  String get weightGoalReached;

  /// No description provided for @weightToLose.
  ///
  /// In en, this message translates to:
  /// **'{weight} to lose'**
  String weightToLose(String weight);

  /// No description provided for @weightToGain.
  ///
  /// In en, this message translates to:
  /// **'{weight} to gain'**
  String weightToGain(String weight);

  /// No description provided for @aminoHis.
  ///
  /// In en, this message translates to:
  /// **'histidine'**
  String get aminoHis;

  /// No description provided for @aminoIle.
  ///
  /// In en, this message translates to:
  /// **'isoleucine'**
  String get aminoIle;

  /// No description provided for @aminoLeu.
  ///
  /// In en, this message translates to:
  /// **'leucine'**
  String get aminoLeu;

  /// No description provided for @aminoLys.
  ///
  /// In en, this message translates to:
  /// **'lysine'**
  String get aminoLys;

  /// No description provided for @aminoSaa.
  ///
  /// In en, this message translates to:
  /// **'methionine'**
  String get aminoSaa;

  /// No description provided for @aminoAaa.
  ///
  /// In en, this message translates to:
  /// **'phenylalanine'**
  String get aminoAaa;

  /// No description provided for @aminoThr.
  ///
  /// In en, this message translates to:
  /// **'threonine'**
  String get aminoThr;

  /// No description provided for @aminoTrp.
  ///
  /// In en, this message translates to:
  /// **'tryptophan'**
  String get aminoTrp;

  /// No description provided for @aminoVal.
  ///
  /// In en, this message translates to:
  /// **'valine'**
  String get aminoVal;

  /// No description provided for @animalProtein.
  ///
  /// In en, this message translates to:
  /// **'Animal protein'**
  String get animalProtein;

  /// No description provided for @proteinQuality.
  ///
  /// In en, this message translates to:
  /// **'Protein quality'**
  String get proteinQuality;

  /// No description provided for @qualityComplete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get qualityComplete;

  /// No description provided for @qualityAlmost.
  ///
  /// In en, this message translates to:
  /// **'Almost complete'**
  String get qualityAlmost;

  /// No description provided for @qualityIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Incomplete'**
  String get qualityIncomplete;

  /// No description provided for @qualityNoData.
  ///
  /// In en, this message translates to:
  /// **'No data yet'**
  String get qualityNoData;

  /// No description provided for @qualityNoDataHint.
  ///
  /// In en, this message translates to:
  /// **'Log foods from the database to see your amino acids.'**
  String get qualityNoDataHint;

  /// No description provided for @qualityAllCovered.
  ///
  /// In en, this message translates to:
  /// **'All nine essential amino acids are covered.'**
  String get qualityAllCovered;

  /// No description provided for @qualityLimiting.
  ///
  /// In en, this message translates to:
  /// **'Short on {amino}. Pair it with foods rich in it.'**
  String qualityLimiting(String amino);

  /// No description provided for @qualityCoverage.
  ///
  /// In en, this message translates to:
  /// **'Based on {pct}% of your protein: your own foods have no amino acid data.'**
  String qualityCoverage(int pct);

  /// No description provided for @fatTypes.
  ///
  /// In en, this message translates to:
  /// **'Fat types'**
  String get fatTypes;

  /// No description provided for @fatSaturated.
  ///
  /// In en, this message translates to:
  /// **'Saturated'**
  String get fatSaturated;

  /// No description provided for @fatMono.
  ///
  /// In en, this message translates to:
  /// **'Mono'**
  String get fatMono;

  /// No description provided for @fatPoly.
  ///
  /// In en, this message translates to:
  /// **'Poly'**
  String get fatPoly;

  /// No description provided for @satLimitLine.
  ///
  /// In en, this message translates to:
  /// **'Saturated {grams} g of {limit} g max (10% of calories)'**
  String satLimitLine(String grams, int limit);

  /// No description provided for @sugarSodium.
  ///
  /// In en, this message translates to:
  /// **'Sugar and sodium'**
  String get sugarSodium;

  /// No description provided for @shakeCard.
  ///
  /// In en, this message translates to:
  /// **'Protein shake'**
  String get shakeCard;

  /// No description provided for @mealOther.
  ///
  /// In en, this message translates to:
  /// **'Meal'**
  String get mealOther;

  /// No description provided for @mealAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a meal'**
  String get mealAdd;

  /// No description provided for @mealAddHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Pre-workout'**
  String get mealAddHint;

  /// No description provided for @mealsOfDay.
  ///
  /// In en, this message translates to:
  /// **'Meals of the day'**
  String get mealsOfDay;

  /// No description provided for @mealsHint.
  ///
  /// In en, this message translates to:
  /// **'Create as many as you want. Removing one moves what you logged in it to the one above.'**
  String get mealsHint;

  /// No description provided for @trackersTitle.
  ///
  /// In en, this message translates to:
  /// **'Customize'**
  String get trackersTitle;

  /// No description provided for @trackersHint.
  ///
  /// In en, this message translates to:
  /// **'Show only what you want to track.'**
  String get trackersHint;

  /// No description provided for @trackersDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily summary'**
  String get trackersDaily;

  /// No description provided for @trackersDetail.
  ///
  /// In en, this message translates to:
  /// **'In detail'**
  String get trackersDetail;

  /// No description provided for @trackersCards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get trackersCards;

  /// No description provided for @prepTitle.
  ///
  /// In en, this message translates to:
  /// **'Meal prep'**
  String get prepTitle;

  /// No description provided for @prepNewShort.
  ///
  /// In en, this message translates to:
  /// **'New batch'**
  String get prepNewShort;

  /// No description provided for @prepNew.
  ///
  /// In en, this message translates to:
  /// **'New batch'**
  String get prepNew;

  /// No description provided for @prepEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit batch'**
  String get prepEdit;

  /// No description provided for @prepHint.
  ///
  /// In en, this message translates to:
  /// **'Log the whole pot once, then eat it bit by bit.'**
  String get prepHint;

  /// No description provided for @prepEmpty.
  ///
  /// In en, this message translates to:
  /// **'Cooked a big batch? Log it once and then just say how much of what is left you ate.'**
  String get prepEmpty;

  /// No description provided for @prepNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Chicken and rice'**
  String get prepNameHint;

  /// No description provided for @prepDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Batch'**
  String get prepDefaultName;

  /// No description provided for @prepIngredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get prepIngredients;

  /// No description provided for @prepAddIngredient.
  ///
  /// In en, this message translates to:
  /// **'Add ingredient'**
  String get prepAddIngredient;

  /// No description provided for @prepCookedWeight.
  ///
  /// In en, this message translates to:
  /// **'COOKED WEIGHT'**
  String get prepCookedWeight;

  /// No description provided for @prepCookedHint.
  ///
  /// In en, this message translates to:
  /// **'Weigh the pot once cooked for exact numbers. Empty uses the raw total ({grams} g).'**
  String prepCookedHint(String grams);

  /// No description provided for @prepNeedWeight.
  ///
  /// In en, this message translates to:
  /// **'Add the cooked weight: some ingredients have no grams.'**
  String get prepNeedWeight;

  /// No description provided for @prepLeftOf.
  ///
  /// In en, this message translates to:
  /// **'{left} left of {total}'**
  String prepLeftOf(String left, String total);

  /// No description provided for @prepOfWhatsLeft.
  ///
  /// In en, this message translates to:
  /// **'% of what is left'**
  String get prepOfWhatsLeft;

  /// No description provided for @prepAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get prepAll;

  /// No description provided for @prepLogAmount.
  ///
  /// In en, this message translates to:
  /// **'Log {grams}'**
  String prepLogAmount(String grams);

  /// No description provided for @prepWeighLeft.
  ///
  /// In en, this message translates to:
  /// **'Weigh what is left'**
  String get prepWeighLeft;

  /// No description provided for @prepFinished.
  ///
  /// In en, this message translates to:
  /// **'This batch is finished.'**
  String get prepFinished;

  /// No description provided for @approxValues.
  ///
  /// In en, this message translates to:
  /// **'Approximate'**
  String get approxValues;

  /// No description provided for @editValues.
  ///
  /// In en, this message translates to:
  /// **'Edit values'**
  String get editValues;

  /// No description provided for @editValuesHint.
  ///
  /// In en, this message translates to:
  /// **'Only changes this entry. To fix the food for next time, edit it from My foods.'**
  String get editValuesHint;

  /// No description provided for @editLibraryHint.
  ///
  /// In en, this message translates to:
  /// **'Saved as your own food, with the same photo'**
  String get editLibraryHint;

  /// No description provided for @per100Line.
  ///
  /// In en, this message translates to:
  /// **'{energy} per 100 {unit}'**
  String per100Line(String energy, String unit);

  /// No description provided for @rawLabel.
  ///
  /// In en, this message translates to:
  /// **'Raw'**
  String get rawLabel;

  /// No description provided for @cookedLabel.
  ///
  /// In en, this message translates to:
  /// **'Cooked'**
  String get cookedLabel;

  /// No description provided for @rawHint.
  ///
  /// In en, this message translates to:
  /// **'Weight before cooking'**
  String get rawHint;

  /// No description provided for @cookedHint.
  ///
  /// In en, this message translates to:
  /// **'Weight once cooked (×{factor} the raw weight)'**
  String cookedHint(String factor);

  /// No description provided for @servingsUnit.
  ///
  /// In en, this message translates to:
  /// **'servings'**
  String get servingsUnit;

  /// No description provided for @logAmount.
  ///
  /// In en, this message translates to:
  /// **'Log · {energy}'**
  String logAmount(String energy);

  /// No description provided for @catFruit.
  ///
  /// In en, this message translates to:
  /// **'Fruit'**
  String get catFruit;

  /// No description provided for @catVeg.
  ///
  /// In en, this message translates to:
  /// **'Veggies'**
  String get catVeg;

  /// No description provided for @catMeat.
  ///
  /// In en, this message translates to:
  /// **'Meat'**
  String get catMeat;

  /// No description provided for @catFish.
  ///
  /// In en, this message translates to:
  /// **'Fish'**
  String get catFish;

  /// No description provided for @catEgg.
  ///
  /// In en, this message translates to:
  /// **'Eggs'**
  String get catEgg;

  /// No description provided for @catDairy.
  ///
  /// In en, this message translates to:
  /// **'Dairy'**
  String get catDairy;

  /// No description provided for @catGrain.
  ///
  /// In en, this message translates to:
  /// **'Grains'**
  String get catGrain;

  /// No description provided for @catBakery.
  ///
  /// In en, this message translates to:
  /// **'Bakery'**
  String get catBakery;

  /// No description provided for @catLegume.
  ///
  /// In en, this message translates to:
  /// **'Legumes'**
  String get catLegume;

  /// No description provided for @catNut.
  ///
  /// In en, this message translates to:
  /// **'Nuts'**
  String get catNut;

  /// No description provided for @catOil.
  ///
  /// In en, this message translates to:
  /// **'Oils'**
  String get catOil;

  /// No description provided for @catPantry.
  ///
  /// In en, this message translates to:
  /// **'Pantry'**
  String get catPantry;

  /// No description provided for @catDrink.
  ///
  /// In en, this message translates to:
  /// **'Drinks'**
  String get catDrink;

  /// No description provided for @catSauce.
  ///
  /// In en, this message translates to:
  /// **'Sauces'**
  String get catSauce;

  /// No description provided for @catSpice.
  ///
  /// In en, this message translates to:
  /// **'Spices'**
  String get catSpice;

  /// No description provided for @searchFoodsPrompt.
  ///
  /// In en, this message translates to:
  /// **'What did you eat?'**
  String get searchFoodsPrompt;

  /// No description provided for @mealLineHint.
  ///
  /// In en, this message translates to:
  /// **'Or type the whole meal: {example}'**
  String mealLineHint(String example);

  /// No description provided for @mealLineExample.
  ///
  /// In en, this message translates to:
  /// **'2 roti, 1 katori dal, curd'**
  String get mealLineExample;

  /// No description provided for @mealLineAddTo.
  ///
  /// In en, this message translates to:
  /// **'Add to {meal}, {day}'**
  String mealLineAddTo(String meal, String day);

  /// No description provided for @mealLineAddedTo.
  ///
  /// In en, this message translates to:
  /// **'Added to {meal}, {day}. Anything else?'**
  String mealLineAddedTo(String meal, String day);

  /// No description provided for @mealLineAddAll.
  ///
  /// In en, this message translates to:
  /// **'Add all: {foods}'**
  String mealLineAddAll(String foods);

  /// No description provided for @mealLineAdd.
  ///
  /// In en, this message translates to:
  /// **'Add: {foods}'**
  String mealLineAdd(String foods);

  /// No description provided for @mealLineRowHint.
  ///
  /// In en, this message translates to:
  /// **'Check the list before it is saved'**
  String get mealLineRowHint;

  /// No description provided for @mealLineTitle.
  ///
  /// In en, this message translates to:
  /// **'Check and log'**
  String get mealLineTitle;

  /// No description provided for @mealLineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing is saved until you tap Log.'**
  String get mealLineSubtitle;

  /// No description provided for @mealLineLog.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Log 1 food} other{Log {count} foods}}'**
  String mealLineLog(int count);

  /// No description provided for @mealLineLogged.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 food logged} other{{count} foods logged}}'**
  String mealLineLogged(int count);

  /// No description provided for @mealLineUnsure.
  ///
  /// In en, this message translates to:
  /// **'Is this right?'**
  String get mealLineUnsure;

  /// No description provided for @mealLineChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get mealLineChange;

  /// No description provided for @mealLineNotFound.
  ///
  /// In en, this message translates to:
  /// **'Not found: {words}'**
  String mealLineNotFound(String words);

  /// No description provided for @mealLineSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get mealLineSearch;

  /// No description provided for @mealLineLeftOut.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 not found, so it is left out} other{{count} not found, so they are left out}}'**
  String mealLineLeftOut(int count);

  /// No description provided for @mealLineDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get mealLineDay;

  /// No description provided for @mealLinePickDay.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get mealLinePickDay;

  /// No description provided for @mealLineProtein.
  ///
  /// In en, this message translates to:
  /// **'{grams} g protein'**
  String mealLineProtein(String grams);

  /// No description provided for @mealLineEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing left to log.'**
  String get mealLineEmpty;

  /// No description provided for @mealLineForget.
  ///
  /// In en, this message translates to:
  /// **'Forget my food choices'**
  String get mealLineForget;

  /// No description provided for @mealLineForgetHint.
  ///
  /// In en, this message translates to:
  /// **'Typed meals go back to the usual matches.'**
  String get mealLineForgetHint;

  /// No description provided for @mealLineForgot.
  ///
  /// In en, this message translates to:
  /// **'Food choices forgotten'**
  String get mealLineForgot;

  /// No description provided for @portionPinch.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 pinch} other{{count} pinches}}'**
  String portionPinch(int count);

  /// No description provided for @portionHandful.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 handful} other{{count} handfuls}}'**
  String portionHandful(int count);

  /// No description provided for @spicesBasics.
  ///
  /// In en, this message translates to:
  /// **'Spices and basics'**
  String get spicesBasics;

  /// No description provided for @spicesHint.
  ///
  /// In en, this message translates to:
  /// **'Small amounts of spices hardly change the calories, so a rough guess is fine. Tap again to add more.'**
  String get spicesHint;

  /// No description provided for @shelfEmpty.
  ///
  /// In en, this message translates to:
  /// **'Search a food or take a photo of yours: the ones you log most will show up here.'**
  String get shelfEmpty;

  /// No description provided for @repeatEntry.
  ///
  /// In en, this message translates to:
  /// **'Log again'**
  String get repeatEntry;

  /// No description provided for @notifSuppChannel.
  ///
  /// In en, this message translates to:
  /// **'Supplements'**
  String get notifSuppChannel;

  /// No description provided for @notifSuppChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder to take your supplements'**
  String get notifSuppChannelWhy;

  /// No description provided for @energySplit.
  ///
  /// In en, this message translates to:
  /// **'Where the calories come from'**
  String get energySplit;

  /// No description provided for @typicalServing.
  ///
  /// In en, this message translates to:
  /// **'Typical serving'**
  String get typicalServing;

  /// No description provided for @cookedYieldLine.
  ///
  /// In en, this message translates to:
  /// **'Weighs {factor}× its raw weight'**
  String cookedYieldLine(String factor);

  /// No description provided for @readyDishes.
  ///
  /// In en, this message translates to:
  /// **'Dishes'**
  String get readyDishes;

  /// No description provided for @weightLastLine.
  ///
  /// In en, this message translates to:
  /// **'Last weigh-in {weight}'**
  String weightLastLine(String weight);

  /// No description provided for @proteinAnimalShort.
  ///
  /// In en, this message translates to:
  /// **'Animal'**
  String get proteinAnimalShort;

  /// No description provided for @proteinPlantShort.
  ///
  /// In en, this message translates to:
  /// **'Plant'**
  String get proteinPlantShort;

  /// No description provided for @kcalFromMacros.
  ///
  /// In en, this message translates to:
  /// **'These macros add up to about {value}'**
  String kcalFromMacros(String value);

  /// No description provided for @useValue.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get useValue;

  /// No description provided for @suppRowHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to mark · hold for details'**
  String get suppRowHint;

  /// No description provided for @suppPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get suppPhoto;

  /// No description provided for @suppDose.
  ///
  /// In en, this message translates to:
  /// **'Dose'**
  String get suppDose;

  /// No description provided for @suppDoseHint.
  ///
  /// In en, this message translates to:
  /// **'5 g, 2 capsules…'**
  String get suppDoseHint;

  /// No description provided for @suppRemind.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get suppRemind;

  /// No description provided for @mealPlanDefault.
  ///
  /// In en, this message translates to:
  /// **'Plan {n}'**
  String mealPlanDefault(int n);

  /// No description provided for @mealPlansTitle.
  ///
  /// In en, this message translates to:
  /// **'Meal plans'**
  String get mealPlansTitle;

  /// No description provided for @mealPlanNew.
  ///
  /// In en, this message translates to:
  /// **'New plan'**
  String get mealPlanNew;

  /// No description provided for @fromPlan.
  ///
  /// In en, this message translates to:
  /// **'From {name}'**
  String fromPlan(String name);

  /// No description provided for @logPlan.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get logPlan;

  /// No description provided for @planFromDay.
  ///
  /// In en, this message translates to:
  /// **'Copy this day'**
  String get planFromDay;

  /// No description provided for @planNewHint.
  ///
  /// In en, this message translates to:
  /// **'Plan your days like your routines, then log a whole meal with one tap.'**
  String get planNewHint;

  /// No description provided for @planLogDay.
  ///
  /// In en, this message translates to:
  /// **'Log the empty meals'**
  String get planLogDay;

  /// No description provided for @planLogged.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 food logged} other{{n} foods logged}}'**
  String planLogged(int n);

  /// No description provided for @planNoPlan.
  ///
  /// In en, this message translates to:
  /// **'No plan'**
  String get planNoPlan;

  /// No description provided for @planWeekHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to give it a plan.'**
  String get planWeekHint;

  /// No description provided for @planDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get planDuplicate;

  /// No description provided for @planDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String planDeleteTitle(String name);

  /// No description provided for @planDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Your logged days stay as they are.'**
  String get planDeleteBody;

  /// No description provided for @sectionBeta.
  ///
  /// In en, this message translates to:
  /// **'Beta'**
  String get sectionBeta;

  /// No description provided for @nutritionBeta.
  ///
  /// In en, this message translates to:
  /// **'Nutrition'**
  String get nutritionBeta;

  /// No description provided for @nutritionBetaHint.
  ///
  /// In en, this message translates to:
  /// **'Meals, water and supplements'**
  String get nutritionBetaHint;

  /// No description provided for @nutritionAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About Nutrition'**
  String get nutritionAboutTitle;

  /// No description provided for @nutritionAboutSub.
  ///
  /// In en, this message translates to:
  /// **'What it does today.'**
  String get nutritionAboutSub;

  /// No description provided for @nutritionAboutWhatTitle.
  ///
  /// In en, this message translates to:
  /// **'Part of your training'**
  String get nutritionAboutWhatTitle;

  /// No description provided for @nutritionAboutWhat.
  ///
  /// In en, this message translates to:
  /// **'A simple way to log meals, water and supplements next to your workouts. The numbers are estimates, not medical advice.'**
  String get nutritionAboutWhat;

  /// No description provided for @nutritionAboutScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Packed food by barcode'**
  String get nutritionAboutScanTitle;

  /// No description provided for @nutritionAboutScan.
  ///
  /// In en, this message translates to:
  /// **'Scan a pack and the numbers come from Open Food Facts, a free public list. Only the barcode is sent, and only for packs you scan. After that the pack works without internet. You can switch this off in Settings.'**
  String get nutritionAboutScan;

  /// No description provided for @nutritionAboutLocalTitle.
  ///
  /// In en, this message translates to:
  /// **'Everything on your phone'**
  String get nutritionAboutLocalTitle;

  /// No description provided for @nutritionAboutLocal.
  ///
  /// In en, this message translates to:
  /// **'Hundreds of foods come inside the app, many with photos. You can add your own and change their values. What you log stays on your phone and in your own backups.'**
  String get nutritionAboutLocal;

  /// No description provided for @nutritionAboutBetaTitle.
  ///
  /// In en, this message translates to:
  /// **'Still in beta'**
  String get nutritionAboutBetaTitle;

  /// No description provided for @nutritionAboutIdeasTitle.
  ///
  /// In en, this message translates to:
  /// **'Ideas and suggestions'**
  String get nutritionAboutIdeasTitle;

  /// No description provided for @nutritionAboutBeta.
  ///
  /// In en, this message translates to:
  /// **'Missing a food or a feature? Tell us. Don\'t need the Food page? Turn it off in Settings and your data stays.'**
  String get nutritionAboutBeta;

  /// No description provided for @nutritionAboutSuggest.
  ///
  /// In en, this message translates to:
  /// **'Suggest an idea'**
  String get nutritionAboutSuggest;

  /// No description provided for @betaAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About the beta'**
  String get betaAboutTitle;

  /// No description provided for @betaAboutWhyTitle.
  ///
  /// In en, this message translates to:
  /// **'Why they are in beta'**
  String get betaAboutWhyTitle;

  /// No description provided for @betaAboutWhy.
  ///
  /// In en, this message translates to:
  /// **'Routes and Recovery already work, but they are young. Some screens and details may still change while they get polished.'**
  String get betaAboutWhy;

  /// No description provided for @betaAboutDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Your data is safe'**
  String get betaAboutDataTitle;

  /// No description provided for @betaAboutData.
  ///
  /// In en, this message translates to:
  /// **'What you log here is saved like the rest and goes into your backup. Turning a beta off only hides it: your data stays.'**
  String get betaAboutData;

  /// No description provided for @betaAboutNextTitle.
  ///
  /// In en, this message translates to:
  /// **'What comes next'**
  String get betaAboutNextTitle;

  /// No description provided for @betaAboutNext.
  ///
  /// In en, this message translates to:
  /// **'They get better with each version, partly thanks to what you tell me. When they feel finished they leave beta, just like Nutrition did.'**
  String get betaAboutNext;

  /// No description provided for @betaAboutIdeas.
  ///
  /// In en, this message translates to:
  /// **'Found something odd or miss a feature? Tell me on GitHub and it goes on the list.'**
  String get betaAboutIdeas;

  /// No description provided for @nutritionAboutOk.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get nutritionAboutOk;

  /// No description provided for @planShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get planShare;

  /// No description provided for @planImport.
  ///
  /// In en, this message translates to:
  /// **'Import a plan'**
  String get planImport;

  /// No description provided for @planImported.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 plan imported} other{{n} plans imported}}'**
  String planImported(int n);

  /// No description provided for @planImportNone.
  ///
  /// In en, this message translates to:
  /// **'That file has no meal plans.'**
  String get planImportNone;

  /// No description provided for @planMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get planMoveUp;

  /// No description provided for @planMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get planMoveDown;

  /// No description provided for @cutoutEdit.
  ///
  /// In en, this message translates to:
  /// **'Touch up cutout'**
  String get cutoutEdit;

  /// No description provided for @cutoutEditHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to erase or restore. Tap an area to remove or bring it back whole. Pinch to zoom.'**
  String get cutoutEditHint;

  /// No description provided for @cutoutErase.
  ///
  /// In en, this message translates to:
  /// **'Erase'**
  String get cutoutErase;

  /// No description provided for @cutoutRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get cutoutRestore;

  /// No description provided for @cutoutReset.
  ///
  /// In en, this message translates to:
  /// **'Back to automatic'**
  String get cutoutReset;

  /// No description provided for @cutoutByHand.
  ///
  /// In en, this message translates to:
  /// **'Cut out by hand'**
  String get cutoutByHand;

  /// No description provided for @notifSuppTitleFor.
  ///
  /// In en, this message translates to:
  /// **'Time to take: {names}'**
  String notifSuppTitleFor(String names);

  /// No description provided for @notifSuppTap.
  ///
  /// In en, this message translates to:
  /// **'Tick it off in StrideLift once you\'ve taken it.'**
  String get notifSuppTap;

  /// No description provided for @suppNoneToday.
  ///
  /// In en, this message translates to:
  /// **'Nothing to take today.'**
  String get suppNoneToday;

  /// No description provided for @suppOtherDays.
  ///
  /// In en, this message translates to:
  /// **'Other days'**
  String get suppOtherDays;

  /// No description provided for @suppEveryN.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Every day} other{Every {n} days}}'**
  String suppEveryN(int n);

  /// No description provided for @suppDaily.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get suppDaily;

  /// No description provided for @suppFromDate.
  ///
  /// In en, this message translates to:
  /// **'from {date}'**
  String suppFromDate(String date);

  /// No description provided for @suppUntilDate.
  ///
  /// In en, this message translates to:
  /// **'until {date}'**
  String suppUntilDate(String date);

  /// No description provided for @suppSomeDays.
  ///
  /// In en, this message translates to:
  /// **'Some days'**
  String get suppSomeDays;

  /// No description provided for @suppEveryShort.
  ///
  /// In en, this message translates to:
  /// **'Every X days'**
  String get suppEveryShort;

  /// No description provided for @suppWhen.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get suppWhen;

  /// No description provided for @suppEveryLead.
  ///
  /// In en, this message translates to:
  /// **'Every'**
  String get suppEveryLead;

  /// No description provided for @suppEveryTail.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{day} other{days}}'**
  String suppEveryTail(int n);

  /// No description provided for @suppStarts.
  ///
  /// In en, this message translates to:
  /// **'Starts'**
  String get suppStarts;

  /// No description provided for @suppEnds.
  ///
  /// In en, this message translates to:
  /// **'Ends'**
  String get suppEnds;

  /// No description provided for @suppTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get suppTomorrow;

  /// No description provided for @suppPickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get suppPickDate;

  /// No description provided for @suppNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get suppNever;

  /// No description provided for @suppOneWeek.
  ///
  /// In en, this message translates to:
  /// **'In 1 week'**
  String get suppOneWeek;

  /// No description provided for @suppOneMonth.
  ///
  /// In en, this message translates to:
  /// **'In 1 month'**
  String get suppOneMonth;

  /// No description provided for @planPickHint.
  ///
  /// In en, this message translates to:
  /// **'Pick the plan for this day, or make a new one.'**
  String get planPickHint;

  /// No description provided for @planSetForDay.
  ///
  /// In en, this message translates to:
  /// **'Plan set for {day}'**
  String planSetForDay(String day);

  /// No description provided for @planSaved.
  ///
  /// In en, this message translates to:
  /// **'Plan saved'**
  String get planSaved;

  /// No description provided for @planDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get planDiscardTitle;

  /// No description provided for @planDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'What you changed won\'t be saved.'**
  String get planDiscardBody;

  /// No description provided for @planDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get planDiscard;

  /// No description provided for @planEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit plan'**
  String get planEdit;

  /// No description provided for @planNameHint.
  ///
  /// In en, this message translates to:
  /// **'Plan name'**
  String get planNameHint;

  /// No description provided for @planDaysQuestion.
  ///
  /// In en, this message translates to:
  /// **'Which days?'**
  String get planDaysQuestion;

  /// No description provided for @planDaysHint.
  ///
  /// In en, this message translates to:
  /// **'On those days it shows up in Nutrition so you can log it in one tap.'**
  String get planDaysHint;

  /// No description provided for @planDaysNone.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one day, or it won\'t show up anywhere.'**
  String get planDaysNone;

  /// No description provided for @planNothingToLog.
  ///
  /// In en, this message translates to:
  /// **'Those meals are already logged'**
  String get planNothingToLog;

  /// No description provided for @planSave.
  ///
  /// In en, this message translates to:
  /// **'Save plan'**
  String get planSave;

  /// No description provided for @planToday.
  ///
  /// In en, this message translates to:
  /// **'Today\'s plan'**
  String get planToday;

  /// No description provided for @planLogRest.
  ///
  /// In en, this message translates to:
  /// **'Log the rest'**
  String get planLogRest;

  /// No description provided for @dishNew.
  ///
  /// In en, this message translates to:
  /// **'Create my dish'**
  String get dishNew;

  /// No description provided for @dishNewHint.
  ///
  /// In en, this message translates to:
  /// **'Pick ingredients and amounts, save it and log it in one tap.'**
  String get dishNewHint;

  /// No description provided for @dishEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit dish'**
  String get dishEdit;

  /// No description provided for @dishNameHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. Mum\'s lentils'**
  String get dishNameHint;

  /// No description provided for @dishIngredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get dishIngredients;

  /// No description provided for @dishEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Add what goes in it with the amount you usually eat.'**
  String get dishEmptyHint;

  /// No description provided for @dishSave.
  ///
  /// In en, this message translates to:
  /// **'Save dish'**
  String get dishSave;

  /// No description provided for @dishNeedsName.
  ///
  /// In en, this message translates to:
  /// **'Give it a name'**
  String get dishNeedsName;

  /// No description provided for @dishNeedsItems.
  ///
  /// In en, this message translates to:
  /// **'Add at least one ingredient'**
  String get dishNeedsItems;

  /// No description provided for @suppHistory.
  ///
  /// In en, this message translates to:
  /// **'Last 14 days'**
  String get suppHistory;

  /// No description provided for @suppTakenOf.
  ///
  /// In en, this message translates to:
  /// **'{n} of {total} taken'**
  String suppTakenOf(int n, int total);

  /// No description provided for @suppNoReminder.
  ///
  /// In en, this message translates to:
  /// **'No reminder'**
  String get suppNoReminder;

  /// No description provided for @suppMarkTaken.
  ///
  /// In en, this message translates to:
  /// **'Mark as taken'**
  String get suppMarkTaken;

  /// No description provided for @suppUnmark.
  ///
  /// In en, this message translates to:
  /// **'Unmark'**
  String get suppUnmark;

  /// No description provided for @suppEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get suppEdit;

  /// No description provided for @mealMoveTo.
  ///
  /// In en, this message translates to:
  /// **'Move to'**
  String get mealMoveTo;

  /// No description provided for @mealClear.
  ///
  /// In en, this message translates to:
  /// **'Clear meal'**
  String get mealClear;

  /// No description provided for @savedShort.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get savedShort;

  /// No description provided for @fastCareTitle.
  ///
  /// In en, this message translates to:
  /// **'Fasting is resting'**
  String get fastCareTitle;

  /// No description provided for @fastCareBody.
  ///
  /// In en, this message translates to:
  /// **'Regular meals do you more good right now. Your earlier fasts are still saved.'**
  String get fastCareBody;

  /// No description provided for @fastAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Have you asked your doctor?'**
  String get fastAskTitle;

  /// No description provided for @fastAskPregnant.
  ///
  /// In en, this message translates to:
  /// **'Fasting during pregnancy is not safe for everyone. Please ask your doctor or midwife first.'**
  String get fastAskPregnant;

  /// No description provided for @fastAskDiabetes.
  ///
  /// In en, this message translates to:
  /// **'With diabetes, fasting can make your blood sugar drop too low. Please ask your doctor first.'**
  String get fastAskDiabetes;

  /// No description provided for @fastAskYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, it is fine for me'**
  String get fastAskYes;

  /// No description provided for @widgetEnergyHidden.
  ///
  /// In en, this message translates to:
  /// **'Calories are hidden in the app'**
  String get widgetEnergyHidden;

  /// No description provided for @foodLoggedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 food logged} other{{count} foods logged}}'**
  String foodLoggedCount(int count);

  /// No description provided for @dishOneServing.
  ///
  /// In en, this message translates to:
  /// **'1 serving'**
  String get dishOneServing;

  /// No description provided for @dishServings.
  ///
  /// In en, this message translates to:
  /// **'{n} servings'**
  String dishServings(String n);

  /// No description provided for @dishMakes.
  ///
  /// In en, this message translates to:
  /// **'How many servings does it make?'**
  String get dishMakes;

  /// No description provided for @dishMakesHint.
  ///
  /// In en, this message translates to:
  /// **'Count everyone who eats from the pot. You log one serving at a time.'**
  String get dishMakesHint;

  /// No description provided for @dishFor.
  ///
  /// In en, this message translates to:
  /// **'Ingredients for {servings}'**
  String dishFor(String servings);

  /// No description provided for @dishSodium.
  ///
  /// In en, this message translates to:
  /// **'One serving has about {mg} mg of sodium. The daily guideline is 2,000 mg (WHO).'**
  String dishSodium(String mg);

  /// No description provided for @spoonTea.
  ///
  /// In en, this message translates to:
  /// **'Teaspoon'**
  String get spoonTea;

  /// No description provided for @spoonTable.
  ///
  /// In en, this message translates to:
  /// **'Tablespoon'**
  String get spoonTable;

  /// No description provided for @mealCleared.
  ///
  /// In en, this message translates to:
  /// **'Meal cleared'**
  String get mealCleared;

  /// No description provided for @movedMealToast.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 food moved} other{{count} foods moved}}'**
  String movedMealToast(int count);

  /// No description provided for @repeatWholeDay.
  ///
  /// In en, this message translates to:
  /// **'Repeat the whole day'**
  String get repeatWholeDay;

  /// No description provided for @createFoodNamed.
  ///
  /// In en, this message translates to:
  /// **'Create “{name}”'**
  String createFoodNamed(String name);

  /// No description provided for @entryDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get entryDay;

  /// No description provided for @movedToDay.
  ///
  /// In en, this message translates to:
  /// **'Moved'**
  String get movedToDay;

  /// No description provided for @favFoodsHint.
  ///
  /// In en, this message translates to:
  /// **'Tap ☆ on a food'**
  String get favFoodsHint;

  /// No description provided for @favFoodsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Tap the star on any food to keep it here, one tap away.'**
  String get favFoodsEmpty;

  /// No description provided for @savedMealsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 meal} other{{count} meals}}'**
  String savedMealsCount(int count);

  /// No description provided for @savedMealsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Save a meal from its ••• menu, or build your own dish.'**
  String get savedMealsEmpty;

  /// No description provided for @sugarLimitLabel.
  ///
  /// In en, this message translates to:
  /// **'Sugar limit'**
  String get sugarLimitLabel;

  /// No description provided for @sodiumLimitLabel.
  ///
  /// In en, this message translates to:
  /// **'Sodium limit'**
  String get sodiumLimitLabel;

  /// No description provided for @waterOptions.
  ///
  /// In en, this message translates to:
  /// **'Water options'**
  String get waterOptions;

  /// No description provided for @waterNone.
  ///
  /// In en, this message translates to:
  /// **'No water logged yet.'**
  String get waterNone;

  /// No description provided for @waterDailyGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily water'**
  String get waterDailyGoal;

  /// No description provided for @trackersScreen.
  ///
  /// In en, this message translates to:
  /// **'Screen'**
  String get trackersScreen;

  /// No description provided for @vesselMotion.
  ///
  /// In en, this message translates to:
  /// **'Moving water and shake'**
  String get vesselMotion;

  /// No description provided for @vesselMotionHint.
  ///
  /// In en, this message translates to:
  /// **'Turn it off if the screen feels slow: the glasses still fill up, they just stop moving.'**
  String get vesselMotionHint;

  /// No description provided for @planFixedWeek.
  ///
  /// In en, this message translates to:
  /// **'Fixed week'**
  String get planFixedWeek;

  /// No description provided for @planRotation.
  ///
  /// In en, this message translates to:
  /// **'Rotation'**
  String get planRotation;

  /// No description provided for @rotationTitle.
  ///
  /// In en, this message translates to:
  /// **'ROTATION'**
  String get rotationTitle;

  /// No description provided for @rotationHint.
  ///
  /// In en, this message translates to:
  /// **'Next up is whatever follows your last workout, whatever the day.'**
  String get rotationHint;

  /// No description provided for @rotationEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add your routines in the order you’ll do them: A, B, C…'**
  String get rotationEmpty;

  /// No description provided for @rotationProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done this round'**
  String rotationProgress(int done, int total);

  /// No description provided for @rotationNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get rotationNext;

  /// No description provided for @rotationAdd.
  ///
  /// In en, this message translates to:
  /// **'Add routines'**
  String get rotationAdd;

  /// No description provided for @rotationPickHint.
  ///
  /// In en, this message translates to:
  /// **'They go in the order you tap them.'**
  String get rotationPickHint;

  /// No description provided for @rotationSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip to the next one'**
  String get rotationSkip;

  /// No description provided for @rotationRestart.
  ///
  /// In en, this message translates to:
  /// **'Start a new round'**
  String get rotationRestart;

  /// No description provided for @rotationMakeNext.
  ///
  /// In en, this message translates to:
  /// **'Make it the next one'**
  String get rotationMakeNext;

  /// No description provided for @rotationRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from rotation'**
  String get rotationRemove;

  /// No description provided for @rotationPlace.
  ///
  /// In en, this message translates to:
  /// **'{n} of {total} in the rotation'**
  String rotationPlace(int n, int total);

  /// No description provided for @moveToDay.
  ///
  /// In en, this message translates to:
  /// **'Move to another day'**
  String get moveToDay;

  /// No description provided for @moveToDayHint.
  ///
  /// In en, this message translates to:
  /// **'Just this once; your week stays the same.'**
  String get moveToDayHint;

  /// No description provided for @movedToast.
  ///
  /// In en, this message translates to:
  /// **'Workout moved'**
  String get movedToast;

  /// No description provided for @backToPlan.
  ///
  /// In en, this message translates to:
  /// **'Back to my week'**
  String get backToPlan;

  /// No description provided for @tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get tomorrow;

  /// No description provided for @untrainedTab.
  ///
  /// In en, this message translates to:
  /// **'Untrained'**
  String get untrainedTab;

  /// No description provided for @untrainedRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get untrainedRecent;

  /// No description provided for @untrainedLong.
  ///
  /// In en, this message translates to:
  /// **'Long ago'**
  String get untrainedLong;

  /// No description provided for @untrainedWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting the longest: {list}'**
  String untrainedWaiting(String list);

  /// No description provided for @untrainedAllRecent.
  ///
  /// In en, this message translates to:
  /// **'Every muscle got work this week. Nice.'**
  String get untrainedAllRecent;

  /// No description provided for @trainedAgo.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{Trained today} =1{Trained yesterday} other{{n} days ago}}'**
  String trainedAgo(int n);

  /// No description provided for @neverTrained.
  ///
  /// In en, this message translates to:
  /// **'Not trained yet'**
  String get neverTrained;

  /// No description provided for @layoutSetting.
  ///
  /// In en, this message translates to:
  /// **'Workout layout'**
  String get layoutSetting;

  /// No description provided for @layoutCards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get layoutCards;

  /// No description provided for @layoutList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get layoutList;

  /// No description provided for @layoutHint.
  ///
  /// In en, this message translates to:
  /// **'Cards show one exercise at a time. List shows the whole workout on one screen, set by set.'**
  String get layoutHint;

  /// No description provided for @layoutRowHint.
  ///
  /// In en, this message translates to:
  /// **'One exercise at a time, or the whole workout as a list'**
  String get layoutRowHint;

  /// No description provided for @previousCol.
  ///
  /// In en, this message translates to:
  /// **'PREVIOUS'**
  String get previousCol;

  /// No description provided for @usePrevious.
  ///
  /// In en, this message translates to:
  /// **'Use last time’s numbers'**
  String get usePrevious;

  /// No description provided for @skipShort.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skipShort;

  /// No description provided for @moveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get moveUp;

  /// No description provided for @moveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get moveDown;

  /// No description provided for @widgetNutritionOff.
  ///
  /// In en, this message translates to:
  /// **'Turn on Nutrition in Settings › Beta to use this widget.'**
  String get widgetNutritionOff;

  /// No description provided for @widgetNutritionOffHome.
  ///
  /// In en, this message translates to:
  /// **'Turn on Nutrition in Settings › Home to use this widget.'**
  String get widgetNutritionOffHome;

  /// No description provided for @widgetPickShake.
  ///
  /// In en, this message translates to:
  /// **'Pick your shake'**
  String get widgetPickShake;

  /// No description provided for @heatRangeSetting.
  ///
  /// In en, this message translates to:
  /// **'Activity calendar'**
  String get heatRangeSetting;

  /// No description provided for @heatRangeWeeks.
  ///
  /// In en, this message translates to:
  /// **'12 weeks'**
  String get heatRangeWeeks;

  /// No description provided for @heatRangeYear.
  ///
  /// In en, this message translates to:
  /// **'12 months'**
  String get heatRangeYear;

  /// No description provided for @heatRangeHint.
  ///
  /// In en, this message translates to:
  /// **'12 months shows the whole year. Swipe it sideways to go back, all the way to your first workout.'**
  String get heatRangeHint;

  /// No description provided for @pdfPlan.
  ///
  /// In en, this message translates to:
  /// **'Plan as PDF'**
  String get pdfPlan;

  /// No description provided for @pdfPlanHint.
  ///
  /// In en, this message translates to:
  /// **'A clean sheet with your week and every routine, ready to print or send.'**
  String get pdfPlanHint;

  /// No description provided for @pdfExport.
  ///
  /// In en, this message translates to:
  /// **'Export as PDF'**
  String get pdfExport;

  /// No description provided for @pdfFooter.
  ///
  /// In en, this message translates to:
  /// **'Free and open source'**
  String get pdfFooter;

  /// No description provided for @shakeTag.
  ///
  /// In en, this message translates to:
  /// **'It’s a shake'**
  String get shakeTag;

  /// No description provided for @shakeTagHint.
  ///
  /// In en, this message translates to:
  /// **'It shows up in Your shake'**
  String get shakeTagHint;

  /// No description provided for @shakeNone.
  ///
  /// In en, this message translates to:
  /// **'Mark your shakes and only those show up here.'**
  String get shakeNone;

  /// No description provided for @shakeMarkLabel.
  ///
  /// In en, this message translates to:
  /// **'MARK AS A SHAKE'**
  String get shakeMarkLabel;

  /// No description provided for @shakeNew.
  ///
  /// In en, this message translates to:
  /// **'New shake'**
  String get shakeNew;

  /// No description provided for @shakeUntag.
  ///
  /// In en, this message translates to:
  /// **'Not a shake'**
  String get shakeUntag;

  /// No description provided for @pdfKicker.
  ///
  /// In en, this message translates to:
  /// **'TRAINING PLAN'**
  String get pdfKicker;

  /// No description provided for @pdfStatDays.
  ///
  /// In en, this message translates to:
  /// **'DAYS / WEEK'**
  String get pdfStatDays;

  /// No description provided for @pdfStatMinutes.
  ///
  /// In en, this message translates to:
  /// **'MIN / WORKOUT'**
  String get pdfStatMinutes;

  /// No description provided for @pdfMinutes.
  ///
  /// In en, this message translates to:
  /// **'≈ {n} min'**
  String pdfMinutes(int n);

  /// No description provided for @workoutNotesTitle.
  ///
  /// In en, this message translates to:
  /// **'Exercise notes'**
  String get workoutNotesTitle;

  /// No description provided for @workoutNoteEvery.
  ///
  /// In en, this message translates to:
  /// **'Every time'**
  String get workoutNoteEvery;

  /// No description provided for @workoutNoteNext.
  ///
  /// In en, this message translates to:
  /// **'Next time'**
  String get workoutNoteNext;

  /// No description provided for @workoutNoteEveryHint.
  ///
  /// In en, this message translates to:
  /// **'Shows each time you do this exercise. Good for seat or pulley settings.'**
  String get workoutNoteEveryHint;

  /// No description provided for @workoutNoteNextHint.
  ///
  /// In en, this message translates to:
  /// **'Shows the next time only, then goes away.'**
  String get workoutNoteNextHint;

  /// No description provided for @workoutNoteFromLast.
  ///
  /// In en, this message translates to:
  /// **'From last time · {date}'**
  String workoutNoteFromLast(String date);

  /// No description provided for @workoutNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Seat in hole 2, pulley at 19…'**
  String get workoutNoteHint;

  /// No description provided for @notePinWorkout.
  ///
  /// In en, this message translates to:
  /// **'Show during workouts'**
  String get notePinWorkout;

  /// No description provided for @assistedSetting.
  ///
  /// In en, this message translates to:
  /// **'Assisted machine'**
  String get assistedSetting;

  /// No description provided for @assistedSettingHint.
  ///
  /// In en, this message translates to:
  /// **'The weight helps you, so less is better: your records and suggestions go down.'**
  String get assistedSettingHint;

  /// No description provided for @assistedRecordHint.
  ///
  /// In en, this message translates to:
  /// **'Least assistance'**
  String get assistedRecordHint;

  /// No description provided for @trainAgainLabel.
  ///
  /// In en, this message translates to:
  /// **'Haven’t trained yet? Remind me again'**
  String get trainAgainLabel;

  /// No description provided for @trainAgainOff.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get trainAgainOff;

  /// No description provided for @trainAgainAfter.
  ///
  /// In en, this message translates to:
  /// **'+{n} h'**
  String trainAgainAfter(int n);

  /// No description provided for @trainAgainHint.
  ///
  /// In en, this message translates to:
  /// **'Just once, and only if you haven’t logged a workout that day.'**
  String get trainAgainHint;

  /// No description provided for @notifTrainAgainBody.
  ///
  /// In en, this message translates to:
  /// **'There’s still time to train today.'**
  String get notifTrainAgainBody;

  /// No description provided for @motTitleTrain1.
  ///
  /// In en, this message translates to:
  /// **'Time to move a little'**
  String get motTitleTrain1;

  /// No description provided for @motTitleTrain2.
  ///
  /// In en, this message translates to:
  /// **'Your body likes this'**
  String get motTitleTrain2;

  /// No description provided for @motTitleTrain3.
  ///
  /// In en, this message translates to:
  /// **'A small start counts'**
  String get motTitleTrain3;

  /// No description provided for @motTitleTrain4.
  ///
  /// In en, this message translates to:
  /// **'Move at your pace'**
  String get motTitleTrain4;

  /// No description provided for @motTitleTrain5.
  ///
  /// In en, this message translates to:
  /// **'Ready when you are'**
  String get motTitleTrain5;

  /// No description provided for @motTitleTrain6.
  ///
  /// In en, this message translates to:
  /// **'One session, one step'**
  String get motTitleTrain6;

  /// No description provided for @motTitleFood1.
  ///
  /// In en, this message translates to:
  /// **'A sip and a bite'**
  String get motTitleFood1;

  /// No description provided for @motTitleFood2.
  ///
  /// In en, this message translates to:
  /// **'Fuel for your day'**
  String get motTitleFood2;

  /// No description provided for @motTitleFood3.
  ///
  /// In en, this message translates to:
  /// **'Kitchen check'**
  String get motTitleFood3;

  /// No description provided for @motTitleFood4.
  ///
  /// In en, this message translates to:
  /// **'Water break'**
  String get motTitleFood4;

  /// No description provided for @motTitleFood5.
  ///
  /// In en, this message translates to:
  /// **'Eat well, feel steady'**
  String get motTitleFood5;

  /// No description provided for @motTitleSleep1.
  ///
  /// In en, this message translates to:
  /// **'Rest is part of it'**
  String get motTitleSleep1;

  /// No description provided for @motTitleSleep2.
  ///
  /// In en, this message translates to:
  /// **'Wind down tonight'**
  String get motTitleSleep2;

  /// No description provided for @motTitleSleep3.
  ///
  /// In en, this message translates to:
  /// **'Easy does it'**
  String get motTitleSleep3;

  /// No description provided for @motTitleSleep4.
  ///
  /// In en, this message translates to:
  /// **'Recovery matters'**
  String get motTitleSleep4;

  /// No description provided for @motTitleSleep5.
  ///
  /// In en, this message translates to:
  /// **'Be kind to yourself'**
  String get motTitleSleep5;

  /// No description provided for @motTitleWins1.
  ///
  /// In en, this message translates to:
  /// **'Small wins add up'**
  String get motTitleWins1;

  /// No description provided for @motTitleWins2.
  ///
  /// In en, this message translates to:
  /// **'Look how far you are'**
  String get motTitleWins2;

  /// No description provided for @motTitleWins3.
  ///
  /// In en, this message translates to:
  /// **'Quiet progress'**
  String get motTitleWins3;

  /// No description provided for @motTitleWins4.
  ///
  /// In en, this message translates to:
  /// **'Notice the good'**
  String get motTitleWins4;

  /// No description provided for @motTitleWins5.
  ///
  /// In en, this message translates to:
  /// **'Keep the thread'**
  String get motTitleWins5;

  /// No description provided for @motTrain1.
  ///
  /// In en, this message translates to:
  /// **'Ten minutes is a real workout. Start there.'**
  String get motTrain1;

  /// No description provided for @motTrain2.
  ///
  /// In en, this message translates to:
  /// **'Strength grows one set at a time.'**
  String get motTrain2;

  /// No description provided for @motTrain3.
  ///
  /// In en, this message translates to:
  /// **'Pick one exercise you enjoy and begin.'**
  String get motTrain3;

  /// No description provided for @motTrain4.
  ///
  /// In en, this message translates to:
  /// **'A short walk still counts as showing up.'**
  String get motTrain4;

  /// No description provided for @motTrain5.
  ///
  /// In en, this message translates to:
  /// **'Warm up first. The rest gets easier.'**
  String get motTrain5;

  /// No description provided for @motTrain6.
  ///
  /// In en, this message translates to:
  /// **'Today’s effort is a gift to next month you.'**
  String get motTrain6;

  /// No description provided for @motTrain7.
  ///
  /// In en, this message translates to:
  /// **'Go light if you need to. Just go.'**
  String get motTrain7;

  /// No description provided for @motTrain8.
  ///
  /// In en, this message translates to:
  /// **'Shoes on is often the hardest step.'**
  String get motTrain8;

  /// No description provided for @motTrain9.
  ///
  /// In en, this message translates to:
  /// **'You do not need perfect. You need started.'**
  String get motTrain9;

  /// No description provided for @motTrain10.
  ///
  /// In en, this message translates to:
  /// **'Try one extra rep with good form, or don’t. Both are fine.'**
  String get motTrain10;

  /// No description provided for @motTrain11.
  ///
  /// In en, this message translates to:
  /// **'Stairs, squats, a stroll. It all moves you forward.'**
  String get motTrain11;

  /// No description provided for @motTrain12.
  ///
  /// In en, this message translates to:
  /// **'Slow reps, steady breath, good work.'**
  String get motTrain12;

  /// No description provided for @motTrain13.
  ///
  /// In en, this message translates to:
  /// **'Your plan is a guide, not a test.'**
  String get motTrain13;

  /// No description provided for @motTrain14.
  ///
  /// In en, this message translates to:
  /// **'A few push-ups between tasks can lift the day.'**
  String get motTrain14;

  /// No description provided for @motTrain15.
  ///
  /// In en, this message translates to:
  /// **'Put on one good song and move until it ends.'**
  String get motTrain15;

  /// No description provided for @motTrain16.
  ///
  /// In en, this message translates to:
  /// **'Good form beats heavy weight every time.'**
  String get motTrain16;

  /// No description provided for @motTrain17.
  ///
  /// In en, this message translates to:
  /// **'Stretch your legs. They carry you everywhere.'**
  String get motTrain17;

  /// No description provided for @motTrain18.
  ///
  /// In en, this message translates to:
  /// **'Invite a friend. Moving together feels lighter.'**
  String get motTrain18;

  /// No description provided for @motTrain19.
  ///
  /// In en, this message translates to:
  /// **'New here or not, every session teaches you something.'**
  String get motTrain19;

  /// No description provided for @motTrain20.
  ///
  /// In en, this message translates to:
  /// **'Stand up, roll your shoulders, take a breath.'**
  String get motTrain20;

  /// No description provided for @motTrain21.
  ///
  /// In en, this message translates to:
  /// **'Small effort, done often, goes a long way.'**
  String get motTrain21;

  /// No description provided for @motTrain22.
  ///
  /// In en, this message translates to:
  /// **'Choose the easy version and finish with a smile.'**
  String get motTrain22;

  /// No description provided for @motTrain23.
  ///
  /// In en, this message translates to:
  /// **'Move today in a way that feels good.'**
  String get motTrain23;

  /// No description provided for @motTrain24.
  ///
  /// In en, this message translates to:
  /// **'Show up gently.'**
  String get motTrain24;

  /// No description provided for @motTrain25.
  ///
  /// In en, this message translates to:
  /// **'One set is enough to begin.'**
  String get motTrain25;

  /// No description provided for @motTrain26.
  ///
  /// In en, this message translates to:
  /// **'Your pace is the right pace.'**
  String get motTrain26;

  /// No description provided for @motTrain27.
  ///
  /// In en, this message translates to:
  /// **'Start small, stay steady.'**
  String get motTrain27;

  /// No description provided for @motTrain28.
  ///
  /// In en, this message translates to:
  /// **'Move a little, feel a little better.'**
  String get motTrain28;

  /// No description provided for @motTrain29.
  ///
  /// In en, this message translates to:
  /// **'Begin with the warm-up.'**
  String get motTrain29;

  /// No description provided for @motTrain30.
  ///
  /// In en, this message translates to:
  /// **'Fresh air and a short walk.'**
  String get motTrain30;

  /// No description provided for @motFood1.
  ///
  /// In en, this message translates to:
  /// **'A glass of water now is an easy win.'**
  String get motFood1;

  /// No description provided for @motFood2.
  ///
  /// In en, this message translates to:
  /// **'Keep a bottle where you can see it.'**
  String get motFood2;

  /// No description provided for @motFood3.
  ///
  /// In en, this message translates to:
  /// **'Add something colourful to your next plate.'**
  String get motFood3;

  /// No description provided for @motFood4.
  ///
  /// In en, this message translates to:
  /// **'Dal, eggs, curd, paneer or beans can help your protein.'**
  String get motFood4;

  /// No description provided for @motFood5.
  ///
  /// In en, this message translates to:
  /// **'Sit down for one meal today and enjoy it.'**
  String get motFood5;

  /// No description provided for @motFood6.
  ///
  /// In en, this message translates to:
  /// **'A handful of nuts or fruit makes a handy snack.'**
  String get motFood6;

  /// No description provided for @motFood7.
  ///
  /// In en, this message translates to:
  /// **'Home food counts. Log it and learn from it.'**
  String get motFood7;

  /// No description provided for @motFood8.
  ///
  /// In en, this message translates to:
  /// **'Logging one meal is a fine place to start.'**
  String get motFood8;

  /// No description provided for @motFood9.
  ///
  /// In en, this message translates to:
  /// **'Eat enough to feel strong for your day.'**
  String get motFood9;

  /// No description provided for @motFood10.
  ///
  /// In en, this message translates to:
  /// **'Seasonal fruit is a sweet, simple choice.'**
  String get motFood10;

  /// No description provided for @motFood11.
  ///
  /// In en, this message translates to:
  /// **'Planning tomorrow’s lunch can make the day calmer.'**
  String get motFood11;

  /// No description provided for @motFood12.
  ///
  /// In en, this message translates to:
  /// **'Chai time? Have some water alongside.'**
  String get motFood12;

  /// No description provided for @motFood13.
  ///
  /// In en, this message translates to:
  /// **'Vegetables first is a small, friendly habit.'**
  String get motFood13;

  /// No description provided for @motFood14.
  ///
  /// In en, this message translates to:
  /// **'Slow down and taste your food today.'**
  String get motFood14;

  /// No description provided for @motFood15.
  ///
  /// In en, this message translates to:
  /// **'Warm day outside? Sip more often.'**
  String get motFood15;

  /// No description provided for @motFood16.
  ///
  /// In en, this message translates to:
  /// **'Food is fuel and joy. Make room for both.'**
  String get motFood16;

  /// No description provided for @motFood17.
  ///
  /// In en, this message translates to:
  /// **'A steady breakfast can steady the morning.'**
  String get motFood17;

  /// No description provided for @motFood18.
  ///
  /// In en, this message translates to:
  /// **'Try one new healthy dish this week.'**
  String get motFood18;

  /// No description provided for @motFood19.
  ///
  /// In en, this message translates to:
  /// **'Drink a glass of water.'**
  String get motFood19;

  /// No description provided for @motFood20.
  ///
  /// In en, this message translates to:
  /// **'Add one more vegetable today.'**
  String get motFood20;

  /// No description provided for @motFood21.
  ///
  /// In en, this message translates to:
  /// **'Fill your bottle now.'**
  String get motFood21;

  /// No description provided for @motFood22.
  ///
  /// In en, this message translates to:
  /// **'Enjoy your next meal slowly.'**
  String get motFood22;

  /// No description provided for @motFood23.
  ///
  /// In en, this message translates to:
  /// **'Fruit makes a friendly snack.'**
  String get motFood23;

  /// No description provided for @motFood24.
  ///
  /// In en, this message translates to:
  /// **'Water first, then carry on.'**
  String get motFood24;

  /// No description provided for @motSleep1.
  ///
  /// In en, this message translates to:
  /// **'Put the phone down a little earlier tonight.'**
  String get motSleep1;

  /// No description provided for @motSleep2.
  ///
  /// In en, this message translates to:
  /// **'A regular bedtime makes mornings kinder.'**
  String get motSleep2;

  /// No description provided for @motSleep3.
  ///
  /// In en, this message translates to:
  /// **'Dim the lights and let the day settle.'**
  String get motSleep3;

  /// No description provided for @motSleep4.
  ///
  /// In en, this message translates to:
  /// **'Three slow breaths. That is a fine reset.'**
  String get motSleep4;

  /// No description provided for @motSleep5.
  ///
  /// In en, this message translates to:
  /// **'Muscles grow stronger while you rest.'**
  String get motSleep5;

  /// No description provided for @motSleep6.
  ///
  /// In en, this message translates to:
  /// **'Sleep is training too. Give it some room.'**
  String get motSleep6;

  /// No description provided for @motSleep7.
  ///
  /// In en, this message translates to:
  /// **'A gentle stretch before bed feels lovely.'**
  String get motSleep7;

  /// No description provided for @motSleep8.
  ///
  /// In en, this message translates to:
  /// **'Note how you slept. Patterns show up over time.'**
  String get motSleep8;

  /// No description provided for @motSleep9.
  ///
  /// In en, this message translates to:
  /// **'Busy week? Protect one quiet half hour.'**
  String get motSleep9;

  /// No description provided for @motSleep10.
  ///
  /// In en, this message translates to:
  /// **'Rest days are how good weeks are built.'**
  String get motSleep10;

  /// No description provided for @motSleep11.
  ///
  /// In en, this message translates to:
  /// **'Read a page instead of one more scroll.'**
  String get motSleep11;

  /// No description provided for @motSleep12.
  ///
  /// In en, this message translates to:
  /// **'A calm evening sets up a good tomorrow.'**
  String get motSleep12;

  /// No description provided for @motSleep13.
  ///
  /// In en, this message translates to:
  /// **'Step outside for a minute of daylight.'**
  String get motSleep13;

  /// No description provided for @motSleep14.
  ///
  /// In en, this message translates to:
  /// **'If you are tired, slower is smart.'**
  String get motSleep14;

  /// No description provided for @motSleep15.
  ///
  /// In en, this message translates to:
  /// **'Tidy tomorrow’s bag now and sleep easier.'**
  String get motSleep15;

  /// No description provided for @motSleep16.
  ///
  /// In en, this message translates to:
  /// **'How are you feeling? Take a second to check.'**
  String get motSleep16;

  /// No description provided for @motSleep17.
  ///
  /// In en, this message translates to:
  /// **'Breathe out, longer than you breathe in.'**
  String get motSleep17;

  /// No description provided for @motSleep18.
  ///
  /// In en, this message translates to:
  /// **'Rest without earning it first.'**
  String get motSleep18;

  /// No description provided for @motSleep19.
  ///
  /// In en, this message translates to:
  /// **'Make tonight a quiet one.'**
  String get motSleep19;

  /// No description provided for @motSleep20.
  ///
  /// In en, this message translates to:
  /// **'Unclench your jaw and relax.'**
  String get motSleep20;

  /// No description provided for @motSleep21.
  ///
  /// In en, this message translates to:
  /// **'Take one slow, deep breath.'**
  String get motSleep21;

  /// No description provided for @motSleep22.
  ///
  /// In en, this message translates to:
  /// **'Stretch gently before bed.'**
  String get motSleep22;

  /// No description provided for @motSleep23.
  ///
  /// In en, this message translates to:
  /// **'Early night? Sounds lovely.'**
  String get motSleep23;

  /// No description provided for @motSleep24.
  ///
  /// In en, this message translates to:
  /// **'You are allowed to slow down.'**
  String get motSleep24;

  /// No description provided for @motWins1.
  ///
  /// In en, this message translates to:
  /// **'Write down one thing that went well today.'**
  String get motWins1;

  /// No description provided for @motWins2.
  ///
  /// In en, this message translates to:
  /// **'Progress hides in ordinary days.'**
  String get motWins2;

  /// No description provided for @motWins3.
  ///
  /// In en, this message translates to:
  /// **'Look back a month. Some things got easier.'**
  String get motWins3;

  /// No description provided for @motWins4.
  ///
  /// In en, this message translates to:
  /// **'Every log helps you see the bigger picture.'**
  String get motWins4;

  /// No description provided for @motWins5.
  ///
  /// In en, this message translates to:
  /// **'You opened the door to this. That matters.'**
  String get motWins5;

  /// No description provided for @motWins6.
  ///
  /// In en, this message translates to:
  /// **'A habit is built from very small repeats.'**
  String get motWins6;

  /// No description provided for @motWins7.
  ///
  /// In en, this message translates to:
  /// **'Check your history. Your effort is all there.'**
  String get motWins7;

  /// No description provided for @motWins8.
  ///
  /// In en, this message translates to:
  /// **'Compare yourself only with you.'**
  String get motWins8;

  /// No description provided for @motWins9.
  ///
  /// In en, this message translates to:
  /// **'Some days are for building, some for keeping.'**
  String get motWins9;

  /// No description provided for @motWins10.
  ///
  /// In en, this message translates to:
  /// **'Celebrate the tiny things. They stack up.'**
  String get motWins10;

  /// No description provided for @motWins11.
  ///
  /// In en, this message translates to:
  /// **'Set one kind goal for this week.'**
  String get motWins11;

  /// No description provided for @motWins12.
  ///
  /// In en, this message translates to:
  /// **'Snap a note of how you feel. Later you will like it.'**
  String get motWins12;

  /// No description provided for @motWins13.
  ///
  /// In en, this message translates to:
  /// **'Consistency can be quiet and still be strong.'**
  String get motWins13;

  /// No description provided for @motWins14.
  ///
  /// In en, this message translates to:
  /// **'What felt good last time? Do a bit of that.'**
  String get motWins14;

  /// No description provided for @motWins15.
  ///
  /// In en, this message translates to:
  /// **'A fresh week or a fresh hour, both work.'**
  String get motWins15;

  /// No description provided for @motWins16.
  ///
  /// In en, this message translates to:
  /// **'Healthy living is a long, friendly road.'**
  String get motWins16;

  /// No description provided for @motWins17.
  ///
  /// In en, this message translates to:
  /// **'Little by little adds up.'**
  String get motWins17;

  /// No description provided for @motWins18.
  ///
  /// In en, this message translates to:
  /// **'Thank your body for today.'**
  String get motWins18;

  /// No description provided for @motWins19.
  ///
  /// In en, this message translates to:
  /// **'Today is a good day to begin.'**
  String get motWins19;

  /// No description provided for @motWins20.
  ///
  /// In en, this message translates to:
  /// **'Keep going, gently.'**
  String get motWins20;

  /// No description provided for @motWins21.
  ///
  /// In en, this message translates to:
  /// **'One good choice is enough.'**
  String get motWins21;

  /// No description provided for @motWins22.
  ///
  /// In en, this message translates to:
  /// **'Notice one thing you did well.'**
  String get motWins22;

  /// No description provided for @motWins23.
  ///
  /// In en, this message translates to:
  /// **'Your effort counts here.'**
  String get motWins23;

  /// No description provided for @motWins24.
  ///
  /// In en, this message translates to:
  /// **'Be proud of small steps.'**
  String get motWins24;

  /// No description provided for @motHeadStreak.
  ///
  /// In en, this message translates to:
  /// **'Your streak is alive'**
  String get motHeadStreak;

  /// No description provided for @motStreak1.
  ///
  /// In en, this message translates to:
  /// **'{a} days in a row of showing up. One session adds another.'**
  String motStreak1(String a);

  /// No description provided for @motStreak2.
  ///
  /// In en, this message translates to:
  /// **'You are on a {a} day streak. A short one still counts.'**
  String motStreak2(String a);

  /// No description provided for @motStreak3.
  ///
  /// In en, this message translates to:
  /// **'{a} day streak so far. Keep it rolling, at your pace.'**
  String motStreak3(String a);

  /// No description provided for @motHeadOneLeft.
  ///
  /// In en, this message translates to:
  /// **'One to go this week'**
  String get motHeadOneLeft;

  /// No description provided for @motOneLeft1.
  ///
  /// In en, this message translates to:
  /// **'One more workout reaches this week’s goal.'**
  String get motOneLeft1;

  /// No description provided for @motOneLeft2.
  ///
  /// In en, this message translates to:
  /// **'Your weekly goal is one session away. Nice.'**
  String get motOneLeft2;

  /// No description provided for @motOneLeft3.
  ///
  /// In en, this message translates to:
  /// **'Just one left this week. A short session does it.'**
  String get motOneLeft3;

  /// No description provided for @motHeadMedal.
  ///
  /// In en, this message translates to:
  /// **'A medal is close'**
  String get motHeadMedal;

  /// No description provided for @motMedal1.
  ///
  /// In en, this message translates to:
  /// **'You are close to the {a} medal.'**
  String motMedal1(String a);

  /// No description provided for @motMedal2.
  ///
  /// In en, this message translates to:
  /// **'The {a} medal is within reach.'**
  String motMedal2(String a);

  /// No description provided for @motMedal3.
  ///
  /// In en, this message translates to:
  /// **'Not far now from {a}. Lovely work getting here.'**
  String motMedal3(String a);

  /// No description provided for @motHeadRecord.
  ///
  /// In en, this message translates to:
  /// **'New best this week'**
  String get motHeadRecord;

  /// No description provided for @motRecord1.
  ///
  /// In en, this message translates to:
  /// **'You set a new best on {a}. That was you.'**
  String motRecord1(String a);

  /// No description provided for @motRecord2.
  ///
  /// In en, this message translates to:
  /// **'{a}: a personal best lately. Enjoy that.'**
  String motRecord2(String a);

  /// No description provided for @motRecord3.
  ///
  /// In en, this message translates to:
  /// **'Your work on {a} paid off with a new best.'**
  String motRecord3(String a);

  /// No description provided for @motHeadRun.
  ///
  /// In en, this message translates to:
  /// **'Your longest yet'**
  String get motHeadRun;

  /// No description provided for @motRun1.
  ///
  /// In en, this message translates to:
  /// **'{a} is your longest run so far. Well done.'**
  String motRun1(String a);

  /// No description provided for @motRun2.
  ///
  /// In en, this message translates to:
  /// **'You reached {a} on a recent run. Easy days build the next one.'**
  String motRun2(String a);

  /// No description provided for @motHeadFoodWeek.
  ///
  /// In en, this message translates to:
  /// **'A full week logged'**
  String get motHeadFoodWeek;

  /// No description provided for @motFoodWeek1.
  ///
  /// In en, this message translates to:
  /// **'You logged food a whole week running. That is care.'**
  String get motFoodWeek1;

  /// No description provided for @motFoodWeek2.
  ///
  /// In en, this message translates to:
  /// **'Seven days of food notes. Now you can spot patterns.'**
  String get motFoodWeek2;

  /// No description provided for @motHeadLastWeek.
  ///
  /// In en, this message translates to:
  /// **'Last week was real'**
  String get motHeadLastWeek;

  /// No description provided for @motLastWeek1.
  ///
  /// In en, this message translates to:
  /// **'You trained {a} times last week. Build from there.'**
  String motLastWeek1(String a);

  /// No description provided for @motLastWeek2.
  ///
  /// In en, this message translates to:
  /// **'{a} workouts last week. That effort is yours.'**
  String motLastWeek2(String a);

  /// No description provided for @motHeadBack.
  ///
  /// In en, this message translates to:
  /// **'Good to see you'**
  String get motHeadBack;

  /// No description provided for @motBack1.
  ///
  /// In en, this message translates to:
  /// **'Welcome back whenever you like. Start light today.'**
  String get motBack1;

  /// No description provided for @motBack2.
  ///
  /// In en, this message translates to:
  /// **'A break is normal. One easy session is a fine restart.'**
  String get motBack2;

  /// No description provided for @motBack3.
  ///
  /// In en, this message translates to:
  /// **'No catching up needed. Just begin where you are.'**
  String get motBack3;

  /// No description provided for @motBack4.
  ///
  /// In en, this message translates to:
  /// **'Your history is safe here. Ease in with something short.'**
  String get motBack4;

  /// No description provided for @motBack5.
  ///
  /// In en, this message translates to:
  /// **'Fresh start, any day. A walk is a lovely first step.'**
  String get motBack5;

  /// No description provided for @motHeadRestDay.
  ///
  /// In en, this message translates to:
  /// **'Rest day, well planned'**
  String get motHeadRestDay;

  /// No description provided for @motRestDay1.
  ///
  /// In en, this message translates to:
  /// **'Today is for recovery. Enjoy it fully.'**
  String get motRestDay1;

  /// No description provided for @motRestDay2.
  ///
  /// In en, this message translates to:
  /// **'Resting on purpose is good training sense.'**
  String get motRestDay2;

  /// No description provided for @motRestDay3.
  ///
  /// In en, this message translates to:
  /// **'Feet up is part of the plan today.'**
  String get motRestDay3;

  /// No description provided for @motRestDay4.
  ///
  /// In en, this message translates to:
  /// **'A planned rest helps you come back fresh.'**
  String get motRestDay4;

  /// No description provided for @motRestDay5.
  ///
  /// In en, this message translates to:
  /// **'Nice work making room to recover.'**
  String get motRestDay5;

  /// No description provided for @motHeadShortSleep.
  ///
  /// In en, this message translates to:
  /// **'Go gently today'**
  String get motHeadShortSleep;

  /// No description provided for @motShortSleep1.
  ///
  /// In en, this message translates to:
  /// **'Short night? An easy day still counts.'**
  String get motShortSleep1;

  /// No description provided for @motShortSleep2.
  ///
  /// In en, this message translates to:
  /// **'You slept a little less. Be soft with yourself.'**
  String get motShortSleep2;

  /// No description provided for @motShortSleep3.
  ///
  /// In en, this message translates to:
  /// **'Tired is okay. Water, light movement, early bed.'**
  String get motShortSleep3;

  /// No description provided for @motShortSleep4.
  ///
  /// In en, this message translates to:
  /// **'Keep it gentle today and rest when you can.'**
  String get motShortSleep4;

  /// No description provided for @motHeadDidToday.
  ///
  /// In en, this message translates to:
  /// **'Lovely work today'**
  String get motHeadDidToday;

  /// No description provided for @motDidToday1.
  ///
  /// In en, this message translates to:
  /// **'You showed up today. Let that feel good.'**
  String get motDidToday1;

  /// No description provided for @motDidToday2.
  ///
  /// In en, this message translates to:
  /// **'Workout done. Now water, food and rest.'**
  String get motDidToday2;

  /// No description provided for @motDidToday3.
  ///
  /// In en, this message translates to:
  /// **'That session is in the book. Nicely done.'**
  String get motDidToday3;

  /// No description provided for @motDidToday4.
  ///
  /// In en, this message translates to:
  /// **'You did your part today. Enjoy your evening.'**
  String get motDidToday4;

  /// No description provided for @motHeadFarewell.
  ///
  /// In en, this message translates to:
  /// **'We are here when you are'**
  String get motHeadFarewell;

  /// No description provided for @motFarewell1.
  ///
  /// In en, this message translates to:
  /// **'No rush. Your log is ready whenever you want it.'**
  String get motFarewell1;

  /// No description provided for @motFarewell2.
  ///
  /// In en, this message translates to:
  /// **'Take the time you need. See you when it suits you.'**
  String get motFarewell2;

  /// No description provided for @motFarewell3.
  ///
  /// In en, this message translates to:
  /// **'We will be quiet now. Come back any time.'**
  String get motFarewell3;

  /// No description provided for @motSetting.
  ///
  /// In en, this message translates to:
  /// **'Motivation'**
  String get motSetting;

  /// No description provided for @motSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Short, kind nudges at the pace you choose.'**
  String get motSettingHint;

  /// No description provided for @motOn.
  ///
  /// In en, this message translates to:
  /// **'Send nudges'**
  String get motOn;

  /// No description provided for @motOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get motOff;

  /// No description provided for @motHowOften.
  ///
  /// In en, this message translates to:
  /// **'How often'**
  String get motHowOften;

  /// No description provided for @motDaily.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get motDaily;

  /// No description provided for @motTwo.
  ///
  /// In en, this message translates to:
  /// **'Every 2 days'**
  String get motTwo;

  /// No description provided for @motTwice.
  ///
  /// In en, this message translates to:
  /// **'Twice a week'**
  String get motTwice;

  /// No description provided for @motWeekly.
  ///
  /// In en, this message translates to:
  /// **'Once a week'**
  String get motWeekly;

  /// No description provided for @motTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get motTime;

  /// No description provided for @motTimeAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get motTimeAuto;

  /// No description provided for @motTimeHint.
  ///
  /// In en, this message translates to:
  /// **'Between 8:00 and 21:00. Quiet at night, always.'**
  String get motTimeHint;

  /// No description provided for @motTopics.
  ///
  /// In en, this message translates to:
  /// **'Topics'**
  String get motTopics;

  /// No description provided for @motTopicTrain.
  ///
  /// In en, this message translates to:
  /// **'Training'**
  String get motTopicTrain;

  /// No description provided for @motTopicFood.
  ///
  /// In en, this message translates to:
  /// **'Food and water'**
  String get motTopicFood;

  /// No description provided for @motTopicSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep and recovery'**
  String get motTopicSleep;

  /// No description provided for @motTopicWins.
  ///
  /// In en, this message translates to:
  /// **'Small wins'**
  String get motTopicWins;

  /// No description provided for @motDayLine.
  ///
  /// In en, this message translates to:
  /// **'Line of the day'**
  String get motDayLine;

  /// No description provided for @motDayLineHint.
  ///
  /// In en, this message translates to:
  /// **'One quiet line under the date on Home.'**
  String get motDayLineHint;

  /// No description provided for @motNextToday.
  ///
  /// In en, this message translates to:
  /// **'Next: today {time}'**
  String motNextToday(String time);

  /// No description provided for @motNextTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Next: tomorrow {time}'**
  String motNextTomorrow(String time);

  /// No description provided for @motNextOn.
  ///
  /// In en, this message translates to:
  /// **'Next: {day} {time}'**
  String motNextOn(String day, String time);

  /// No description provided for @motNextNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned in the next two weeks.'**
  String get motNextNone;

  /// No description provided for @motShowNow.
  ///
  /// In en, this message translates to:
  /// **'Show me one now'**
  String get motShowNow;

  /// No description provided for @motShown.
  ///
  /// In en, this message translates to:
  /// **'Sent. Check your notifications.'**
  String get motShown;

  /// No description provided for @motBlocked.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off for StrideLift. Turn them on in your phone settings.'**
  String get motBlocked;

  /// No description provided for @motBlockedShort.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get motBlockedShort;

  /// No description provided for @motAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Want a nudge now and then?'**
  String get motAskTitle;

  /// No description provided for @a11yPrevExercise.
  ///
  /// In en, this message translates to:
  /// **'Previous exercise'**
  String get a11yPrevExercise;

  /// No description provided for @a11yNextExercise.
  ///
  /// In en, this message translates to:
  /// **'Next exercise'**
  String get a11yNextExercise;

  /// No description provided for @a11yHowTo.
  ///
  /// In en, this message translates to:
  /// **'How to do {name}'**
  String a11yHowTo(String name);

  /// No description provided for @a11ySet.
  ///
  /// In en, this message translates to:
  /// **'Set {n}'**
  String a11ySet(int n);

  /// No description provided for @a11yClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get a11yClearSearch;

  /// No description provided for @a11yResetPicks.
  ///
  /// In en, this message translates to:
  /// **'Undo my changes'**
  String get a11yResetPicks;

  /// No description provided for @a11yNewExercise.
  ///
  /// In en, this message translates to:
  /// **'Make your own exercise'**
  String get a11yNewExercise;

  /// No description provided for @pickPush.
  ///
  /// In en, this message translates to:
  /// **'Chest and arms (push)'**
  String get pickPush;

  /// No description provided for @pickPull.
  ///
  /// In en, this message translates to:
  /// **'Back and arms (pull)'**
  String get pickPull;

  /// No description provided for @widgetsPicture.
  ///
  /// In en, this message translates to:
  /// **'A picture of the widgets. Add them from your phone\'s home screen.'**
  String get widgetsPicture;

  /// No description provided for @ideasLater.
  ///
  /// In en, this message translates to:
  /// **'Train for a few weeks and ideas show up here.'**
  String get ideasLater;

  /// No description provided for @strengthBest.
  ///
  /// In en, this message translates to:
  /// **'Best in 90 days: {weight}, {value}× your bodyweight'**
  String strengthBest(String weight, String value);

  /// No description provided for @weekLastDays.
  ///
  /// In en, this message translates to:
  /// **'Last {days} days'**
  String weekLastDays(Object days);

  /// No description provided for @expertsTitle.
  ///
  /// In en, this message translates to:
  /// **'For experts'**
  String get expertsTitle;

  /// No description provided for @startGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'What would you like most?'**
  String get startGoalTitle;

  /// No description provided for @startGoalWhy.
  ///
  /// In en, this message translates to:
  /// **'We use this to suggest where to begin. You can still do everything else.'**
  String get startGoalWhy;

  /// No description provided for @startLose.
  ///
  /// In en, this message translates to:
  /// **'Lose fat'**
  String get startLose;

  /// No description provided for @startStrong.
  ///
  /// In en, this message translates to:
  /// **'Get stronger'**
  String get startStrong;

  /// No description provided for @startRun.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get startRun;

  /// No description provided for @startHealthy.
  ///
  /// In en, this message translates to:
  /// **'Stay healthy'**
  String get startHealthy;

  /// No description provided for @startTrack.
  ///
  /// In en, this message translates to:
  /// **'Just track'**
  String get startTrack;

  /// No description provided for @startSexNo.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to say'**
  String get startSexNo;

  /// No description provided for @startAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get startAdd;

  /// No description provided for @startNext.
  ///
  /// In en, this message translates to:
  /// **'Where to begin'**
  String get startNext;

  /// No description provided for @startPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'My plan'**
  String get startPlanTitle;

  /// No description provided for @startPlanHint.
  ///
  /// In en, this message translates to:
  /// **'Food and calories for your goal'**
  String get startPlanHint;

  /// No description provided for @startRunTitle.
  ///
  /// In en, this message translates to:
  /// **'Go for a run or walk'**
  String get startRunTitle;

  /// No description provided for @startRunHint.
  ///
  /// In en, this message translates to:
  /// **'Track it with GPS'**
  String get startRunHint;

  /// No description provided for @startReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready-made plan'**
  String get startReadyTitle;

  /// No description provided for @startReadyHint.
  ///
  /// In en, this message translates to:
  /// **'Pick a week that is already made'**
  String get startReadyHint;

  /// No description provided for @weekOpen.
  ///
  /// In en, this message translates to:
  /// **'Set up your week'**
  String get weekOpen;

  /// No description provided for @weekNotSet.
  ///
  /// In en, this message translates to:
  /// **'Nothing set yet'**
  String get weekNotSet;

  /// No description provided for @weekUseNewTitle.
  ///
  /// In en, this message translates to:
  /// **'Use the new plan for your week?'**
  String get weekUseNewTitle;

  /// No description provided for @weekUseNewBody.
  ///
  /// In en, this message translates to:
  /// **'Your week will follow the new plan and the old one is switched off. Days you changed by hand from today on are cleared.'**
  String get weekUseNewBody;

  /// No description provided for @weekUseNew.
  ///
  /// In en, this message translates to:
  /// **'Use it'**
  String get weekUseNew;

  /// No description provided for @weekKeepOld.
  ///
  /// In en, this message translates to:
  /// **'Keep mine'**
  String get weekKeepOld;

  /// No description provided for @weekMuscles.
  ///
  /// In en, this message translates to:
  /// **'Muscles or a sport'**
  String get weekMuscles;

  /// No description provided for @weekStartFrom.
  ///
  /// In en, this message translates to:
  /// **'Start from a ready week'**
  String get weekStartFrom;

  /// No description provided for @motAskBody.
  ///
  /// In en, this message translates to:
  /// **'One short, kind message. Never at night.'**
  String get motAskBody;

  /// No description provided for @motAskNo.
  ///
  /// In en, this message translates to:
  /// **'No thanks'**
  String get motAskNo;

  /// No description provided for @motChannel.
  ///
  /// In en, this message translates to:
  /// **'Motivation'**
  String get motChannel;

  /// No description provided for @motChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'Kind nudges at the pace you chose.'**
  String get motChannelWhy;

  /// No description provided for @nextDeload.
  ///
  /// In en, this message translates to:
  /// **'lighter: {n} workouts in a row without every rep'**
  String nextDeload(int n);

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTitle;

  /// No description provided for @historyWorkouts.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 WORKOUT} other{{n} WORKOUTS}}'**
  String historyWorkouts(int n);

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No workouts this month'**
  String get historyEmpty;

  /// No description provided for @historyEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Swipe sideways or use the arrows to see other months.'**
  String get historyEmptyHint;

  /// No description provided for @historyMore.
  ///
  /// In en, this message translates to:
  /// **'+{n} more'**
  String historyMore(int n);

  /// No description provided for @stopwatch.
  ///
  /// In en, this message translates to:
  /// **'Stopwatch'**
  String get stopwatch;

  /// No description provided for @proteinSource.
  ///
  /// In en, this message translates to:
  /// **'Protein source'**
  String get proteinSource;

  /// No description provided for @proteinMixedShort.
  ///
  /// In en, this message translates to:
  /// **'Mixed'**
  String get proteinMixedShort;

  /// No description provided for @kcalActive.
  ///
  /// In en, this message translates to:
  /// **'active'**
  String get kcalActive;

  /// No description provided for @kcalEstimated.
  ///
  /// In en, this message translates to:
  /// **'estimated'**
  String get kcalEstimated;

  /// No description provided for @kcalYours.
  ///
  /// In en, this message translates to:
  /// **'your value'**
  String get kcalYours;

  /// No description provided for @kcalTotalRest.
  ///
  /// In en, this message translates to:
  /// **'{value} in total, counting what you burn at rest'**
  String kcalTotalRest(String value);

  /// No description provided for @inclineLabel.
  ///
  /// In en, this message translates to:
  /// **'Incline'**
  String get inclineLabel;

  /// No description provided for @kcalUseOwn.
  ///
  /// In en, this message translates to:
  /// **'Use my value'**
  String get kcalUseOwn;

  /// No description provided for @kcalBackToEstimate.
  ///
  /// In en, this message translates to:
  /// **'Back to the estimate'**
  String get kcalBackToEstimate;

  /// No description provided for @kcalNeedsData.
  ///
  /// In en, this message translates to:
  /// **'Add distance and time to estimate the calories'**
  String get kcalNeedsData;

  /// No description provided for @kcalHowEstimated.
  ///
  /// In en, this message translates to:
  /// **'Estimated from distance, time, incline and your weight (ACSM formula).'**
  String get kcalHowEstimated;

  /// No description provided for @kcalOwnTitle.
  ///
  /// In en, this message translates to:
  /// **'Active calories'**
  String get kcalOwnTitle;

  /// No description provided for @planMine.
  ///
  /// In en, this message translates to:
  /// **'My plan'**
  String get planMine;

  /// No description provided for @planNew.
  ///
  /// In en, this message translates to:
  /// **'New plan'**
  String get planNew;

  /// No description provided for @planSaveWeek.
  ///
  /// In en, this message translates to:
  /// **'Save this week'**
  String get planSaveWeek;

  /// No description provided for @planSaveWeekHint.
  ///
  /// In en, this message translates to:
  /// **'Keep the current week as a plan you can come back to'**
  String get planSaveWeekHint;

  /// No description provided for @planEmptyWeek.
  ///
  /// In en, this message translates to:
  /// **'Start an empty week'**
  String get planEmptyWeek;

  /// No description provided for @planEmptyWeekHint.
  ///
  /// In en, this message translates to:
  /// **'Your current week stays saved as a plan'**
  String get planEmptyWeekHint;

  /// No description provided for @planName.
  ///
  /// In en, this message translates to:
  /// **'Plan name'**
  String get planName;

  /// No description provided for @planRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get planRename;

  /// No description provided for @planDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete plan'**
  String get planDelete;

  /// No description provided for @plansHint.
  ///
  /// In en, this message translates to:
  /// **'Changes to the week are saved in the selected plan'**
  String get plansHint;

  /// No description provided for @progression.
  ///
  /// In en, this message translates to:
  /// **'Progression'**
  String get progression;

  /// No description provided for @progManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get progManual;

  /// No description provided for @progManualHint.
  ///
  /// In en, this message translates to:
  /// **'No suggestions: you choose every weight.'**
  String get progManualHint;

  /// No description provided for @progLinear.
  ///
  /// In en, this message translates to:
  /// **'Add weight step by step'**
  String get progLinear;

  /// No description provided for @progLinearHint.
  ///
  /// In en, this message translates to:
  /// **'Hit every rep and the weight goes up. Also called linear.'**
  String get progLinearHint;

  /// No description provided for @progDouble.
  ///
  /// In en, this message translates to:
  /// **'Double progression'**
  String get progDouble;

  /// No description provided for @progDoubleHint.
  ///
  /// In en, this message translates to:
  /// **'More reps up to the top of the range, then more weight.'**
  String get progDoubleHint;

  /// No description provided for @progVolume.
  ///
  /// In en, this message translates to:
  /// **'Reps, sets and weight'**
  String get progVolume;

  /// No description provided for @progVolumeHint.
  ///
  /// In en, this message translates to:
  /// **'Reps to the top, then one more set, then more weight.'**
  String get progVolumeHint;

  /// No description provided for @progAmrap.
  ///
  /// In en, this message translates to:
  /// **'Last set all-out'**
  String get progAmrap;

  /// No description provided for @progAmrapHint.
  ///
  /// In en, this message translates to:
  /// **'Last set: as many reps as you can. Double the target and it jumps twice.'**
  String get progAmrapHint;

  /// No description provided for @progStep.
  ///
  /// In en, this message translates to:
  /// **'Weight jump'**
  String get progStep;

  /// No description provided for @progRange.
  ///
  /// In en, this message translates to:
  /// **'Rep range'**
  String get progRange;

  /// No description provided for @progSets.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get progSets;

  /// No description provided for @progDeload.
  ///
  /// In en, this message translates to:
  /// **'Lighter after'**
  String get progDeload;

  /// No description provided for @progFails.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 miss} other{{n} misses}}'**
  String progFails(int n);

  /// No description provided for @progDeloadPct.
  ///
  /// In en, this message translates to:
  /// **'Lighten by'**
  String get progDeloadPct;

  /// No description provided for @progApply.
  ///
  /// In en, this message translates to:
  /// **'Fill in the next workout'**
  String get progApply;

  /// No description provided for @progApplyHint.
  ///
  /// In en, this message translates to:
  /// **'Off, it only shows as a suggestion.'**
  String get progApplyHint;

  /// No description provided for @nextMoreReps.
  ///
  /// In en, this message translates to:
  /// **'same weight, one more rep'**
  String get nextMoreReps;

  /// No description provided for @nextAddSet.
  ///
  /// In en, this message translates to:
  /// **'one more set'**
  String get nextAddSet;

  /// No description provided for @nextAmrap.
  ///
  /// In en, this message translates to:
  /// **'last set: as many as you can'**
  String get nextAmrap;

  /// No description provided for @leftAfterKcal.
  ///
  /// In en, this message translates to:
  /// **'You\'ll have {kcal} left'**
  String leftAfterKcal(String kcal);

  /// No description provided for @leftAfterBoth.
  ///
  /// In en, this message translates to:
  /// **'You\'ll have {kcal} and {grams} g protein left'**
  String leftAfterBoth(String kcal, String grams);

  /// No description provided for @leftAfterOver.
  ///
  /// In en, this message translates to:
  /// **'{kcal} over your goal'**
  String leftAfterOver(String kcal);

  /// No description provided for @perDayUnit.
  ///
  /// In en, this message translates to:
  /// **'{unit} a day'**
  String perDayUnit(String unit);

  /// No description provided for @byZone.
  ///
  /// In en, this message translates to:
  /// **'By area'**
  String get byZone;

  /// No description provided for @importAlreadyHave.
  ///
  /// In en, this message translates to:
  /// **'You already have these routines. You can add them again as a copy.'**
  String get importAlreadyHave;

  /// No description provided for @importAsCopy.
  ///
  /// In en, this message translates to:
  /// **'Add as a copy'**
  String get importAsCopy;

  /// No description provided for @routineExerciseNote.
  ///
  /// In en, this message translates to:
  /// **'Routine note'**
  String get routineExerciseNote;

  /// No description provided for @importRoutineNotes.
  ///
  /// In en, this message translates to:
  /// **'Add missing routine notes'**
  String get importRoutineNotes;

  /// No description provided for @routineNotesAdded.
  ///
  /// In en, this message translates to:
  /// **'Routine notes added'**
  String get routineNotesAdded;

  /// No description provided for @importOwned.
  ///
  /// In en, this message translates to:
  /// **'Already yours'**
  String get importOwned;

  /// No description provided for @setDuplicated.
  ///
  /// In en, this message translates to:
  /// **'Set duplicated'**
  String get setDuplicated;

  /// No description provided for @setTypeCluster.
  ///
  /// In en, this message translates to:
  /// **'Cluster'**
  String get setTypeCluster;

  /// No description provided for @setTypeClusterInfo.
  ///
  /// In en, this message translates to:
  /// **'One set split into small blocks with 15–30 seconds between them. Log the total reps.'**
  String get setTypeClusterInfo;

  /// No description provided for @timesBodyweight.
  ///
  /// In en, this message translates to:
  /// **'{value}× your bodyweight'**
  String timesBodyweight(String value);

  /// No description provided for @archiveRoutine.
  ///
  /// In en, this message translates to:
  /// **'Archive routine'**
  String get archiveRoutine;

  /// No description provided for @routineArchived.
  ///
  /// In en, this message translates to:
  /// **'Routine archived'**
  String get routineArchived;

  /// No description provided for @archivedRoutines.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get archivedRoutines;

  /// No description provided for @autoBackup.
  ///
  /// In en, this message translates to:
  /// **'Copies in your own folder'**
  String get autoBackup;

  /// No description provided for @autoBackupHint.
  ///
  /// In en, this message translates to:
  /// **'Saves a ZIP with all your data to a folder you choose. Point Nextcloud, Syncthing or any sync app at that folder to keep a copy off your phone.'**
  String get autoBackupHint;

  /// No description provided for @autoBackupFolder.
  ///
  /// In en, this message translates to:
  /// **'Choose folder'**
  String get autoBackupFolder;

  /// No description provided for @autoBackupNoFolder.
  ///
  /// In en, this message translates to:
  /// **'No folder yet'**
  String get autoBackupNoFolder;

  /// No description provided for @autoBackupOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get autoBackupOff;

  /// No description provided for @autoBackupWorkout.
  ///
  /// In en, this message translates to:
  /// **'After each workout'**
  String get autoBackupWorkout;

  /// No description provided for @autoBackupDaily.
  ///
  /// In en, this message translates to:
  /// **'Once a day'**
  String get autoBackupDaily;

  /// No description provided for @autoBackupWeekly.
  ///
  /// In en, this message translates to:
  /// **'Once a week'**
  String get autoBackupWeekly;

  /// No description provided for @autoBackupOnLeave.
  ///
  /// In en, this message translates to:
  /// **'When you leave the app'**
  String get autoBackupOnLeave;

  /// No description provided for @autoBackupKeep.
  ///
  /// In en, this message translates to:
  /// **'Copies to keep'**
  String get autoBackupKeep;

  /// No description provided for @autoBackupNow.
  ///
  /// In en, this message translates to:
  /// **'Back up now'**
  String get autoBackupNow;

  /// No description provided for @autoBackupLast.
  ///
  /// In en, this message translates to:
  /// **'Last backup {when}'**
  String autoBackupLast(String when);

  /// No description provided for @autoBackupNever.
  ///
  /// In en, this message translates to:
  /// **'No backup yet'**
  String get autoBackupNever;

  /// No description provided for @autoBackupLost.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the last backup. Choose the folder again.'**
  String get autoBackupLost;

  /// No description provided for @bkTitle.
  ///
  /// In en, this message translates to:
  /// **'Backups'**
  String get bkTitle;

  /// No description provided for @bkHint.
  ///
  /// In en, this message translates to:
  /// **'The app keeps copies of your data by itself. There is nothing you need to do.'**
  String get bkHint;

  /// No description provided for @bkWherePath.
  ///
  /// In en, this message translates to:
  /// **'In Documents, folder StrideLift. The files stay even if you remove the app.'**
  String get bkWherePath;

  /// No description provided for @bkInFolder.
  ///
  /// In en, this message translates to:
  /// **'Your own folder {name} already has the newest copy, so it is not saved twice.'**
  String bkInFolder(String name);

  /// No description provided for @bkLast.
  ///
  /// In en, this message translates to:
  /// **'Last backup {when}'**
  String bkLast(String when);

  /// No description provided for @bkNever.
  ///
  /// In en, this message translates to:
  /// **'No backup yet. The first one is made when you leave the app.'**
  String get bkNever;

  /// No description provided for @bkNothing.
  ///
  /// In en, this message translates to:
  /// **'No backup yet. The first one is made after you log something.'**
  String get bkNothing;

  /// No description provided for @bkOff.
  ///
  /// In en, this message translates to:
  /// **'Backups are off. Your data is only inside the app.'**
  String get bkOff;

  /// No description provided for @bkNow.
  ///
  /// In en, this message translates to:
  /// **'Back up now'**
  String get bkNow;

  /// No description provided for @bkSaved.
  ///
  /// In en, this message translates to:
  /// **'Backup saved'**
  String get bkSaved;

  /// No description provided for @bkFailedNow.
  ///
  /// In en, this message translates to:
  /// **'The backup did not work. Check that your phone has free space, then try again.'**
  String get bkFailedNow;

  /// No description provided for @bkBring.
  ///
  /// In en, this message translates to:
  /// **'Bring data back'**
  String get bkBring;

  /// No description provided for @bkBringHint.
  ///
  /// In en, this message translates to:
  /// **'Choose one of your copies'**
  String get bkBringHint;

  /// No description provided for @bkShare.
  ///
  /// In en, this message translates to:
  /// **'Share a copy'**
  String get bkShare;

  /// No description provided for @bkShareHint.
  ///
  /// In en, this message translates to:
  /// **'One file with everything, photos too'**
  String get bkShareHint;

  /// No description provided for @bkAuto.
  ///
  /// In en, this message translates to:
  /// **'Keep backups'**
  String get bkAuto;

  /// No description provided for @bkAutoHint.
  ///
  /// In en, this message translates to:
  /// **'Once a day and after each workout'**
  String get bkAutoHint;

  /// No description provided for @bkPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos too'**
  String get bkPhotos;

  /// No description provided for @bkPhotosHint.
  ///
  /// In en, this message translates to:
  /// **'If you have many, once a week in their own file'**
  String get bkPhotosHint;

  /// No description provided for @bkPhotosLeft.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 large photo or video did not fit. Share a copy has it.} other{{n} large photos or videos did not fit. Share a copy has them.}}'**
  String bkPhotosLeft(int n);

  /// No description provided for @bkAndroid.
  ///
  /// In en, this message translates to:
  /// **'Android can keep a copy in your Google account too, locked with your screen lock. It does this if backup is on in your phone\'s settings.'**
  String get bkAndroid;

  /// No description provided for @bkStale.
  ///
  /// In en, this message translates to:
  /// **'Your data has changed since your last good backup on {when}. Tap Back up now.'**
  String bkStale(String when);

  /// No description provided for @bkStaleNever.
  ///
  /// In en, this message translates to:
  /// **'Your data is not backed up yet. Tap Back up now.'**
  String get bkStaleNever;

  /// No description provided for @bkStaleHome.
  ///
  /// In en, this message translates to:
  /// **'Your last good backup is from {when}'**
  String bkStaleHome(String when);

  /// No description provided for @bkStaleHomeNever.
  ///
  /// In en, this message translates to:
  /// **'Your data is not backed up yet'**
  String get bkStaleHomeNever;

  /// No description provided for @bkAskHome.
  ///
  /// In en, this message translates to:
  /// **'Keep a copy of your data on this phone, even if you remove the app?'**
  String get bkAskHome;

  /// No description provided for @bkNeedsOk.
  ///
  /// In en, this message translates to:
  /// **'Allow saving files'**
  String get bkNeedsOk;

  /// No description provided for @bkNeedsOkHint.
  ///
  /// In en, this message translates to:
  /// **'Android asks once. Without it, no copy can stay on this phone.'**
  String get bkNeedsOkHint;

  /// No description provided for @bkDenied.
  ///
  /// In en, this message translates to:
  /// **'Not allowed yet'**
  String get bkDenied;

  /// No description provided for @bkDeniedHint.
  ///
  /// In en, this message translates to:
  /// **'You can allow Storage for StrideLift in your phone\'s settings.'**
  String get bkDeniedHint;

  /// No description provided for @bkChoose.
  ///
  /// In en, this message translates to:
  /// **'Which copy?'**
  String get bkChoose;

  /// No description provided for @bkChooseHint.
  ///
  /// In en, this message translates to:
  /// **'Newest first. Nothing changes until you say yes.'**
  String get bkChooseHint;

  /// No description provided for @bkWithPhotos.
  ///
  /// In en, this message translates to:
  /// **'With photos'**
  String get bkWithPhotos;

  /// No description provided for @bkKept.
  ///
  /// In en, this message translates to:
  /// **'Kept inside the app'**
  String get bkKept;

  /// No description provided for @bkOther.
  ///
  /// In en, this message translates to:
  /// **'Choose another file'**
  String get bkOther;

  /// No description provided for @bkOtherHint.
  ///
  /// In en, this message translates to:
  /// **'Opens the files on your phone'**
  String get bkOtherHint;

  /// No description provided for @bkConfirm.
  ///
  /// In en, this message translates to:
  /// **'Bring this back?'**
  String get bkConfirm;

  /// No description provided for @bkFrom.
  ///
  /// In en, this message translates to:
  /// **'From {when}: {what}.'**
  String bkFrom(String when, String what);

  /// No description provided for @bkWhat.
  ///
  /// In en, this message translates to:
  /// **'This copy has {what}.'**
  String bkWhat(String what);

  /// No description provided for @bkReplaces.
  ///
  /// In en, this message translates to:
  /// **'It replaces what is in the app now. A copy of that is saved first.'**
  String get bkReplaces;

  /// No description provided for @bkNewerApp.
  ///
  /// In en, this message translates to:
  /// **'This copy was made by a newer version of StrideLift ({version}). It is better to update the app first, or some things may be missing.'**
  String bkNewerApp(String version);

  /// No description provided for @bkYes.
  ///
  /// In en, this message translates to:
  /// **'Bring it back'**
  String get bkYes;

  /// No description provided for @bkWorkouts.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 workout} other{{n} workouts}}'**
  String bkWorkouts(int n);

  /// No description provided for @bkMeals.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 meal} other{{n} meals}}'**
  String bkMeals(int n);

  /// No description provided for @bkWeights.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 weigh-in} other{{n} weigh-ins}}'**
  String bkWeights(int n);

  /// No description provided for @bkNights.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 night of sleep} other{{n} nights of sleep}}'**
  String bkNights(int n);

  /// No description provided for @bkSettings.
  ///
  /// In en, this message translates to:
  /// **'your profile and settings'**
  String get bkSettings;

  /// No description provided for @bkDone.
  ///
  /// In en, this message translates to:
  /// **'Your data is back'**
  String get bkDone;

  /// No description provided for @bkDamaged.
  ///
  /// In en, this message translates to:
  /// **'This file is damaged'**
  String get bkDamaged;

  /// No description provided for @bkForeign.
  ///
  /// In en, this message translates to:
  /// **'This is not a StrideLift backup'**
  String get bkForeign;

  /// No description provided for @bkNewer.
  ///
  /// In en, this message translates to:
  /// **'This copy comes from a newer version of StrideLift'**
  String get bkNewer;

  /// No description provided for @bkNewerHint.
  ///
  /// In en, this message translates to:
  /// **'Update the app, then try again. Nothing was changed.'**
  String get bkNewerHint;

  /// No description provided for @bkUnchanged.
  ///
  /// In en, this message translates to:
  /// **'Nothing was changed. Try another copy.'**
  String get bkUnchanged;

  /// No description provided for @bkBusy.
  ///
  /// In en, this message translates to:
  /// **'Finish your workout first'**
  String get bkBusy;

  /// No description provided for @bkBusyHint.
  ///
  /// In en, this message translates to:
  /// **'Then you can bring your data back.'**
  String get bkBusyHint;

  /// No description provided for @bkFailed.
  ///
  /// In en, this message translates to:
  /// **'That did not work'**
  String get bkFailed;

  /// No description provided for @bkMissing.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 photo is not here yet} other{{n} photos are not here yet}}'**
  String bkMissing(int n);

  /// No description provided for @bkMissingHint.
  ///
  /// In en, this message translates to:
  /// **'Choose the file that starts with StrideLift-photos'**
  String get bkMissingHint;

  /// No description provided for @bkPhotosAdded.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 photo added} other{{n} photos added}}'**
  String bkPhotosAdded(int n);

  /// No description provided for @bkPhotosNone.
  ///
  /// In en, this message translates to:
  /// **'None of the missing photos are in that file'**
  String get bkPhotosNone;

  /// No description provided for @bkFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get bkFoundTitle;

  /// No description provided for @bkFoundWhen.
  ///
  /// In en, this message translates to:
  /// **'We found your data from {when}: {what}.'**
  String bkFoundWhen(String when, String what);

  /// No description provided for @bkFoundWhat.
  ///
  /// In en, this message translates to:
  /// **'We found your data: {what}.'**
  String bkFoundWhat(String what);

  /// No description provided for @bkFoundPhotos.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 photo is in a separate file. You can add it afterwards in Settings, under Backups.} other{{n} photos are in a separate file. You can add them afterwards in Settings, under Backups.}}'**
  String bkFoundPhotos(int n);

  /// No description provided for @bkFoundNew.
  ///
  /// In en, this message translates to:
  /// **'Start new'**
  String get bkFoundNew;

  /// No description provided for @bkFoundNote.
  ///
  /// In en, this message translates to:
  /// **'If you start new, this copy is kept. You can bring it back later in Settings, under Backups.'**
  String get bkFoundNote;

  /// No description provided for @bkFoundOther.
  ///
  /// In en, this message translates to:
  /// **'Choose a file instead'**
  String get bkFoundOther;

  /// No description provided for @bkUsedBefore.
  ///
  /// In en, this message translates to:
  /// **'Used StrideLift before? Bring my data back'**
  String get bkUsedBefore;

  /// No description provided for @bkResetNote.
  ///
  /// In en, this message translates to:
  /// **'Backup files in Documents, folder StrideLift, stay until you delete them yourself.'**
  String get bkResetNote;

  /// No description provided for @bkHelpPhoneA.
  ///
  /// In en, this message translates to:
  /// **'Tap Share a copy in Settings › {section} › Backups and send it to yourself. On the new phone, tap “{line}” on the first page and choose that file.'**
  String bkHelpPhoneA(String section, String line);

  /// No description provided for @bkHelpGoneQ.
  ///
  /// In en, this message translates to:
  /// **'What happens to my data if I remove the app?'**
  String get bkHelpGoneQ;

  /// No description provided for @bkHelpGoneA.
  ///
  /// In en, this message translates to:
  /// **'The copies in Documents, folder StrideLift, stay on your phone. After installing again, tap “{line}” on the first page and choose the newest one.'**
  String bkHelpGoneA(String line);

  /// No description provided for @autoBackupSaved.
  ///
  /// In en, this message translates to:
  /// **'Backup saved'**
  String get autoBackupSaved;

  /// No description provided for @prepPortions.
  ///
  /// In en, this message translates to:
  /// **'Portions'**
  String get prepPortions;

  /// No description provided for @rotationAddRest.
  ///
  /// In en, this message translates to:
  /// **'Add a rest day'**
  String get rotationAddRest;

  /// No description provided for @rotationRestHint.
  ///
  /// In en, this message translates to:
  /// **'Moves on by itself the next day'**
  String get rotationRestHint;

  /// No description provided for @rotationRestToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get rotationRestToday;

  /// No description provided for @rotationSkipRest.
  ///
  /// In en, this message translates to:
  /// **'Skip this rest day'**
  String get rotationSkipRest;

  /// No description provided for @rotationRestUpNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {name}'**
  String rotationRestUpNext(String name);

  /// No description provided for @trainAnyway.
  ///
  /// In en, this message translates to:
  /// **'Train anyway'**
  String get trainAnyway;

  /// No description provided for @healthTitle.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get healthTitle;

  /// No description provided for @connectHealthTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect health apps'**
  String get connectHealthTitle;

  /// No description provided for @connectHealthHint.
  ///
  /// In en, this message translates to:
  /// **'Samsung Health, Google Fit and others'**
  String get connectHealthHint;

  /// No description provided for @connectIntro.
  ///
  /// In en, this message translates to:
  /// **'Other apps can share steps, sleep, heart rate, weight and workouts with StrideLift through Health Connect, which is part of Android.'**
  String get connectIntro;

  /// No description provided for @connectReady.
  ///
  /// In en, this message translates to:
  /// **'Health Connect is ready'**
  String get connectReady;

  /// No description provided for @connectNoneAllowed.
  ///
  /// In en, this message translates to:
  /// **'Nothing is allowed yet. Turn on what you want below.'**
  String get connectNoneAllowed;

  /// No description provided for @connectAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allowed: {list}'**
  String connectAllowed(String list);

  /// No description provided for @connectOldTitle.
  ///
  /// In en, this message translates to:
  /// **'Needs Android 14 or newer'**
  String get connectOldTitle;

  /// No description provided for @connectOldBody.
  ///
  /// In en, this message translates to:
  /// **'StrideLift can use Health Connect only on Android 14 and newer. On this phone other health apps cannot share with it yet. Everything you log here still works.'**
  String get connectOldBody;

  /// No description provided for @connectMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'Health Connect is not available'**
  String get connectMissingTitle;

  /// No description provided for @connectMissingBody.
  ///
  /// In en, this message translates to:
  /// **'Check for a system update on your phone, then come back here.'**
  String get connectMissingBody;

  /// No description provided for @connectSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get connectSettings;

  /// No description provided for @connectNoSettings.
  ///
  /// In en, this message translates to:
  /// **'Could not open it. Search for Health Connect in your phone settings.'**
  String get connectNoSettings;

  /// No description provided for @connectApps.
  ///
  /// In en, this message translates to:
  /// **'Health apps'**
  String get connectApps;

  /// No description provided for @connectNoApps.
  ///
  /// In en, this message translates to:
  /// **'We did not find a known health app. Any app that shares with Health Connect works.'**
  String get connectNoApps;

  /// No description provided for @connectInstalled.
  ///
  /// In en, this message translates to:
  /// **'Installed'**
  String get connectInstalled;

  /// No description provided for @connectNotInstalled.
  ///
  /// In en, this message translates to:
  /// **'Not installed'**
  String get connectNotInstalled;

  /// No description provided for @connectOpenStep.
  ///
  /// In en, this message translates to:
  /// **'Open {app}.'**
  String connectOpenStep(String app);

  /// No description provided for @connectOpen.
  ///
  /// In en, this message translates to:
  /// **'Open {app}'**
  String connectOpen(String app);

  /// No description provided for @connectSamsungStep.
  ///
  /// In en, this message translates to:
  /// **'Go to Settings, then Health Connect.'**
  String get connectSamsungStep;

  /// No description provided for @connectFitStep.
  ///
  /// In en, this message translates to:
  /// **'Open your profile, tap the settings gear and turn on Health Connect sync.'**
  String get connectFitStep;

  /// No description provided for @connectMotoStep.
  ///
  /// In en, this message translates to:
  /// **'Moto Watch: look for Health Connect in its settings. If it is not there, it cannot share yet.'**
  String get connectMotoStep;

  /// No description provided for @connectOtherStep.
  ///
  /// In en, this message translates to:
  /// **'{app}: look for Health Connect in its settings. If it is not there, it cannot share yet.'**
  String connectOtherStep(String app);

  /// No description provided for @connectAllowStep.
  ///
  /// In en, this message translates to:
  /// **'Allow what you want to share, then come back and tap Check now.'**
  String get connectAllowStep;

  /// No description provided for @connectSamsungNote.
  ///
  /// In en, this message translates to:
  /// **'Steps sometimes do not arrive. If so, check that Steps is allowed, then open Samsung Health once and check again.'**
  String get connectSamsungNote;

  /// No description provided for @connectWhat.
  ///
  /// In en, this message translates to:
  /// **'What comes in and goes out'**
  String get connectWhat;

  /// No description provided for @connectWhatSteps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get connectWhatSteps;

  /// No description provided for @connectWhatHeart.
  ///
  /// In en, this message translates to:
  /// **'Heart rate'**
  String get connectWhatHeart;

  /// No description provided for @connectWhatSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get connectWhatSleep;

  /// No description provided for @connectWhatWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get connectWhatWeight;

  /// No description provided for @connectWhatImport.
  ///
  /// In en, this message translates to:
  /// **'Import workouts'**
  String get connectWhatImport;

  /// No description provided for @connectWhatSend.
  ///
  /// In en, this message translates to:
  /// **'Send workouts'**
  String get connectWhatSend;

  /// No description provided for @connectStepsHint.
  ///
  /// In en, this message translates to:
  /// **'Your daily step count'**
  String get connectStepsHint;

  /// No description provided for @connectHeartHint.
  ///
  /// In en, this message translates to:
  /// **'Daily heart rate and heart rate during workouts'**
  String get connectHeartHint;

  /// No description provided for @connectSleepHint.
  ///
  /// In en, this message translates to:
  /// **'How long you slept'**
  String get connectSleepHint;

  /// No description provided for @connectWeightHint.
  ///
  /// In en, this message translates to:
  /// **'Weigh-ins from your scale or other apps'**
  String get connectWeightHint;

  /// No description provided for @connectImportHint.
  ///
  /// In en, this message translates to:
  /// **'Workouts from a watch or another app. Ones you already have are skipped.'**
  String get connectImportHint;

  /// No description provided for @connectSendHint.
  ///
  /// In en, this message translates to:
  /// **'Your StrideLift workouts, so other apps can see them'**
  String get connectSendHint;

  /// No description provided for @connectCheck.
  ///
  /// In en, this message translates to:
  /// **'Check now'**
  String get connectCheck;

  /// No description provided for @connectChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking'**
  String get connectChecking;

  /// No description provided for @connectNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing arrived yet. Check that the other app shares with Health Connect and that a switch above is on.'**
  String get connectNothing;

  /// No description provided for @connectArrived.
  ///
  /// In en, this message translates to:
  /// **'Arrived in the last 7 days: {list}.'**
  String connectArrived(String list);

  /// No description provided for @connectSteps.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 day of steps} other{{n} days of steps}}'**
  String connectSteps(int n);

  /// No description provided for @connectWorkouts.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 workout} other{{n} workouts}}'**
  String connectWorkouts(int n);

  /// No description provided for @connectHeart.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 day of heart rate} other{{n} days of heart rate}}'**
  String connectHeart(int n);

  /// No description provided for @connectSleep.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 night of sleep} other{{n} nights of sleep}}'**
  String connectSleep(int n);

  /// No description provided for @connectWeighIns.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 weigh-in} other{{n} weigh-ins}}'**
  String connectWeighIns(int n);

  /// No description provided for @connectAdded.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 new workout was added.} other{{n} new workouts were added.}}'**
  String connectAdded(int n);

  /// No description provided for @healthSetting.
  ///
  /// In en, this message translates to:
  /// **'Health data'**
  String get healthSetting;

  /// No description provided for @healthSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Health Connect data in Progress'**
  String get healthSettingHint;

  /// No description provided for @healthPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Health data'**
  String get healthPickTitle;

  /// No description provided for @healthPickHint.
  ///
  /// In en, this message translates to:
  /// **'Pick what to bring from Health Connect. Android asks once for each one. It\'s only read. It stays on your phone and in your own backups.'**
  String get healthPickHint;

  /// No description provided for @healthGroupHeart.
  ///
  /// In en, this message translates to:
  /// **'Heart'**
  String get healthGroupHeart;

  /// No description provided for @healthGroupVitals.
  ///
  /// In en, this message translates to:
  /// **'Vitals'**
  String get healthGroupVitals;

  /// No description provided for @healthGroupActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get healthGroupActivity;

  /// No description provided for @healthRestingHr.
  ///
  /// In en, this message translates to:
  /// **'Resting heart rate'**
  String get healthRestingHr;

  /// No description provided for @healthHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Average heart rate'**
  String get healthHeartRate;

  /// No description provided for @healthHrv.
  ///
  /// In en, this message translates to:
  /// **'Heart rate variability'**
  String get healthHrv;

  /// No description provided for @healthSpo2.
  ///
  /// In en, this message translates to:
  /// **'Blood oxygen'**
  String get healthSpo2;

  /// No description provided for @healthRespiration.
  ///
  /// In en, this message translates to:
  /// **'Breathing rate'**
  String get healthRespiration;

  /// No description provided for @healthBloodPressure.
  ///
  /// In en, this message translates to:
  /// **'Blood pressure'**
  String get healthBloodPressure;

  /// No description provided for @healthTemperature.
  ///
  /// In en, this message translates to:
  /// **'Body temperature'**
  String get healthTemperature;

  /// No description provided for @healthSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get healthSleep;

  /// No description provided for @healthDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get healthDistance;

  /// No description provided for @healthFloors.
  ///
  /// In en, this message translates to:
  /// **'Floors climbed'**
  String get healthFloors;

  /// No description provided for @healthElevation.
  ///
  /// In en, this message translates to:
  /// **'Elevation gained'**
  String get healthElevation;

  /// No description provided for @healthActiveKcal.
  ///
  /// In en, this message translates to:
  /// **'Active calories'**
  String get healthActiveKcal;

  /// No description provided for @healthNoData.
  ///
  /// In en, this message translates to:
  /// **'No data yet'**
  String get healthNoData;

  /// No description provided for @healthReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read it'**
  String get healthReadFailed;

  /// No description provided for @healthAllow.
  ///
  /// In en, this message translates to:
  /// **'Tap to allow'**
  String get healthAllow;

  /// No description provided for @healthLast7.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get healthLast7;

  /// No description provided for @healthAvg30.
  ///
  /// In en, this message translates to:
  /// **'30-day avg'**
  String get healthAvg30;

  /// No description provided for @healthLow.
  ///
  /// In en, this message translates to:
  /// **'Lowest'**
  String get healthLow;

  /// No description provided for @healthHigh.
  ///
  /// In en, this message translates to:
  /// **'Highest'**
  String get healthHigh;

  /// No description provided for @healthFrom.
  ///
  /// In en, this message translates to:
  /// **'From Health Connect · last 30 days'**
  String get healthFrom;

  /// No description provided for @healthBpm.
  ///
  /// In en, this message translates to:
  /// **'bpm'**
  String get healthBpm;

  /// No description provided for @healthBreaths.
  ///
  /// In en, this message translates to:
  /// **'br/min'**
  String get healthBreaths;

  /// No description provided for @weekTab.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get weekTab;

  /// No description provided for @muscleSetsList.
  ///
  /// In en, this message translates to:
  /// **'Sets per muscle'**
  String get muscleSetsList;

  /// No description provided for @fatTrans.
  ///
  /// In en, this message translates to:
  /// **'Trans'**
  String get fatTrans;

  /// No description provided for @fatTypesHint.
  ///
  /// In en, this message translates to:
  /// **'Optional. Leave blank what the label doesn\'t say.'**
  String get fatTypesHint;

  /// No description provided for @sessionPhotos.
  ///
  /// In en, this message translates to:
  /// **'Workout photos'**
  String get sessionPhotos;

  /// No description provided for @sessionPhotosAdd.
  ///
  /// In en, this message translates to:
  /// **'Add photos'**
  String get sessionPhotosAdd;

  /// No description provided for @sessionPhotosHint.
  ///
  /// In en, this message translates to:
  /// **'They\'re also kept in Your photos.'**
  String get sessionPhotosHint;

  /// No description provided for @ladderTitle.
  ///
  /// In en, this message translates to:
  /// **'Progression'**
  String get ladderTitle;

  /// No description provided for @ladderHint.
  ///
  /// In en, this message translates to:
  /// **'Order the steps from easiest to hardest. When you do 3 sets of 8 two sessions in a row (5 on slow ones), StrideLift offers the next step.'**
  String get ladderHint;

  /// No description provided for @ladderBuiltIn.
  ///
  /// In en, this message translates to:
  /// **'Starts from the app\'s progression. Add, remove or reorder steps and it becomes this routine\'s own.'**
  String get ladderBuiltIn;

  /// No description provided for @ladderNone.
  ///
  /// In en, this message translates to:
  /// **'None yet. Tap to build one.'**
  String get ladderNone;

  /// No description provided for @ladderStep.
  ///
  /// In en, this message translates to:
  /// **'Step {n} of {total}'**
  String ladderStep(int n, int total);

  /// No description provided for @ladderAdd.
  ///
  /// In en, this message translates to:
  /// **'Add step'**
  String get ladderAdd;

  /// No description provided for @ladderInRoutine.
  ///
  /// In en, this message translates to:
  /// **'In the routine'**
  String get ladderInRoutine;

  /// No description provided for @ladderClear.
  ///
  /// In en, this message translates to:
  /// **'Use the app\'s progression'**
  String get ladderClear;

  /// No description provided for @ladderPick.
  ///
  /// In en, this message translates to:
  /// **'Pick a step'**
  String get ladderPick;

  /// No description provided for @periodWeek.
  ///
  /// In en, this message translates to:
  /// **'this week'**
  String get periodWeek;

  /// No description provided for @periodMonth.
  ///
  /// In en, this message translates to:
  /// **'this month'**
  String get periodMonth;

  /// No description provided for @periodYear.
  ///
  /// In en, this message translates to:
  /// **'this year'**
  String get periodYear;

  /// No description provided for @periodAll.
  ///
  /// In en, this message translates to:
  /// **'all time'**
  String get periodAll;

  /// No description provided for @settingsSearch.
  ///
  /// In en, this message translates to:
  /// **'Search settings or ask'**
  String get settingsSearch;

  /// No description provided for @settingsNoResults.
  ///
  /// In en, this message translates to:
  /// **'No setting with that name'**
  String get settingsNoResults;

  /// No description provided for @settingsGroupApp.
  ///
  /// In en, this message translates to:
  /// **'Your app'**
  String get settingsGroupApp;

  /// No description provided for @settingsGroupHome.
  ///
  /// In en, this message translates to:
  /// **'Home and extras'**
  String get settingsGroupHome;

  /// No description provided for @settingsGroupData.
  ///
  /// In en, this message translates to:
  /// **'Data and help'**
  String get settingsGroupData;

  /// No description provided for @healthAllowAll.
  ///
  /// In en, this message translates to:
  /// **'Turn all on'**
  String get healthAllowAll;

  /// No description provided for @healthSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get healthSeeAll;

  /// No description provided for @healthPinTitle.
  ///
  /// In en, this message translates to:
  /// **'On the card'**
  String get healthPinTitle;

  /// No description provided for @healthPinHint.
  ///
  /// In en, this message translates to:
  /// **'Pick up to 3 for the Progress card.'**
  String get healthPinHint;

  /// No description provided for @blurSetting.
  ///
  /// In en, this message translates to:
  /// **'Blur effects'**
  String get blurSetting;

  /// No description provided for @blurSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Turn off if your phone feels slow'**
  String get blurSettingHint;

  /// No description provided for @lowEndTitle.
  ///
  /// In en, this message translates to:
  /// **'Your phone is short on memory'**
  String get lowEndTitle;

  /// No description provided for @lowEndBody.
  ///
  /// In en, this message translates to:
  /// **'Turning blur off makes everything smoother on it. You can bring it back in Settings → General.'**
  String get lowEndBody;

  /// No description provided for @lowEndOff.
  ///
  /// In en, this message translates to:
  /// **'Turn blur off'**
  String get lowEndOff;

  /// No description provided for @lowEndKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get lowEndKeep;

  /// No description provided for @momentsThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get momentsThisMonth;

  /// No description provided for @momentsDays.
  ///
  /// In en, this message translates to:
  /// **'Days with a photo'**
  String get momentsDays;

  /// No description provided for @awardsPick.
  ///
  /// In en, this message translates to:
  /// **'Choose for your profile'**
  String get awardsPick;

  /// No description provided for @awardsPickHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the ones you want on your profile'**
  String get awardsPickHint;

  /// No description provided for @gymPassPicture.
  ///
  /// In en, this message translates to:
  /// **'Save a picture of the code'**
  String get gymPassPicture;

  /// No description provided for @gymPassPictureHint.
  ///
  /// In en, this message translates to:
  /// **'For codes the app can\'t read: it shows your photo at full brightness'**
  String get gymPassPictureHint;

  /// No description provided for @gymPassPictureFormat.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get gymPassPictureFormat;

  /// No description provided for @gymPassUsePicture.
  ///
  /// In en, this message translates to:
  /// **'Save the photo'**
  String get gymPassUsePicture;

  /// No description provided for @gymPassChangePicture.
  ///
  /// In en, this message translates to:
  /// **'Change the photo'**
  String get gymPassChangePicture;

  /// No description provided for @cropTitle.
  ///
  /// In en, this message translates to:
  /// **'Crop the code'**
  String get cropTitle;

  /// No description provided for @cropHint.
  ///
  /// In en, this message translates to:
  /// **'Drag the corners so only the code is inside'**
  String get cropHint;

  /// No description provided for @rotatePhoto.
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get rotatePhoto;

  /// No description provided for @cardioNoSets.
  ///
  /// In en, this message translates to:
  /// **'Cardio doesn\'t add to your weekly sets per muscle'**
  String get cardioNoSets;

  /// No description provided for @countsAsWater.
  ///
  /// In en, this message translates to:
  /// **'Counts toward water'**
  String get countsAsWater;

  /// No description provided for @countsAsWaterHint.
  ///
  /// In en, this message translates to:
  /// **'For shakes made with water: logging it adds to your water too'**
  String get countsAsWaterHint;

  /// No description provided for @waterPerServing.
  ///
  /// In en, this message translates to:
  /// **'Water per serving'**
  String get waterPerServing;

  /// No description provided for @estOneRm.
  ///
  /// In en, this message translates to:
  /// **'Best single lift (estimate)'**
  String get estOneRm;

  /// No description provided for @newInWorkout.
  ///
  /// In en, this message translates to:
  /// **'New in this workout'**
  String get newInWorkout;

  /// No description provided for @newInWorkoutHint.
  ///
  /// In en, this message translates to:
  /// **'Add it to {routine} with the sets you just did. The rest of the routine stays as it is.'**
  String newInWorkoutHint(String routine);

  /// No description provided for @addedToRoutine.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get addedToRoutine;

  /// No description provided for @addShort.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addShort;

  /// No description provided for @allTimeLifted.
  ///
  /// In en, this message translates to:
  /// **'LIFTED'**
  String get allTimeLifted;

  /// No description provided for @pctBodyweight.
  ///
  /// In en, this message translates to:
  /// **'% bodyweight'**
  String get pctBodyweight;

  /// No description provided for @ofBodyweight.
  ///
  /// In en, this message translates to:
  /// **'of your bodyweight'**
  String get ofBodyweight;

  /// No description provided for @recoveryStateMid.
  ///
  /// In en, this message translates to:
  /// **'Recovering'**
  String get recoveryStateMid;

  /// No description provided for @recoveryStateReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get recoveryStateReady;

  /// No description provided for @recoveringIn.
  ///
  /// In en, this message translates to:
  /// **'Recovering in {time}'**
  String recoveringIn(String time);

  /// No description provided for @readyIn.
  ///
  /// In en, this message translates to:
  /// **'Ready in {time}'**
  String readyIn(String time);

  /// No description provided for @recoveryReadyNow.
  ///
  /// In en, this message translates to:
  /// **'Ready to train it again'**
  String get recoveryReadyNow;

  /// No description provided for @restAfterThisSet.
  ///
  /// In en, this message translates to:
  /// **'Rest after this set'**
  String get restAfterThisSet;

  /// No description provided for @restUsual.
  ///
  /// In en, this message translates to:
  /// **'Usual: {time}'**
  String restUsual(String time);

  /// No description provided for @restJustToday.
  ///
  /// In en, this message translates to:
  /// **'Only for this set, today'**
  String get restJustToday;

  /// No description provided for @restUseUsual.
  ///
  /// In en, this message translates to:
  /// **'Back to the usual rest'**
  String get restUseUsual;

  /// No description provided for @restChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get restChange;

  /// No description provided for @noRestTimer.
  ///
  /// In en, this message translates to:
  /// **'No timer'**
  String get noRestTimer;

  /// No description provided for @sessionMuscles.
  ///
  /// In en, this message translates to:
  /// **'Muscles in this workout'**
  String get sessionMuscles;

  /// No description provided for @sessionMusclesHint.
  ///
  /// In en, this message translates to:
  /// **'Faint is still to come, bright is done. Sets per muscle, secondary ones count half.'**
  String get sessionMusclesHint;

  /// No description provided for @miniBodySetting.
  ///
  /// In en, this message translates to:
  /// **'Small body map on routines'**
  String get miniBodySetting;

  /// No description provided for @miniBodySettingHint.
  ///
  /// In en, this message translates to:
  /// **'Muscles each routine works'**
  String get miniBodySettingHint;

  /// No description provided for @balanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Strength balance'**
  String get balanceTitle;

  /// No description provided for @balanceWhy.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get balanceWhy;

  /// No description provided for @balanceGood.
  ///
  /// In en, this message translates to:
  /// **'Your main lifts are in balance'**
  String get balanceGood;

  /// No description provided for @balanceBehind.
  ///
  /// In en, this message translates to:
  /// **'{lift} is lagging: about {gap} to catch up'**
  String balanceBehind(String lift, String gap);

  /// No description provided for @balanceHint.
  ///
  /// In en, this message translates to:
  /// **'Compares your estimated 1RMs from the last 4 months against classic proportions: squat 100%, deadlift 120%, bench 75%, row 52%, overhead press 45%. A lift far below the rest is usually a weak spot worth more work.'**
  String get balanceHint;

  /// No description provided for @balanceEven.
  ///
  /// In en, this message translates to:
  /// **'In balance'**
  String get balanceEven;

  /// No description provided for @balanceBehindShort.
  ///
  /// In en, this message translates to:
  /// **'Behind'**
  String get balanceBehindShort;

  /// No description provided for @balanceAheadShort.
  ///
  /// In en, this message translates to:
  /// **'Ahead'**
  String get balanceAheadShort;

  /// No description provided for @holdProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress by time'**
  String get holdProgress;

  /// No description provided for @holdProgressHint.
  ///
  /// In en, this message translates to:
  /// **'Adds seconds when you hold every set'**
  String get holdProgressHint;

  /// No description provided for @holdProgressOn.
  ///
  /// In en, this message translates to:
  /// **'+{s} s each time you hold every set'**
  String holdProgressOn(int s);

  /// No description provided for @paceTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly rate'**
  String get paceTitle;

  /// No description provided for @paceOn.
  ///
  /// In en, this message translates to:
  /// **'On pace'**
  String get paceOn;

  /// No description provided for @paceTooFast.
  ///
  /// In en, this message translates to:
  /// **'Faster than the range you set'**
  String get paceTooFast;

  /// No description provided for @paceTooSlow.
  ///
  /// In en, this message translates to:
  /// **'Slower than the range you set'**
  String get paceTooSlow;

  /// No description provided for @paceWrongWay.
  ///
  /// In en, this message translates to:
  /// **'Going the other way'**
  String get paceWrongWay;

  /// No description provided for @paceDrifting.
  ///
  /// In en, this message translates to:
  /// **'Moving more than a hold allows'**
  String get paceDrifting;

  /// No description provided for @paceSetAim.
  ///
  /// In en, this message translates to:
  /// **'Tap to set what you aim for'**
  String get paceSetAim;

  /// No description provided for @paceBasis.
  ///
  /// In en, this message translates to:
  /// **'Trend of your weigh-ins from the last 3 weeks, so one salty dinner can\'t fool it.'**
  String get paceBasis;

  /// No description provided for @paceAimTitle.
  ///
  /// In en, this message translates to:
  /// **'What are you aiming for?'**
  String get paceAimTitle;

  /// No description provided for @paceAimHint.
  ///
  /// In en, this message translates to:
  /// **'The card tells you if your weekly rate fits it'**
  String get paceAimHint;

  /// No description provided for @paceLose.
  ///
  /// In en, this message translates to:
  /// **'Lose'**
  String get paceLose;

  /// No description provided for @paceHold.
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get paceHold;

  /// No description provided for @paceGain.
  ///
  /// In en, this message translates to:
  /// **'Gain'**
  String get paceGain;

  /// No description provided for @paceAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get paceAuto;

  /// No description provided for @paceLoseRange.
  ///
  /// In en, this message translates to:
  /// **'0.5 to 1% of your weight a week'**
  String get paceLoseRange;

  /// No description provided for @paceHoldRange.
  ///
  /// In en, this message translates to:
  /// **'Within 0.25% a week'**
  String get paceHoldRange;

  /// No description provided for @paceGainRange.
  ///
  /// In en, this message translates to:
  /// **'0.25 to 0.5% of your weight a week'**
  String get paceGainRange;

  /// No description provided for @paceAutoHint.
  ///
  /// In en, this message translates to:
  /// **'From your weight goal'**
  String get paceAutoHint;

  /// No description provided for @weekShort.
  ///
  /// In en, this message translates to:
  /// **'wk'**
  String get weekShort;

  /// No description provided for @weightStack.
  ///
  /// In en, this message translates to:
  /// **'Weight stack'**
  String get weightStack;

  /// No description provided for @weightStackHint.
  ///
  /// In en, this message translates to:
  /// **'The weights this machine really has. The + and − buttons, progression and deloads land only on them.'**
  String get weightStackHint;

  /// No description provided for @weightStackOff.
  ///
  /// In en, this message translates to:
  /// **'Off: normal weight steps'**
  String get weightStackOff;

  /// No description provided for @stackFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get stackFrom;

  /// No description provided for @stackTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get stackTo;

  /// No description provided for @stackEvery.
  ///
  /// In en, this message translates to:
  /// **'Every'**
  String get stackEvery;

  /// No description provided for @stackFill.
  ///
  /// In en, this message translates to:
  /// **'Fill the stack'**
  String get stackFill;

  /// No description provided for @stackTapToFix.
  ///
  /// In en, this message translates to:
  /// **'Tap a weight to fix an odd one or remove it.'**
  String get stackTapToFix;

  /// No description provided for @stackAddWeight.
  ///
  /// In en, this message translates to:
  /// **'Add a weight'**
  String get stackAddWeight;

  /// No description provided for @stackEditWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight on the pin'**
  String get stackEditWeight;

  /// No description provided for @stackClear.
  ///
  /// In en, this message translates to:
  /// **'Remove the stack'**
  String get stackClear;

  /// No description provided for @stackCount.
  ///
  /// In en, this message translates to:
  /// **'{n} weights'**
  String stackCount(int n);

  /// No description provided for @healthLinksTitle.
  ///
  /// In en, this message translates to:
  /// **'With your workouts'**
  String get healthLinksTitle;

  /// No description provided for @healthLinkHeart.
  ///
  /// In en, this message translates to:
  /// **'Heart rate from your watch'**
  String get healthLinkHeart;

  /// No description provided for @healthLinkHeartHint.
  ///
  /// In en, this message translates to:
  /// **'Average and peak heart rate of each workout, from whatever watch recorded it'**
  String get healthLinkHeartHint;

  /// No description provided for @healthLinkWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts from your watch'**
  String get healthLinkWorkouts;

  /// No description provided for @healthLinkWorkoutsHint.
  ///
  /// In en, this message translates to:
  /// **'Runs, rides, swims and sports from the last 30 days. Never doubles one you logged here.'**
  String get healthLinkWorkoutsHint;

  /// No description provided for @healthLinkWeight.
  ///
  /// In en, this message translates to:
  /// **'Weigh-ins from other apps'**
  String get healthLinkWeight;

  /// No description provided for @healthLinkWeightHint.
  ///
  /// In en, this message translates to:
  /// **'Your scale\'s weigh-ins from the last 30 days. Never overwrites one you typed.'**
  String get healthLinkWeightHint;

  /// No description provided for @healthLinkDenied.
  ///
  /// In en, this message translates to:
  /// **'Health Connect did not give permission'**
  String get healthLinkDenied;

  /// No description provided for @healthOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get healthOpenSettings;

  /// No description provided for @hrMaxShort.
  ///
  /// In en, this message translates to:
  /// **'max {bpm}'**
  String hrMaxShort(int bpm);

  /// No description provided for @setNote.
  ///
  /// In en, this message translates to:
  /// **'Note for this set'**
  String get setNote;

  /// No description provided for @setNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Grip, pain, a cue that worked…'**
  String get setNoteHint;

  /// No description provided for @setNoteLast.
  ///
  /// In en, this message translates to:
  /// **'Last time: {note}'**
  String setNoteLast(String note);

  /// No description provided for @lastTimeNotes.
  ///
  /// In en, this message translates to:
  /// **'Last time'**
  String get lastTimeNotes;

  /// No description provided for @setNoteLine.
  ///
  /// In en, this message translates to:
  /// **'Set {n} · {note}'**
  String setNoteLine(int n, String note);

  /// No description provided for @newMeasure.
  ///
  /// In en, this message translates to:
  /// **'New measurement'**
  String get newMeasure;

  /// No description provided for @newMeasureHint.
  ///
  /// In en, this message translates to:
  /// **'Anything you want to follow: wrist, resting pulse, body water…'**
  String get newMeasureHint;

  /// No description provided for @measureKindLength.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get measureKindLength;

  /// No description provided for @measureKindLengthHint.
  ///
  /// In en, this message translates to:
  /// **'In cm or inches, like the rest'**
  String get measureKindLengthHint;

  /// No description provided for @measureKindOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get measureKindOther;

  /// No description provided for @measureKindOtherHint.
  ///
  /// In en, this message translates to:
  /// **'With your own unit'**
  String get measureKindOtherHint;

  /// No description provided for @measureUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get measureUnit;

  /// No description provided for @measureUnitHint.
  ///
  /// In en, this message translates to:
  /// **'mm, bpm, kg…'**
  String get measureUnitHint;

  /// No description provided for @measureNameHint.
  ///
  /// In en, this message translates to:
  /// **'Wrist, resting pulse…'**
  String get measureNameHint;

  /// No description provided for @measureRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get measureRename;

  /// No description provided for @measureDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String measureDeleteTitle(String name);

  /// No description provided for @measureDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Every value you logged for it goes too.'**
  String get measureDeleteBody;

  /// No description provided for @measureDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete this measurement'**
  String get measureDelete;

  /// No description provided for @measureEvery.
  ///
  /// In en, this message translates to:
  /// **'Remind me to measure'**
  String get measureEvery;

  /// No description provided for @measureNextIn.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{Today} one{Tomorrow} other{In {n} days}}'**
  String measureNextIn(int n);

  /// No description provided for @measureDueNow.
  ///
  /// In en, this message translates to:
  /// **'Time to measure'**
  String get measureDueNow;

  /// No description provided for @notifMeasureChannel.
  ///
  /// In en, this message translates to:
  /// **'Body measurements'**
  String get notifMeasureChannel;

  /// No description provided for @notifMeasureChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'A nudge when it is time to measure again.'**
  String get notifMeasureChannelWhy;

  /// No description provided for @notifMeasureTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to measure'**
  String get notifMeasureTitle;

  /// No description provided for @notifMeasureBody.
  ///
  /// In en, this message translates to:
  /// **'{n} days since the last time. Same spot, same time of day.'**
  String notifMeasureBody(int n);

  /// No description provided for @healthLinkWrite.
  ///
  /// In en, this message translates to:
  /// **'Save your workouts'**
  String get healthLinkWrite;

  /// No description provided for @healthLinkWriteHint.
  ///
  /// In en, this message translates to:
  /// **'Each finished workout goes to Health Connect with its time and type, so other apps count it too. Also sends the last 30 days.'**
  String get healthLinkWriteHint;

  /// No description provided for @healthWorkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Workout'**
  String get healthWorkoutTitle;

  /// No description provided for @circuits.
  ///
  /// In en, this message translates to:
  /// **'Timed circuits'**
  String get circuits;

  /// No description provided for @circuitsHint.
  ///
  /// In en, this message translates to:
  /// **'Work and rest by the clock, round after round'**
  String get circuitsHint;

  /// No description provided for @newCircuit.
  ///
  /// In en, this message translates to:
  /// **'New circuit'**
  String get newCircuit;

  /// No description provided for @editCircuit.
  ///
  /// In en, this message translates to:
  /// **'Edit circuit'**
  String get editCircuit;

  /// No description provided for @circuitDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Circuit'**
  String get circuitDefaultName;

  /// No description provided for @circuitNameHint.
  ///
  /// In en, this message translates to:
  /// **'Name, like Core finisher'**
  String get circuitNameHint;

  /// No description provided for @circuitRounds.
  ///
  /// In en, this message translates to:
  /// **'Rounds'**
  String get circuitRounds;

  /// No description provided for @circuitRoundRest.
  ///
  /// In en, this message translates to:
  /// **'Rest between rounds'**
  String get circuitRoundRest;

  /// No description provided for @circuitWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get circuitWork;

  /// No description provided for @circuitRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get circuitRest;

  /// No description provided for @circuitAdd.
  ///
  /// In en, this message translates to:
  /// **'Add exercise'**
  String get circuitAdd;

  /// No description provided for @circuitEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add the exercises in the order you\'ll do them. One can go twice, like a side plank for each side.'**
  String get circuitEmpty;

  /// No description provided for @circuitSummary.
  ///
  /// In en, this message translates to:
  /// **'{steps, plural, one{1 exercise} other{{steps} exercises}} · {rounds, plural, one{1 round} other{{rounds} rounds}} · {time}'**
  String circuitSummary(int steps, int rounds, String time);

  /// No description provided for @circuitStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get circuitStart;

  /// No description provided for @circuitGetReady.
  ///
  /// In en, this message translates to:
  /// **'Get ready'**
  String get circuitGetReady;

  /// No description provided for @circuitRoundOf.
  ///
  /// In en, this message translates to:
  /// **'Round {n} of {total}'**
  String circuitRoundOf(int n, int total);

  /// No description provided for @circuitNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {name}'**
  String circuitNext(String name);

  /// No description provided for @circuitFinishLine.
  ///
  /// In en, this message translates to:
  /// **'Last one, then done'**
  String get circuitFinishLine;

  /// No description provided for @circuitDone.
  ///
  /// In en, this message translates to:
  /// **'Circuit done'**
  String get circuitDone;

  /// No description provided for @circuitDoneBody.
  ///
  /// In en, this message translates to:
  /// **'{time} · saved to your history'**
  String circuitDoneBody(String time);

  /// No description provided for @circuitStopTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop the circuit?'**
  String get circuitStopTitle;

  /// No description provided for @circuitStopBody.
  ///
  /// In en, this message translates to:
  /// **'What you\'ve done so far is saved to your history.'**
  String get circuitStopBody;

  /// No description provided for @circuitStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get circuitStop;

  /// No description provided for @circuitKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get circuitKeepGoing;

  /// No description provided for @circuitDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String circuitDeleteTitle(String name);

  /// No description provided for @circuitDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Workouts you already did with it stay in your history.'**
  String get circuitDeleteBody;

  /// No description provided for @circuitPickExercise.
  ///
  /// In en, this message translates to:
  /// **'Pick an exercise'**
  String get circuitPickExercise;

  /// No description provided for @circuitNoSteps.
  ///
  /// In en, this message translates to:
  /// **'Add at least one exercise'**
  String get circuitNoSteps;

  /// No description provided for @circuitPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get circuitPrevious;

  /// No description provided for @circuitUpNext.
  ///
  /// In en, this message translates to:
  /// **'Up next'**
  String get circuitUpNext;

  /// No description provided for @foodGroupNew.
  ///
  /// In en, this message translates to:
  /// **'New category'**
  String get foodGroupNew;

  /// No description provided for @foodGroupHint.
  ///
  /// In en, this message translates to:
  /// **'Ready meals, frozen…'**
  String get foodGroupHint;

  /// No description provided for @foodGroupCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{No foods yet} one{1 food} other{{n} foods}}'**
  String foodGroupCount(int n);

  /// No description provided for @foodGroupDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String foodGroupDeleteTitle(String name);

  /// No description provided for @foodGroupDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Your foods stay, just without this category.'**
  String get foodGroupDeleteBody;

  /// No description provided for @onbHello.
  ///
  /// In en, this message translates to:
  /// **'Hi, {name}'**
  String onbHello(String name);

  /// No description provided for @onbPlaceHero.
  ///
  /// In en, this message translates to:
  /// **'exercises you can do'**
  String get onbPlaceHero;

  /// No description provided for @settingsRests.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get settingsRests;

  /// No description provided for @settingsDuring.
  ///
  /// In en, this message translates to:
  /// **'While you train'**
  String get settingsDuring;

  /// No description provided for @settingsLook.
  ///
  /// In en, this message translates to:
  /// **'How it looks'**
  String get settingsLook;

  /// No description provided for @importCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Bring your workouts here'**
  String get importCardTitle;

  /// No description provided for @importCardBody.
  ///
  /// In en, this message translates to:
  /// **'From Hevy, Strong, FitNotes and more'**
  String get importCardBody;

  /// No description provided for @checkInTitle.
  ///
  /// In en, this message translates to:
  /// **'How were you feeling?'**
  String get checkInTitle;

  /// No description provided for @checkInSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get checkInSleep;

  /// No description provided for @checkInEnergy.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get checkInEnergy;

  /// No description provided for @checkInSkip.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get checkInSkip;

  /// No description provided for @checkInLevel1.
  ///
  /// In en, this message translates to:
  /// **'Awful'**
  String get checkInLevel1;

  /// No description provided for @checkInLevel2.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get checkInLevel2;

  /// No description provided for @checkInLevel3.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get checkInLevel3;

  /// No description provided for @checkInLevel4.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get checkInLevel4;

  /// No description provided for @checkInLevel5.
  ///
  /// In en, this message translates to:
  /// **'Great'**
  String get checkInLevel5;

  /// No description provided for @checkInSetting.
  ///
  /// In en, this message translates to:
  /// **'Sleep and energy'**
  String get checkInSetting;

  /// No description provided for @checkInSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Ask when you finish a workout'**
  String get checkInSettingHint;

  /// No description provided for @readinessTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep and energy'**
  String get readinessTitle;

  /// No description provided for @readinessWaiting.
  ///
  /// In en, this message translates to:
  /// **'Keep rating your workouts'**
  String get readinessWaiting;

  /// No description provided for @readinessWaitingHint.
  ///
  /// In en, this message translates to:
  /// **'After a few good and bad days you\'ll see how they change your lifts.'**
  String get readinessWaitingHint;

  /// No description provided for @readinessSleepLess.
  ///
  /// In en, this message translates to:
  /// **'On short-sleep days you lift {n}% less'**
  String readinessSleepLess(int n);

  /// No description provided for @readinessSleepMore.
  ///
  /// In en, this message translates to:
  /// **'Funny: on short-sleep days you lift {n}% more'**
  String readinessSleepMore(int n);

  /// No description provided for @readinessSleepNone.
  ///
  /// In en, this message translates to:
  /// **'Sleep barely changes your lifts'**
  String get readinessSleepNone;

  /// No description provided for @readinessEnergyLess.
  ///
  /// In en, this message translates to:
  /// **'On low-energy days you lift {n}% less'**
  String readinessEnergyLess(int n);

  /// No description provided for @readinessEnergyMore.
  ///
  /// In en, this message translates to:
  /// **'On low-energy days you still lift {n}% more'**
  String readinessEnergyMore(int n);

  /// No description provided for @readinessEnergyNone.
  ///
  /// In en, this message translates to:
  /// **'Your energy barely changes your lifts'**
  String get readinessEnergyNone;

  /// No description provided for @readinessHint.
  ///
  /// In en, this message translates to:
  /// **'Compares each estimated 1RM with your best of the previous 90 days.'**
  String get readinessHint;

  /// No description provided for @readinessLast30.
  ///
  /// In en, this message translates to:
  /// **'Average of the last 30 days'**
  String get readinessLast30;

  /// No description provided for @kindSport.
  ///
  /// In en, this message translates to:
  /// **'Sport'**
  String get kindSport;

  /// No description provided for @clearWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Delete workouts only'**
  String get clearWorkouts;

  /// No description provided for @clearWorkoutsNone.
  ///
  /// In en, this message translates to:
  /// **'There are no workouts to delete'**
  String get clearWorkoutsNone;

  /// No description provided for @clearWorkoutsTitle.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Delete 1 workout?} other{Delete {n} workouts?}}'**
  String clearWorkoutsTitle(int n);

  /// No description provided for @clearWorkoutsBody.
  ///
  /// In en, this message translates to:
  /// **'Your history, records and medals go. Routines, exercises, photos, measurements, nutrition and settings stay. Save a backup file first if you might want them back.'**
  String get clearWorkoutsBody;

  /// No description provided for @clearWorkoutsConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete workouts'**
  String get clearWorkoutsConfirm;

  /// No description provided for @clearWorkoutsDone.
  ///
  /// In en, this message translates to:
  /// **'Workouts deleted'**
  String get clearWorkoutsDone;

  /// No description provided for @reportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get reportTitle;

  /// No description provided for @reportHint.
  ///
  /// In en, this message translates to:
  /// **'Pick the dates and share it as a PDF or CSV'**
  String get reportHint;

  /// No description provided for @reportCustom.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get reportCustom;

  /// No description provided for @reportPickRange.
  ///
  /// In en, this message translates to:
  /// **'Choose dates'**
  String get reportPickRange;

  /// No description provided for @reportEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged between these dates.'**
  String get reportEmpty;

  /// No description provided for @reportKicker.
  ///
  /// In en, this message translates to:
  /// **'TRAINING REPORT'**
  String get reportKicker;

  /// No description provided for @reportDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 day} other{{n} days}}'**
  String reportDays(int n);

  /// No description provided for @reportWorkouts.
  ///
  /// In en, this message translates to:
  /// **'WORKOUTS'**
  String get reportWorkouts;

  /// No description provided for @reportPerWeek.
  ///
  /// In en, this message translates to:
  /// **'PER WEEK'**
  String get reportPerWeek;

  /// No description provided for @reportHours.
  ///
  /// In en, this message translates to:
  /// **'HOURS'**
  String get reportHours;

  /// No description provided for @reportVsPrev.
  ///
  /// In en, this message translates to:
  /// **'Percentages compare with the same number of days just before.'**
  String get reportVsPrev;

  /// No description provided for @reportRecords.
  ///
  /// In en, this message translates to:
  /// **'New records'**
  String get reportRecords;

  /// No description provided for @reportLifts.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get reportLifts;

  /// No description provided for @reportSessionsCol.
  ///
  /// In en, this message translates to:
  /// **'DAYS'**
  String get reportSessionsCol;

  /// No description provided for @reportBestCol.
  ///
  /// In en, this message translates to:
  /// **'BEST 1RM'**
  String get reportBestCol;

  /// No description provided for @reportChangeCol.
  ///
  /// In en, this message translates to:
  /// **'CHANGE'**
  String get reportChangeCol;

  /// No description provided for @reportBestHint.
  ///
  /// In en, this message translates to:
  /// **'Best 1RM is estimated from your sets. Change compares the first and last day of the exercise in this report.'**
  String get reportBestHint;

  /// No description provided for @reportMuscles.
  ///
  /// In en, this message translates to:
  /// **'Sets per muscle'**
  String get reportMuscles;

  /// No description provided for @reportBody.
  ///
  /// In en, this message translates to:
  /// **'Body and recovery'**
  String get reportBody;

  /// No description provided for @reportFood.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Nutrition · average of 1 day} other{Nutrition · average of {n} days}}'**
  String reportFood(int n);

  /// No description provided for @reportRecordsLine.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 new record} other{{n} new records}}'**
  String reportRecordsLine(int n);

  /// No description provided for @reportLiftsLine.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 exercise} other{{n} exercises}}'**
  String reportLiftsLine(int n);

  /// No description provided for @reportFoodLine.
  ///
  /// In en, this message translates to:
  /// **'{kcal} and {protein} g protein a day · {days} days logged'**
  String reportFoodLine(String kcal, int protein, int days);

  /// No description provided for @reportSharePdf.
  ///
  /// In en, this message translates to:
  /// **'Share PDF'**
  String get reportSharePdf;

  /// No description provided for @reportShareCsv.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get reportShareCsv;

  /// No description provided for @reportChooseCsv.
  ///
  /// In en, this message translates to:
  /// **'Choose which CSV files to share.'**
  String get reportChooseCsv;

  /// No description provided for @reportWeighIns.
  ///
  /// In en, this message translates to:
  /// **'Weigh-ins'**
  String get reportWeighIns;

  /// No description provided for @reportSessionDetails.
  ///
  /// In en, this message translates to:
  /// **'Workout session details'**
  String get reportSessionDetails;

  /// No description provided for @reportShareCsvBoth.
  ///
  /// In en, this message translates to:
  /// **'Export CSV (workouts and nutrition)'**
  String get reportShareCsvBoth;

  /// No description provided for @fastMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String fastMinutes(int n);

  /// No description provided for @fastHours.
  ///
  /// In en, this message translates to:
  /// **'{n} h'**
  String fastHours(int n);

  /// No description provided for @fastHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{h} h {m} min'**
  String fastHoursMinutes(int h, int m);

  /// No description provided for @fastTracker.
  ///
  /// In en, this message translates to:
  /// **'Intermittent fasting'**
  String get fastTracker;

  /// No description provided for @fastTitle.
  ///
  /// In en, this message translates to:
  /// **'Fasting {fast}:{eat}'**
  String fastTitle(int fast, int eat);

  /// No description provided for @fastOptions.
  ///
  /// In en, this message translates to:
  /// **'Fasting options'**
  String get fastOptions;

  /// No description provided for @fastWindowOpen.
  ///
  /// In en, this message translates to:
  /// **'Eating window open'**
  String get fastWindowOpen;

  /// No description provided for @fastLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get fastLeft;

  /// No description provided for @fastDoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Goal reached'**
  String get fastDoneLabel;

  /// No description provided for @fastIdle.
  ///
  /// In en, this message translates to:
  /// **'Start it after your last meal'**
  String get fastIdle;

  /// No description provided for @fastLast.
  ///
  /// In en, this message translates to:
  /// **'Last fast: {time}'**
  String fastLast(String time);

  /// No description provided for @fastStreak.
  ///
  /// In en, this message translates to:
  /// **'{n} in a row'**
  String fastStreak(int n);

  /// No description provided for @fastReached.
  ///
  /// In en, this message translates to:
  /// **'{time} past your goal'**
  String fastReached(String time);

  /// No description provided for @fastEndsAt.
  ///
  /// In en, this message translates to:
  /// **'Ends at {time}'**
  String fastEndsAt(String time);

  /// No description provided for @fastSince.
  ///
  /// In en, this message translates to:
  /// **'Since {time}'**
  String fastSince(String time);

  /// No description provided for @fastStartedAt.
  ///
  /// In en, this message translates to:
  /// **'When did you start fasting?'**
  String get fastStartedAt;

  /// No description provided for @fastStart.
  ///
  /// In en, this message translates to:
  /// **'Start fast'**
  String get fastStart;

  /// No description provided for @fastFromMeal.
  ///
  /// In en, this message translates to:
  /// **'From {time}'**
  String fastFromMeal(String time);

  /// No description provided for @fastEnd.
  ///
  /// In en, this message translates to:
  /// **'End fast'**
  String get fastEnd;

  /// No description provided for @fastCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel this fast'**
  String get fastCancel;

  /// No description provided for @fastPlan.
  ///
  /// In en, this message translates to:
  /// **'Fasting plan'**
  String get fastPlan;

  /// No description provided for @fastPlanHint.
  ///
  /// In en, this message translates to:
  /// **'Hours fasting : hours to eat'**
  String get fastPlanHint;

  /// No description provided for @fastThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get fastThisWeek;

  /// No description provided for @fastCount.
  ///
  /// In en, this message translates to:
  /// **'Fasts'**
  String get fastCount;

  /// No description provided for @fastReachedCount.
  ///
  /// In en, this message translates to:
  /// **'Reached'**
  String get fastReachedCount;

  /// No description provided for @fastAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get fastAverage;

  /// No description provided for @fastHistory.
  ///
  /// In en, this message translates to:
  /// **'Recent fasts'**
  String get fastHistory;

  /// No description provided for @notifFastLiveChannel.
  ///
  /// In en, this message translates to:
  /// **'Fasting in progress'**
  String get notifFastLiveChannel;

  /// No description provided for @notifFastLiveChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'A quiet countdown while you fast.'**
  String get notifFastLiveChannelWhy;

  /// No description provided for @notifRecoveryChannel.
  ///
  /// In en, this message translates to:
  /// **'Recovery timer'**
  String get notifRecoveryChannel;

  /// No description provided for @notifRecoveryChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'Tells you when a sauna or cold plunge phase is over'**
  String get notifRecoveryChannelWhy;

  /// No description provided for @notifRecoveryLiveChannel.
  ///
  /// In en, this message translates to:
  /// **'Recovery in progress'**
  String get notifRecoveryLiveChannel;

  /// No description provided for @notifRecoveryLiveChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'Shows the running sauna or cold plunge timer.'**
  String get notifRecoveryLiveChannelWhy;

  /// No description provided for @notifRecoveryGoalAt.
  ///
  /// In en, this message translates to:
  /// **'Goal at {time}'**
  String notifRecoveryGoalAt(String time);

  /// No description provided for @notifRecoveryGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal reached'**
  String get notifRecoveryGoal;

  /// No description provided for @notifRecoveryPhaseNow.
  ///
  /// In en, this message translates to:
  /// **'{done} over · {next} now'**
  String notifRecoveryPhaseNow(String done, String next);

  /// No description provided for @notifFastChannel.
  ///
  /// In en, this message translates to:
  /// **'Fasting'**
  String get notifFastChannel;

  /// No description provided for @notifFastChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'Tells you when your fast is done.'**
  String get notifFastChannelWhy;

  /// No description provided for @notifFastLiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Fasting'**
  String get notifFastLiveTitle;

  /// No description provided for @notifFastLiveBody.
  ///
  /// In en, this message translates to:
  /// **'Your eating window opens at {time}'**
  String notifFastLiveBody(String time);

  /// No description provided for @notifFastDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Fast done'**
  String get notifFastDoneTitle;

  /// No description provided for @notifFastDoneBody.
  ///
  /// In en, this message translates to:
  /// **'{n} hours. Your eating window is open.'**
  String notifFastDoneBody(int n);

  /// No description provided for @newExerciseHint.
  ///
  /// In en, this message translates to:
  /// **'Only the name is required. The rest helps, but you can add it later.'**
  String get newExerciseHint;

  /// No description provided for @supportThanksTitle.
  ///
  /// In en, this message translates to:
  /// **'Thanks for being here 🤍'**
  String get supportThanksTitle;

  /// No description provided for @supportThanksBody.
  ///
  /// In en, this message translates to:
  /// **'StrideLift is free and always will be, with no ads and nothing hidden.\n\nIf it helps you train, buying me a coffee makes my day ☕\nAnd if you can\'t, no worries: a star on GitHub does too ⭐'**
  String get supportThanksBody;

  /// No description provided for @perfSetting.
  ///
  /// In en, this message translates to:
  /// **'Performance'**
  String get perfSetting;

  /// No description provided for @perfSheetHint.
  ///
  /// In en, this message translates to:
  /// **'How much of your phone StrideLift uses. You can change each part below.'**
  String get perfSheetHint;

  /// No description provided for @perfLite.
  ///
  /// In en, this message translates to:
  /// **'Faster'**
  String get perfLite;

  /// No description provided for @perfLiteHint.
  ///
  /// In en, this message translates to:
  /// **'No blur and calmer motion. For phones that struggle.'**
  String get perfLiteHint;

  /// No description provided for @perfBalanced.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get perfBalanced;

  /// No description provided for @perfBalancedHint.
  ///
  /// In en, this message translates to:
  /// **'Blur and animations without draining the battery.'**
  String get perfBalancedHint;

  /// No description provided for @perfMax.
  ///
  /// In en, this message translates to:
  /// **'Prettiest'**
  String get perfMax;

  /// No description provided for @perfMaxHint.
  ///
  /// In en, this message translates to:
  /// **'Finer blur and the screen at {hz} Hz. For high-end phones.'**
  String perfMaxHint(int hz);

  /// No description provided for @perfMaxHintNoHz.
  ///
  /// In en, this message translates to:
  /// **'Finer blur everywhere. For high-end phones.'**
  String get perfMaxHintNoHz;

  /// No description provided for @perfCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get perfCustom;

  /// No description provided for @perfTweak.
  ///
  /// In en, this message translates to:
  /// **'Fine-tuning'**
  String get perfTweak;

  /// No description provided for @perfFine.
  ///
  /// In en, this message translates to:
  /// **'Fine blur'**
  String get perfFine;

  /// No description provided for @perfFineHint.
  ///
  /// In en, this message translates to:
  /// **'Softer edges and a sharper backdrop behind sheets'**
  String get perfFineHint;

  /// No description provided for @perfHz.
  ///
  /// In en, this message translates to:
  /// **'Screen at {hz} Hz'**
  String perfHz(int hz);

  /// No description provided for @perfHzHint.
  ///
  /// In en, this message translates to:
  /// **'Everything scrolls smoother, at a little more battery'**
  String get perfHzHint;

  /// No description provided for @lowEndLiteBody.
  ///
  /// In en, this message translates to:
  /// **'Faster mode (no blur, calmer motion) will run smoother on it. You can change it in Settings → General → Performance.'**
  String get lowEndLiteBody;

  /// No description provided for @lowEndLiteOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on Faster'**
  String get lowEndLiteOn;

  /// No description provided for @dayOffHint.
  ///
  /// In en, this message translates to:
  /// **'Your streak and the reminder leave this day alone'**
  String get dayOffHint;

  /// No description provided for @dayOffTrained.
  ///
  /// In en, this message translates to:
  /// **'I trained, just didn\'t log it'**
  String get dayOffTrained;

  /// No description provided for @dayOffSick.
  ///
  /// In en, this message translates to:
  /// **'Illness'**
  String get dayOffSick;

  /// No description provided for @dayOffTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get dayOffTravel;

  /// No description provided for @dayOffInjury.
  ///
  /// In en, this message translates to:
  /// **'Injury'**
  String get dayOffInjury;

  /// No description provided for @dayOffRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get dayOffRest;

  /// No description provided for @altsTitle.
  ///
  /// In en, this message translates to:
  /// **'Backups'**
  String get altsTitle;

  /// No description provided for @altsHint.
  ///
  /// In en, this message translates to:
  /// **'In case the machine is taken'**
  String get altsHint;

  /// No description provided for @altsPickHint.
  ///
  /// In en, this message translates to:
  /// **'Pick up to {count}. If the machine is taken, swap in one tap.'**
  String altsPickHint(int count);

  /// No description provided for @placeDumbbells.
  ///
  /// In en, this message translates to:
  /// **'Dumbbells'**
  String get placeDumbbells;

  /// No description provided for @dumbbellsHint.
  ///
  /// In en, this message translates to:
  /// **'The weight of one dumbbell. Progression and the + and − buttons will only land on these here.'**
  String get dumbbellsHint;

  /// No description provided for @dumbbellOther.
  ///
  /// In en, this message translates to:
  /// **'Another weight'**
  String get dumbbellOther;

  /// No description provided for @tuneTitle.
  ///
  /// In en, this message translates to:
  /// **'Sets today'**
  String get tuneTitle;

  /// No description provided for @tuneHint.
  ///
  /// In en, this message translates to:
  /// **'Tell me how each muscle felt and I\'ll adjust the sets for next time.'**
  String get tuneHint;

  /// No description provided for @tuneLess.
  ///
  /// In en, this message translates to:
  /// **'Too little'**
  String get tuneLess;

  /// No description provided for @tuneRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get tuneRight;

  /// No description provided for @tuneMore.
  ///
  /// In en, this message translates to:
  /// **'Too much'**
  String get tuneMore;

  /// No description provided for @tuneNext.
  ///
  /// In en, this message translates to:
  /// **'Next time: {sets} of {name}'**
  String tuneNext(String sets, String name);

  /// No description provided for @tuneSame.
  ///
  /// In en, this message translates to:
  /// **'Stays the same next time'**
  String get tuneSame;

  /// No description provided for @tuneSetting.
  ///
  /// In en, this message translates to:
  /// **'Tune sets per muscle'**
  String get tuneSetting;

  /// No description provided for @tuneSettingHint.
  ///
  /// In en, this message translates to:
  /// **'After a routine, rate each muscle and the sets adjust'**
  String get tuneSettingHint;

  /// No description provided for @insightLoad.
  ///
  /// In en, this message translates to:
  /// **'{pct} % more sets than your usual week. Watch your recovery.'**
  String insightLoad(int pct);

  /// No description provided for @insightMuscle.
  ///
  /// In en, this message translates to:
  /// **'{muscle}: {days} days untouched.'**
  String insightMuscle(String muscle, int days);

  /// No description provided for @insightPushHeavy.
  ///
  /// In en, this message translates to:
  /// **'You push more than you pull: {a} sets against {b} in four weeks.'**
  String insightPushHeavy(int a, int b);

  /// No description provided for @insightPullHeavy.
  ///
  /// In en, this message translates to:
  /// **'You pull more than you push: {a} sets against {b} in four weeks.'**
  String insightPullHeavy(int a, int b);

  /// No description provided for @insightStronger.
  ///
  /// In en, this message translates to:
  /// **'{name}: {pct} % stronger than last month.'**
  String insightStronger(String name, int pct);

  /// No description provided for @recapPull.
  ///
  /// In en, this message translates to:
  /// **'Keep pulling to see your {month}'**
  String recapPull(String month);

  /// No description provided for @recapRelease.
  ///
  /// In en, this message translates to:
  /// **'Let go'**
  String get recapRelease;

  /// No description provided for @recapHi.
  ///
  /// In en, this message translates to:
  /// **'Hi, {name}'**
  String recapHi(String name);

  /// No description provided for @recapReady.
  ///
  /// In en, this message translates to:
  /// **'Shall we see what you did in {month}?'**
  String recapReady(String month);

  /// No description provided for @recapGo.
  ///
  /// In en, this message translates to:
  /// **'Let\'s go'**
  String get recapGo;

  /// No description provided for @recapEmpty.
  ///
  /// In en, this message translates to:
  /// **'No workouts in {month} yet. Your first one opens this up.'**
  String recapEmpty(String month);

  /// No description provided for @recapClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get recapClose;

  /// No description provided for @recapShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get recapShare;

  /// No description provided for @recapWorkoutsKicker.
  ///
  /// In en, this message translates to:
  /// **'This month you trained'**
  String get recapWorkoutsKicker;

  /// No description provided for @recapWorkouts.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{workout} other{workouts}}'**
  String recapWorkouts(int n);

  /// No description provided for @recapDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{On one day} other{On {n} different days}}'**
  String recapDays(int n);

  /// No description provided for @recapTimeKicker.
  ///
  /// In en, this message translates to:
  /// **'Training time'**
  String get recapTimeKicker;

  /// No description provided for @recapLongest.
  ///
  /// In en, this message translates to:
  /// **'Longest session: {time}, on {date}'**
  String recapLongest(String time, String date);

  /// No description provided for @recapVolumeKicker.
  ///
  /// In en, this message translates to:
  /// **'You moved'**
  String get recapVolumeKicker;

  /// No description provided for @recapCars.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Like lifting a car} other{Like lifting {count} cars}}'**
  String recapCars(int n, String count);

  /// No description provided for @recapTop.
  ///
  /// In en, this message translates to:
  /// **'Most of it: {name}, {volume}'**
  String recapTop(String name, String volume);

  /// No description provided for @recapMuscleKicker.
  ///
  /// In en, this message translates to:
  /// **'Muscle of the month'**
  String get recapMuscleKicker;

  /// No description provided for @recapRecordsKicker.
  ///
  /// In en, this message translates to:
  /// **'New records'**
  String get recapRecordsKicker;

  /// No description provided for @recapNoRecords.
  ///
  /// In en, this message translates to:
  /// **'No records this time, but {n} sets went in the bank.'**
  String recapNoRecords(int n);

  /// No description provided for @recapHabitKicker.
  ///
  /// In en, this message translates to:
  /// **'Your moment'**
  String get recapHabitKicker;

  /// No description provided for @recapHabitStart.
  ///
  /// In en, this message translates to:
  /// **'You usually start at {time}'**
  String recapHabitStart(String time);

  /// No description provided for @recapShareKicker.
  ///
  /// In en, this message translates to:
  /// **'Your month, ready to share'**
  String get recapShareKicker;

  /// No description provided for @recapTickWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get recapTickWorkouts;

  /// No description provided for @recapTickTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get recapTickTime;

  /// No description provided for @recapTickVolume.
  ///
  /// In en, this message translates to:
  /// **'Load'**
  String get recapTickVolume;

  /// No description provided for @recapTickRecords.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get recapTickRecords;

  /// No description provided for @recapAvg.
  ///
  /// In en, this message translates to:
  /// **'{n} min per workout on average'**
  String recapAvg(int n);

  /// No description provided for @recapLiftKicker.
  ///
  /// In en, this message translates to:
  /// **'Exercise of the month'**
  String get recapLiftKicker;

  /// No description provided for @recapBest.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get recapBest;

  /// No description provided for @recapTimes.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get recapTimes;

  /// No description provided for @recapDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get recapDaysLabel;

  /// No description provided for @recapAvgLabel.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get recapAvgLabel;

  /// No description provided for @recapCalendarLine.
  ///
  /// In en, this message translates to:
  /// **'{workouts} workouts on {days} days'**
  String recapCalendarLine(int workouts, int days);

  /// No description provided for @recapFavLabel.
  ///
  /// In en, this message translates to:
  /// **'Your day'**
  String get recapFavLabel;

  /// No description provided for @recapWatermark.
  ///
  /// In en, this message translates to:
  /// **'free gym log'**
  String get recapWatermark;

  /// No description provided for @recapTickSteps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get recapTickSteps;

  /// No description provided for @recapTickFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get recapTickFood;

  /// No description provided for @recapCardioKicker.
  ///
  /// In en, this message translates to:
  /// **'Cardio'**
  String get recapCardioKicker;

  /// No description provided for @recapCardioTime.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min across {n, plural, =1{one workout} other{{n} workouts}}'**
  String recapCardioTime(int minutes, int n);

  /// No description provided for @recapCardioCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{One cardio workout} other{{n} cardio workouts}}'**
  String recapCardioCount(int n);

  /// No description provided for @recapCardioTop.
  ///
  /// In en, this message translates to:
  /// **'Your go-to: {name}'**
  String recapCardioTop(String name);

  /// No description provided for @recapStepsKicker.
  ///
  /// In en, this message translates to:
  /// **'You walked'**
  String get recapStepsKicker;

  /// No description provided for @recapStepsWord.
  ///
  /// In en, this message translates to:
  /// **'steps'**
  String get recapStepsWord;

  /// No description provided for @recapStepsAvg.
  ///
  /// In en, this message translates to:
  /// **'{value} a day on average'**
  String recapStepsAvg(String value);

  /// No description provided for @recapStepsBest.
  ///
  /// In en, this message translates to:
  /// **'Best day: {value}, {date}'**
  String recapStepsBest(String value, String date);

  /// No description provided for @recapFoodKicker.
  ///
  /// In en, this message translates to:
  /// **'On your plate'**
  String get recapFoodKicker;

  /// No description provided for @recapLiftRest.
  ///
  /// In en, this message translates to:
  /// **'Right behind it'**
  String get recapLiftRest;

  /// No description provided for @recapSameAs.
  ///
  /// In en, this message translates to:
  /// **'Same as in {month}'**
  String recapSameAs(String month);

  /// No description provided for @recapMoreThan.
  ///
  /// In en, this message translates to:
  /// **'{value} more than in {month}'**
  String recapMoreThan(String value, String month);

  /// No description provided for @recapLessThan.
  ///
  /// In en, this message translates to:
  /// **'{value} less than in {month}'**
  String recapLessThan(String value, String month);

  /// No description provided for @recapTickMedals.
  ///
  /// In en, this message translates to:
  /// **'Medals'**
  String get recapTickMedals;

  /// No description provided for @recapTickSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get recapTickSleep;

  /// No description provided for @recapMedalsKicker.
  ///
  /// In en, this message translates to:
  /// **'Medals you won'**
  String get recapMedalsKicker;

  /// No description provided for @recapMedalsMore.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{And one more} other{And {n} more}}'**
  String recapMedalsMore(int n);

  /// No description provided for @recapSleepKicker.
  ///
  /// In en, this message translates to:
  /// **'You slept'**
  String get recapSleepKicker;

  /// No description provided for @recapSleepAvg.
  ///
  /// In en, this message translates to:
  /// **'a night on average'**
  String get recapSleepAvg;

  /// No description provided for @recapSleepBest.
  ///
  /// In en, this message translates to:
  /// **'Best night: {value}, {date}'**
  String recapSleepBest(String value, String date);

  /// No description provided for @recapCardSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get recapCardSummary;

  /// No description provided for @recapCardCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get recapCardCalendar;

  /// No description provided for @recapCardLift.
  ///
  /// In en, this message translates to:
  /// **'Exercise'**
  String get recapCardLift;

  /// No description provided for @recapPeakKicker.
  ///
  /// In en, this message translates to:
  /// **'Your toughest session'**
  String get recapPeakKicker;

  /// No description provided for @recapTickPeak.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get recapTickPeak;

  /// No description provided for @recapFreshKicker.
  ///
  /// In en, this message translates to:
  /// **'First time this month'**
  String get recapFreshKicker;

  /// No description provided for @recapFresh.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{new exercise} other{new exercises}}'**
  String recapFresh(int n);

  /// No description provided for @recapTickFresh.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get recapTickFresh;

  /// No description provided for @recapYearWorkoutsKicker.
  ///
  /// In en, this message translates to:
  /// **'This year you trained'**
  String get recapYearWorkoutsKicker;

  /// No description provided for @recapYearMuscleKicker.
  ///
  /// In en, this message translates to:
  /// **'Muscle of the year'**
  String get recapYearMuscleKicker;

  /// No description provided for @recapYearShareKicker.
  ///
  /// In en, this message translates to:
  /// **'Your year, ready to share'**
  String get recapYearShareKicker;

  /// No description provided for @recapYearLiftKicker.
  ///
  /// In en, this message translates to:
  /// **'Exercise of the year'**
  String get recapYearLiftKicker;

  /// No description provided for @recapYearFreshKicker.
  ///
  /// In en, this message translates to:
  /// **'First time this year'**
  String get recapYearFreshKicker;

  /// No description provided for @recapYearFoodStarKicker.
  ///
  /// In en, this message translates to:
  /// **'Your food of the year'**
  String get recapYearFoodStarKicker;

  /// No description provided for @recapBestMonth.
  ///
  /// In en, this message translates to:
  /// **'Best month: {month}, with {n, plural, =1{1 workout} other{{n} workouts}}'**
  String recapBestMonth(String month, int n);

  /// No description provided for @recapStreak.
  ///
  /// In en, this message translates to:
  /// **'{n} days in a row, your longest streak'**
  String recapStreak(int n);

  /// No description provided for @recapYearAgo.
  ///
  /// In en, this message translates to:
  /// **'A year ago: {n, plural, =1{1 workout} other{{n} workouts}}'**
  String recapYearAgo(int n);

  /// No description provided for @recapForgot.
  ///
  /// In en, this message translates to:
  /// **'Left out this month: {muscle}'**
  String recapForgot(String muscle);

  /// No description provided for @recapFoodProtein.
  ///
  /// In en, this message translates to:
  /// **'protein a day · goal {goal} g'**
  String recapFoodProtein(int goal);

  /// No description provided for @recapFoodStarDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{On your plate 1 day} other{On your plate {n} days}}'**
  String recapFoodStarDays(int n);

  /// No description provided for @recapFoodProteinLabel.
  ///
  /// In en, this message translates to:
  /// **'Protein · g/day'**
  String get recapFoodProteinLabel;

  /// No description provided for @recapFoodGoalDays.
  ///
  /// In en, this message translates to:
  /// **'Goal met'**
  String get recapFoodGoalDays;

  /// No description provided for @recapFoodWaterLabel.
  ///
  /// In en, this message translates to:
  /// **'Water/day'**
  String get recapFoodWaterLabel;

  /// No description provided for @recapFoodTimes.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 day} other{{n} days}}'**
  String recapFoodTimes(int n);

  /// No description provided for @recapFoodStarKicker.
  ///
  /// In en, this message translates to:
  /// **'Your food of the month'**
  String get recapFoodStarKicker;

  /// No description provided for @onbSpeedTitle.
  ///
  /// In en, this message translates to:
  /// **'Make it run smooth'**
  String get onbSpeedTitle;

  /// No description provided for @onbSpeedWhy.
  ///
  /// In en, this message translates to:
  /// **'Your phone seems to be working hard. Turn these off and everything will flow better: try them and watch the preview.'**
  String get onbSpeedWhy;

  /// No description provided for @onbSpeedMotion.
  ///
  /// In en, this message translates to:
  /// **'Animations'**
  String get onbSpeedMotion;

  /// No description provided for @onbSpeedBlurHint.
  ///
  /// In en, this message translates to:
  /// **'Frosted glass behind sheets and bars'**
  String get onbSpeedBlurHint;

  /// No description provided for @onbSpeedMotionHint.
  ///
  /// In en, this message translates to:
  /// **'Screens and sheets that slide in'**
  String get onbSpeedMotionHint;

  /// No description provided for @onbSpeedLater.
  ///
  /// In en, this message translates to:
  /// **'You can change it anytime in Settings › General › Performance.'**
  String get onbSpeedLater;

  /// No description provided for @notifSoundSetting.
  ///
  /// In en, this message translates to:
  /// **'Notification sounds'**
  String get notifSoundSetting;

  /// No description provided for @notifSoundRowHint.
  ///
  /// In en, this message translates to:
  /// **'How each kind of reminder sounds'**
  String get notifSoundRowHint;

  /// No description provided for @notifSoundHint.
  ///
  /// In en, this message translates to:
  /// **'Pick a sound for each kind of reminder. From phone opens your phone sounds, and on most phones you can add your own song there.'**
  String get notifSoundHint;

  /// No description provided for @notifSoundTrain.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get notifSoundTrain;

  /// No description provided for @notifSoundFood.
  ///
  /// In en, this message translates to:
  /// **'Food, supplements and fasting'**
  String get notifSoundFood;

  /// No description provided for @notifSoundOther.
  ///
  /// In en, this message translates to:
  /// **'Photos and measurements'**
  String get notifSoundOther;

  /// No description provided for @notifSoundNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get notifSoundNormal;

  /// No description provided for @notifSoundPhone.
  ///
  /// In en, this message translates to:
  /// **'From phone'**
  String get notifSoundPhone;

  /// No description provided for @notifSoundSilent.
  ///
  /// In en, this message translates to:
  /// **'Silent'**
  String get notifSoundSilent;

  /// No description provided for @notifSoundPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'Tap one to hear it. It saves right away.'**
  String get notifSoundPhoneHint;

  /// No description provided for @notifSoundMore.
  ///
  /// In en, this message translates to:
  /// **'Another file…'**
  String get notifSoundMore;

  /// No description provided for @notifSoundChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get notifSoundChange;

  /// No description provided for @workoutNoteAdd.
  ///
  /// In en, this message translates to:
  /// **'Pinned note: seat, grip, machine…'**
  String get workoutNoteAdd;

  /// No description provided for @autoProgressSetting.
  ///
  /// In en, this message translates to:
  /// **'Auto progression'**
  String get autoProgressSetting;

  /// No description provided for @autoProgressRowHint.
  ///
  /// In en, this message translates to:
  /// **'What it suggests for next time'**
  String get autoProgressRowHint;

  /// No description provided for @autoProgressOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get autoProgressOff;

  /// No description provided for @autoProgressWeight.
  ///
  /// In en, this message translates to:
  /// **'Add weight'**
  String get autoProgressWeight;

  /// No description provided for @autoProgressReps.
  ///
  /// In en, this message translates to:
  /// **'Add reps'**
  String get autoProgressReps;

  /// No description provided for @autoProgressHint.
  ///
  /// In en, this message translates to:
  /// **'When you start a workout, StrideLift fills in the next step for each exercise. With Add reps you add one rep per set up to 12, then the weight goes up and you start again at 8. You can still tune each exercise on its page.'**
  String get autoProgressHint;

  /// No description provided for @noteFolders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get noteFolders;

  /// No description provided for @noteFolderNew.
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get noteFolderNew;

  /// No description provided for @noteFolderEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit folder'**
  String get noteFolderEdit;

  /// No description provided for @noteFolderName.
  ///
  /// In en, this message translates to:
  /// **'Folder name'**
  String get noteFolderName;

  /// No description provided for @noteFolderLabel.
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get noteFolderLabel;

  /// No description provided for @noteFolderNone.
  ///
  /// In en, this message translates to:
  /// **'No folder'**
  String get noteFolderNone;

  /// No description provided for @noteFolderDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete the folder?'**
  String get noteFolderDelete;

  /// No description provided for @noteFolderDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Notes are kept: they just leave the folder.'**
  String get noteFolderDeleteBody;

  /// No description provided for @foodArchivedToast.
  ///
  /// In en, this message translates to:
  /// **'Food archived'**
  String get foodArchivedToast;

  /// No description provided for @planArchivedToast.
  ///
  /// In en, this message translates to:
  /// **'Plan archived'**
  String get planArchivedToast;

  /// No description provided for @suppArchivedToast.
  ///
  /// In en, this message translates to:
  /// **'Supplement archived'**
  String get suppArchivedToast;

  /// No description provided for @voiceSetting.
  ///
  /// In en, this message translates to:
  /// **'Workout voice'**
  String get voiceSetting;

  /// No description provided for @voiceSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Says your next set and counts down the end of the rest, with the phone voice'**
  String get voiceSettingHint;

  /// No description provided for @voiceHello.
  ///
  /// In en, this message translates to:
  /// **'Voice on'**
  String get voiceHello;

  /// No description provided for @voiceRest.
  ///
  /// In en, this message translates to:
  /// **'Rest {time}.'**
  String voiceRest(String time);

  /// No description provided for @voiceNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {name}, {load}.'**
  String voiceNext(String name, String load);

  /// No description provided for @voiceLoad.
  ///
  /// In en, this message translates to:
  /// **'{reps} reps at {weight}'**
  String voiceLoad(int reps, String weight);

  /// No description provided for @voiceReps.
  ///
  /// In en, this message translates to:
  /// **'{reps} reps'**
  String voiceReps(int reps);

  /// No description provided for @voiceGo.
  ///
  /// In en, this message translates to:
  /// **'Let\'s go!'**
  String get voiceGo;

  /// No description provided for @deloadSetting.
  ///
  /// In en, this message translates to:
  /// **'Deload week'**
  String get deloadSetting;

  /// No description provided for @deloadOff.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get deloadOff;

  /// No description provided for @deloadEvery.
  ///
  /// In en, this message translates to:
  /// **'Every {weeks} weeks'**
  String deloadEvery(int weeks);

  /// No description provided for @deloadHint.
  ///
  /// In en, this message translates to:
  /// **'Every few weeks, an easier one to recover: half the sets and 10 % less weight. That week does not count for progression.'**
  String get deloadHint;

  /// No description provided for @deloadRowHint.
  ///
  /// In en, this message translates to:
  /// **'An easy week every few weeks'**
  String get deloadRowHint;

  /// No description provided for @deloadNow.
  ///
  /// In en, this message translates to:
  /// **'Deload week'**
  String get deloadNow;

  /// No description provided for @deloadNowHint.
  ///
  /// In en, this message translates to:
  /// **'Today, half the sets and 10 % less weight'**
  String get deloadNowHint;

  /// No description provided for @deloadIn.
  ///
  /// In en, this message translates to:
  /// **'{weeks, plural, =0{This week} =1{Next week} other{In {weeks} weeks}}'**
  String deloadIn(int weeks);

  /// No description provided for @deloadSkip.
  ///
  /// In en, this message translates to:
  /// **'Train as usual'**
  String get deloadSkip;

  /// No description provided for @voiceSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'How the voice works'**
  String get voiceSheetTitle;

  /// No description provided for @voicePointRest.
  ///
  /// In en, this message translates to:
  /// **'When you tick a set, it tells you the rest time and what comes next.'**
  String get voicePointRest;

  /// No description provided for @voicePointCount.
  ///
  /// In en, this message translates to:
  /// **'It counts 3, 2, 1 at the end of the rest and calls you back.'**
  String get voicePointCount;

  /// No description provided for @voicePointPhone.
  ///
  /// In en, this message translates to:
  /// **'It uses your phone\'s voice and plays over your music.'**
  String get voicePointPhone;

  /// No description provided for @voiceTry.
  ///
  /// In en, this message translates to:
  /// **'Try the voice'**
  String get voiceTry;

  /// No description provided for @voiceNoEngine.
  ///
  /// In en, this message translates to:
  /// **'Your phone has no voice engine turned on.'**
  String get voiceNoEngine;

  /// No description provided for @voiceNoLang.
  ///
  /// In en, this message translates to:
  /// **'Your language\'s voice is missing. Download it in your phone\'s voice settings.'**
  String get voiceNoLang;

  /// No description provided for @voiceOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Voice settings'**
  String get voiceOpenSettings;

  /// No description provided for @voiceMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute} other{{count} minutes}}'**
  String voiceMinutes(int count);

  /// No description provided for @voiceSeconds.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 second} other{{count} seconds}}'**
  String voiceSeconds(int count);

  /// No description provided for @voiceAnd.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get voiceAnd;

  /// No description provided for @repRecordsTitle.
  ///
  /// In en, this message translates to:
  /// **'Best weight by reps'**
  String get repRecordsTitle;

  /// No description provided for @suppUnitCapsule.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{capsule} other{capsules}}'**
  String suppUnitCapsule(int n);

  /// No description provided for @suppUnitPill.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{pill} other{pills}}'**
  String suppUnitPill(int n);

  /// No description provided for @suppUnitScoop.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{scoop} other{scoops}}'**
  String suppUnitScoop(int n);

  /// No description provided for @suppUnitDrop.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{drop} other{drops}}'**
  String suppUnitDrop(int n);

  /// No description provided for @suppUnitServing.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{serving} other{servings}}'**
  String suppUnitServing(int n);

  /// No description provided for @suppUnitIu.
  ///
  /// In en, this message translates to:
  /// **'IU'**
  String get suppUnitIu;

  /// No description provided for @suppLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get suppLeft;

  /// No description provided for @suppLeftHint.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get suppLeftHint;

  /// No description provided for @suppLeftFor.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Left for 1 day} other{Left for {n} days}}'**
  String suppLeftFor(int n);

  /// No description provided for @suppForDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 day} other{{n} days}}'**
  String suppForDays(int n);

  /// No description provided for @suppRanOut.
  ///
  /// In en, this message translates to:
  /// **'Ran out'**
  String get suppRanOut;

  /// No description provided for @lightSession.
  ///
  /// In en, this message translates to:
  /// **'Easy workout'**
  String get lightSession;

  /// No description provided for @lightSessionHint.
  ///
  /// In en, this message translates to:
  /// **'Saved in your history and stats, but it won\'t change your next targets.'**
  String get lightSessionHint;

  /// No description provided for @lightSessionNote.
  ///
  /// In en, this message translates to:
  /// **'Doesn\'t count for progression'**
  String get lightSessionNote;

  /// No description provided for @lightSessionOff.
  ///
  /// In en, this message translates to:
  /// **'Turn off'**
  String get lightSessionOff;

  /// No description provided for @eachSideRepsHint.
  ///
  /// In en, this message translates to:
  /// **'Log the left and right reps separately. Progression follows the weaker side.'**
  String get eachSideRepsHint;

  /// No description provided for @repsLeftCol.
  ///
  /// In en, this message translates to:
  /// **'REPS L'**
  String get repsLeftCol;

  /// No description provided for @repsRightCol.
  ///
  /// In en, this message translates to:
  /// **'REPS R'**
  String get repsRightCol;

  /// No description provided for @repsLeftTitle.
  ///
  /// In en, this message translates to:
  /// **'LEFT REPS'**
  String get repsLeftTitle;

  /// No description provided for @repsRightTitle.
  ///
  /// In en, this message translates to:
  /// **'RIGHT REPS'**
  String get repsRightTitle;

  /// No description provided for @sidesReps.
  ///
  /// In en, this message translates to:
  /// **'L{l} R{r}'**
  String sidesReps(int l, int r);

  /// No description provided for @progSchemeTitle.
  ///
  /// In en, this message translates to:
  /// **'Weight progression'**
  String get progSchemeTitle;

  /// No description provided for @groupMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move group up'**
  String get groupMoveUp;

  /// No description provided for @groupMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move group down'**
  String get groupMoveDown;

  /// No description provided for @mealAiRow.
  ///
  /// In en, this message translates to:
  /// **'Get numbers from an AI app'**
  String get mealAiRow;

  /// No description provided for @mealAiRowHint.
  ///
  /// In en, this message translates to:
  /// **'Copy a request, paste the answer'**
  String get mealAiRowHint;

  /// No description provided for @mealAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Meals with AI'**
  String get mealAiTitle;

  /// No description provided for @mealAiSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Works with any chatbot. The app itself never contacts one.'**
  String get mealAiSubtitle;

  /// No description provided for @mealAiStepAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get mealAiStepAsk;

  /// No description provided for @mealAiStepPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get mealAiStepPaste;

  /// No description provided for @mealAiWholeDay.
  ///
  /// In en, this message translates to:
  /// **'Whole day'**
  String get mealAiWholeDay;

  /// No description provided for @mealAiTarget.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get mealAiTarget;

  /// No description provided for @mealAiLeft.
  ///
  /// In en, this message translates to:
  /// **'You have {kcal} and {protein} g of protein left today'**
  String mealAiLeft(String kcal, int protein);

  /// No description provided for @mealAiStyle.
  ///
  /// In en, this message translates to:
  /// **'Your taste'**
  String get mealAiStyle;

  /// No description provided for @mealAiTagProtein.
  ///
  /// In en, this message translates to:
  /// **'High protein'**
  String get mealAiTagProtein;

  /// No description provided for @mealAiTagVeggie.
  ///
  /// In en, this message translates to:
  /// **'Vegetarian'**
  String get mealAiTagVeggie;

  /// No description provided for @mealAiTagVegan.
  ///
  /// In en, this message translates to:
  /// **'Vegan'**
  String get mealAiTagVegan;

  /// No description provided for @mealAiTagNoGluten.
  ///
  /// In en, this message translates to:
  /// **'Gluten free'**
  String get mealAiTagNoGluten;

  /// No description provided for @mealAiTagNoLactose.
  ///
  /// In en, this message translates to:
  /// **'Lactose free'**
  String get mealAiTagNoLactose;

  /// No description provided for @mealAiTagQuick.
  ///
  /// In en, this message translates to:
  /// **'Quick'**
  String get mealAiTagQuick;

  /// No description provided for @mealAiTagNoCook.
  ///
  /// In en, this message translates to:
  /// **'No cooking'**
  String get mealAiTagNoCook;

  /// No description provided for @mealAiTagCheap.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get mealAiTagCheap;

  /// No description provided for @mealAiNotesHint.
  ///
  /// In en, this message translates to:
  /// **'I have at home… I don’t like… allergies…'**
  String get mealAiNotesHint;

  /// No description provided for @mealAiOptions.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get mealAiOptions;

  /// No description provided for @mealAiCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy request'**
  String get mealAiCopy;

  /// No description provided for @mealAiCopied.
  ///
  /// In en, this message translates to:
  /// **'Request copied'**
  String get mealAiCopied;

  /// No description provided for @mealAiCopiedHint.
  ///
  /// In en, this message translates to:
  /// **'Paste it into your AI and come back here with the answer'**
  String get mealAiCopiedHint;

  /// No description provided for @mealAiShowText.
  ///
  /// In en, this message translates to:
  /// **'See the request'**
  String get mealAiShowText;

  /// No description provided for @mealAiHideText.
  ///
  /// In en, this message translates to:
  /// **'Hide the request'**
  String get mealAiHideText;

  /// No description provided for @mealAiPasteHint.
  ///
  /// In en, this message translates to:
  /// **'Paste the AI’s answer here'**
  String get mealAiPasteHint;

  /// No description provided for @mealAiReview.
  ///
  /// In en, this message translates to:
  /// **'Review answer'**
  String get mealAiReview;

  /// No description provided for @mealAiUnreadable.
  ///
  /// In en, this message translates to:
  /// **'I couldn’t find any food in that text'**
  String get mealAiUnreadable;

  /// No description provided for @mealAiUnreadableHint.
  ///
  /// In en, this message translates to:
  /// **'Ask the AI to send only the JSON, in one code block, with the format of the request.'**
  String get mealAiUnreadableHint;

  /// No description provided for @mealAiCopyFix.
  ///
  /// In en, this message translates to:
  /// **'Copy that sentence'**
  String get mealAiCopyFix;

  /// No description provided for @mealAiOption.
  ///
  /// In en, this message translates to:
  /// **'Option {n}'**
  String mealAiOption(int n);

  /// No description provided for @mealAiAddTo.
  ///
  /// In en, this message translates to:
  /// **'Add to {meal}'**
  String mealAiAddTo(String meal);

  /// No description provided for @mealAiAddDay.
  ///
  /// In en, this message translates to:
  /// **'Add to today'**
  String get mealAiAddDay;

  /// No description provided for @mealAiAddPick.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get mealAiAddPick;

  /// No description provided for @mealAiAdded.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 food added} other{{n} foods added}}'**
  String mealAiAdded(int n);

  /// No description provided for @mealAiSaveRecipe.
  ///
  /// In en, this message translates to:
  /// **'Save as a recipe'**
  String get mealAiSaveRecipe;

  /// No description provided for @mealAiSavePlan.
  ///
  /// In en, this message translates to:
  /// **'Save as a plan'**
  String get mealAiSavePlan;

  /// No description provided for @mealAiRecipeSaved.
  ///
  /// In en, this message translates to:
  /// **'Recipe saved'**
  String get mealAiRecipeSaved;

  /// No description provided for @mealAiPlanSaved.
  ///
  /// In en, this message translates to:
  /// **'Plan saved'**
  String get mealAiPlanSaved;

  /// No description provided for @mealAiFlagEstimated.
  ///
  /// In en, this message translates to:
  /// **'Estimated by the AI'**
  String get mealAiFlagEstimated;

  /// No description provided for @mealAiFlagAdjusted.
  ///
  /// In en, this message translates to:
  /// **'Calories fixed to match the macros'**
  String get mealAiFlagAdjusted;

  /// No description provided for @mealAiFlagDoubtful.
  ///
  /// In en, this message translates to:
  /// **'Doesn’t add up, check it'**
  String get mealAiFlagDoubtful;

  /// No description provided for @mealAiFlagNoValues.
  ///
  /// In en, this message translates to:
  /// **'No nutrition values'**
  String get mealAiFlagNoValues;

  /// No description provided for @mealAiFlagNoAmount.
  ///
  /// In en, this message translates to:
  /// **'No amount given'**
  String get mealAiFlagNoAmount;

  /// No description provided for @mealAiTruncated.
  ///
  /// In en, this message translates to:
  /// **'The answer looks cut off. I kept the complete foods.'**
  String get mealAiTruncated;

  /// No description provided for @mealAiAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get mealAiAmount;

  /// No description provided for @mealAiTargetLine.
  ///
  /// In en, this message translates to:
  /// **'Target {kcal}'**
  String mealAiTargetLine(String kcal);

  /// No description provided for @mealAiNothingChosen.
  ///
  /// In en, this message translates to:
  /// **'Turn on at least one food'**
  String get mealAiNothingChosen;

  /// No description provided for @cholesterolLabel.
  ///
  /// In en, this message translates to:
  /// **'Cholesterol'**
  String get cholesterolLabel;

  /// No description provided for @mealAiFlagMatched.
  ///
  /// In en, this message translates to:
  /// **'Same as a food you saved'**
  String get mealAiFlagMatched;

  /// No description provided for @mealAiNotSame.
  ///
  /// In en, this message translates to:
  /// **'Not the same'**
  String get mealAiNotSame;

  /// No description provided for @homeOrderRow.
  ///
  /// In en, this message translates to:
  /// **'Order of sections'**
  String get homeOrderRow;

  /// No description provided for @homeOrderHint.
  ///
  /// In en, this message translates to:
  /// **'Hold and drag to change the order of Home.'**
  String get homeOrderHint;

  /// No description provided for @homeOrderFolders.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get homeOrderFolders;

  /// No description provided for @equipNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get equipNew;

  /// No description provided for @equipNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New equipment'**
  String get equipNewTitle;

  /// No description provided for @equipNewHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Weight belt'**
  String get equipNewHint;

  /// No description provided for @homeOrderWeekdays.
  ///
  /// In en, this message translates to:
  /// **'Week checks'**
  String get homeOrderWeekdays;

  /// No description provided for @repsMaxTitle.
  ///
  /// In en, this message translates to:
  /// **'Reps up to'**
  String get repsMaxTitle;

  /// No description provided for @repsRangeHint.
  ///
  /// In en, this message translates to:
  /// **'Long press the reps to set a range like 8-12.'**
  String get repsRangeHint;

  /// No description provided for @repsRangeClear.
  ///
  /// In en, this message translates to:
  /// **'Remove range'**
  String get repsRangeClear;

  /// No description provided for @noteLinksLabel.
  ///
  /// In en, this message translates to:
  /// **'LINKS'**
  String get noteLinksLabel;

  /// No description provided for @noteLinkAdd.
  ///
  /// In en, this message translates to:
  /// **'Add link'**
  String get noteLinkAdd;

  /// No description provided for @noteLinkEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit link'**
  String get noteLinkEdit;

  /// No description provided for @noteLinkNameHint.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get noteLinkNameHint;

  /// No description provided for @noteLinkUrlHint.
  ///
  /// In en, this message translates to:
  /// **'Web address'**
  String get noteLinkUrlHint;

  /// No description provided for @noteLinkInvalid.
  ///
  /// In en, this message translates to:
  /// **'That address doesn\'t look right'**
  String get noteLinkInvalid;

  /// No description provided for @changeRest.
  ///
  /// In en, this message translates to:
  /// **'Rest between exercises'**
  String get changeRest;

  /// No description provided for @changeRestHint.
  ///
  /// In en, this message translates to:
  /// **'After the last set, before the next exercise'**
  String get changeRestHint;

  /// No description provided for @notifSuppTake.
  ///
  /// In en, this message translates to:
  /// **'Taken'**
  String get notifSuppTake;

  /// No description provided for @sideRest.
  ///
  /// In en, this message translates to:
  /// **'Rest between sides'**
  String get sideRest;

  /// No description provided for @sideRestHint.
  ///
  /// In en, this message translates to:
  /// **'Per-side exercises: the first ✓ ends one side'**
  String get sideRestHint;

  /// No description provided for @gfxCompat.
  ///
  /// In en, this message translates to:
  /// **'Compatible graphics'**
  String get gfxCompat;

  /// No description provided for @gfxCompatHint.
  ///
  /// In en, this message translates to:
  /// **'For phones where letters look broken. Blur stays, a few effects get simpler'**
  String get gfxCompatHint;

  /// No description provided for @gfxRestartTitle.
  ///
  /// In en, this message translates to:
  /// **'Restart StrideLift?'**
  String get gfxRestartTitle;

  /// No description provided for @gfxRestartBody.
  ///
  /// In en, this message translates to:
  /// **'It closes and opens again to change how it draws the screen. Nothing you saved is lost.'**
  String get gfxRestartBody;

  /// No description provided for @gfxRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get gfxRestart;

  /// No description provided for @webSynced.
  ///
  /// In en, this message translates to:
  /// **'Updated with changes from another device'**
  String get webSynced;

  /// No description provided for @webSyncedPhone.
  ///
  /// In en, this message translates to:
  /// **'Your phone\'s changes are in'**
  String get webSyncedPhone;

  /// No description provided for @webWelcomeBlurb.
  ///
  /// In en, this message translates to:
  /// **'Everything stays on your own server. No account, no cloud, nothing to pay.'**
  String get webWelcomeBlurb;

  /// No description provided for @webOwnServer.
  ///
  /// In en, this message translates to:
  /// **'Your server, your rules'**
  String get webOwnServer;

  /// No description provided for @webOwnServerWhy.
  ///
  /// In en, this message translates to:
  /// **'No accounts and no third-party cloud. Your data lives where you run it.'**
  String get webOwnServerWhy;

  /// No description provided for @webServerSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved on your server'**
  String get webServerSaved;

  /// No description provided for @webServerOffline.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach your server'**
  String get webServerOffline;

  /// No description provided for @webServerLocal.
  ///
  /// In en, this message translates to:
  /// **'Saved in this browser'**
  String get webServerLocal;

  /// No description provided for @webServerTitle.
  ///
  /// In en, this message translates to:
  /// **'Your server'**
  String get webServerTitle;

  /// No description provided for @webPhoneLast.
  ///
  /// In en, this message translates to:
  /// **'Last copy from your phone: {date}'**
  String webPhoneLast(String date);

  /// No description provided for @webPhoneNone.
  ///
  /// In en, this message translates to:
  /// **'No copy from your phone yet'**
  String get webPhoneNone;

  /// No description provided for @webPhoneScan.
  ///
  /// In en, this message translates to:
  /// **'Get from phone'**
  String get webPhoneScan;

  /// No description provided for @webPhoneExport.
  ///
  /// In en, this message translates to:
  /// **'Send to phone'**
  String get webPhoneExport;

  /// No description provided for @webPhoneExportDone.
  ///
  /// In en, this message translates to:
  /// **'Left in the shared folder. Your phone brings it in when it syncs'**
  String get webPhoneExportDone;

  /// No description provided for @webPhoneImported.
  ///
  /// In en, this message translates to:
  /// **'Your phone\'s changes are in'**
  String get webPhoneImported;

  /// No description provided for @webPhoneNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing new from your phone'**
  String get webPhoneNothing;

  /// No description provided for @webPhoneHow.
  ///
  /// In en, this message translates to:
  /// **'Turn on automatic backups on your phone into a folder you sync with Syncthing. The server and the phone bring in each other\'s changes on their own, and merging never deletes anything.'**
  String get webPhoneHow;

  /// No description provided for @webPhoneGuide.
  ///
  /// In en, this message translates to:
  /// **'How to set it up'**
  String get webPhoneGuide;

  /// No description provided for @webSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get webSignOut;

  /// No description provided for @wearSyncTitle.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get wearSyncTitle;

  /// No description provided for @wearSyncNever.
  ///
  /// In en, this message translates to:
  /// **'Not synced yet'**
  String get wearSyncNever;

  /// No description provided for @wearSyncLast.
  ///
  /// In en, this message translates to:
  /// **'Synced {when}'**
  String wearSyncLast(String when);

  /// No description provided for @wearSyncWaiting.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 workout waiting to go to the phone} other{{n} workouts waiting to go to the phone}}'**
  String wearSyncWaiting(int n);

  /// No description provided for @wearSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get wearSyncNow;

  /// No description provided for @wearSyncHow.
  ///
  /// In en, this message translates to:
  /// **'On your phone, turn on Settings › Wear OS watch and open StrideLift on both.'**
  String get wearSyncHow;

  /// No description provided for @routinesOrder.
  ///
  /// In en, this message translates to:
  /// **'Reorder routines'**
  String get routinesOrder;

  /// No description provided for @routinesOrderHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to change the order they show in.'**
  String get routinesOrderHint;

  /// No description provided for @webPhoneOff.
  ///
  /// In en, this message translates to:
  /// **'Phone sync is off on this server'**
  String get webPhoneOff;

  /// No description provided for @toolGroupBody.
  ///
  /// In en, this message translates to:
  /// **'Body'**
  String get toolGroupBody;

  /// No description provided for @toolNameProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get toolNameProtein;

  /// No description provided for @toolTitleProtein.
  ///
  /// In en, this message translates to:
  /// **'Daily protein'**
  String get toolTitleProtein;

  /// No description provided for @toolDescProtein.
  ///
  /// In en, this message translates to:
  /// **'How much protein a day'**
  String get toolDescProtein;

  /// No description provided for @toolHintProtein.
  ///
  /// In en, this message translates to:
  /// **'Grams a day, spread over your meals'**
  String get toolHintProtein;

  /// No description provided for @proteinGoalLabel.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get proteinGoalLabel;

  /// No description provided for @proteinExplain.
  ///
  /// In en, this message translates to:
  /// **'Based on the range most studies agree on for people who train: more when you are losing weight, to keep your muscle. Going over it is safe, it just adds little.'**
  String get proteinExplain;

  /// No description provided for @toolNameWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get toolNameWater;

  /// No description provided for @toolTitleWater.
  ///
  /// In en, this message translates to:
  /// **'Daily water'**
  String get toolTitleWater;

  /// No description provided for @toolDescWater.
  ///
  /// In en, this message translates to:
  /// **'How much to drink a day'**
  String get toolDescWater;

  /// No description provided for @toolHintWater.
  ///
  /// In en, this message translates to:
  /// **'Litres a day, food included'**
  String get toolHintWater;

  /// No description provided for @waterTrainingLabel.
  ///
  /// In en, this message translates to:
  /// **'Training a day'**
  String get waterTrainingLabel;

  /// No description provided for @waterExplain.
  ///
  /// In en, this message translates to:
  /// **'About 35 ml per kilo of body weight, plus some extra for each minute you train. Drink more on hot days.'**
  String get waterExplain;

  /// No description provided for @autoBackupSync.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get autoBackupSync;

  /// No description provided for @autoBackupMerged.
  ///
  /// In en, this message translates to:
  /// **'Changes from your other devices are in'**
  String get autoBackupMerged;

  /// No description provided for @autoBackupShareHint.
  ///
  /// In en, this message translates to:
  /// **'Share this folder with Syncthing and each device brings in what the others leave here.'**
  String get autoBackupShareHint;

  /// No description provided for @autoBackupKeepSync.
  ///
  /// In en, this message translates to:
  /// **'Keep devices in sync'**
  String get autoBackupKeepSync;

  /// No description provided for @autoBackupKeepSyncHint.
  ///
  /// In en, this message translates to:
  /// **'Saves after each change and checks the folder every few minutes'**
  String get autoBackupKeepSyncHint;

  /// No description provided for @webPhoneFolder.
  ///
  /// In en, this message translates to:
  /// **'Shared folder'**
  String get webPhoneFolder;

  /// No description provided for @webPhoneFolderHow.
  ///
  /// In en, this message translates to:
  /// **'Chosen when you install the server. To change it, set GYMMANE_SYNC in the server\'s .env file and restart it.'**
  String get webPhoneFolderHow;

  /// No description provided for @webPhoneOffHow.
  ///
  /// In en, this message translates to:
  /// **'To turn it on, remove GYMMANE_SYNC=off from the server\'s .env file and restart it.'**
  String get webPhoneOffHow;

  /// No description provided for @webPhoneDevices.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{No phone has synced yet} =1{1 phone synced} other{{n} phones synced}}'**
  String webPhoneDevices(int n);

  /// No description provided for @webPhoneError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read the folder: {error}'**
  String webPhoneError(String error);

  /// No description provided for @duplicateExercise.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get duplicateExercise;

  /// No description provided for @exerciseCopyName.
  ///
  /// In en, this message translates to:
  /// **'{name} (copy)'**
  String exerciseCopyName(String name);

  /// No description provided for @foodAiRow.
  ///
  /// In en, this message translates to:
  /// **'Fill in with an AI'**
  String get foodAiRow;

  /// No description provided for @foodAiRowHint.
  ///
  /// In en, this message translates to:
  /// **'From a label, a screenshot or a link'**
  String get foodAiRowHint;

  /// No description provided for @foodAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Food with AI'**
  String get foodAiTitle;

  /// No description provided for @foodAiHow.
  ///
  /// In en, this message translates to:
  /// **'Copy the request and paste it into any chatbot together with a photo of the nutrition label, a screenshot of the product or a link to it. Then paste its answer here.'**
  String get foodAiHow;

  /// No description provided for @foodAiCheck.
  ///
  /// In en, this message translates to:
  /// **'The form fills itself in. Check the values against the label before saving.'**
  String get foodAiCheck;

  /// No description provided for @foodAiFill.
  ///
  /// In en, this message translates to:
  /// **'Fill in the food'**
  String get foodAiFill;

  /// No description provided for @foodAiFilled.
  ///
  /// In en, this message translates to:
  /// **'Food filled in'**
  String get foodAiFilled;

  /// No description provided for @foodAiFilledHint.
  ///
  /// In en, this message translates to:
  /// **'Check the values before saving'**
  String get foodAiFilledHint;

  /// No description provided for @fastAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a past fast'**
  String get fastAdd;

  /// No description provided for @fastAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a fast'**
  String get fastAddTitle;

  /// No description provided for @fastEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit fast'**
  String get fastEditTitle;

  /// No description provided for @fastStartRow.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get fastStartRow;

  /// No description provided for @fastEndRow.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get fastEndRow;

  /// No description provided for @fastEndedAt.
  ///
  /// In en, this message translates to:
  /// **'When did you end it?'**
  String get fastEndedAt;

  /// No description provided for @fastLasted.
  ///
  /// In en, this message translates to:
  /// **'Lasted {time}'**
  String fastLasted(String time);

  /// No description provided for @fastErrFuture.
  ///
  /// In en, this message translates to:
  /// **'The end can\'t be later than now'**
  String get fastErrFuture;

  /// No description provided for @fastErrOrder.
  ///
  /// In en, this message translates to:
  /// **'The end has to come after the start'**
  String get fastErrOrder;

  /// No description provided for @fastErrShort.
  ///
  /// In en, this message translates to:
  /// **'A fast lasts at least 10 minutes'**
  String get fastErrShort;

  /// No description provided for @fastErrOverlap.
  ///
  /// In en, this message translates to:
  /// **'It overlaps another fast'**
  String get fastErrOverlap;

  /// No description provided for @fastSaved.
  ///
  /// In en, this message translates to:
  /// **'Fast saved'**
  String get fastSaved;

  /// No description provided for @fastAdjust.
  ///
  /// In en, this message translates to:
  /// **'Adjust'**
  String get fastAdjust;

  /// No description provided for @keepCounting.
  ///
  /// In en, this message translates to:
  /// **'Keep counting'**
  String get keepCounting;

  /// No description provided for @keepCountingHint.
  ///
  /// In en, this message translates to:
  /// **'It beeps at your time and keeps going until you stop it'**
  String get keepCountingHint;

  /// No description provided for @holdOvertime.
  ///
  /// In en, this message translates to:
  /// **'Extra time'**
  String get holdOvertime;

  /// No description provided for @pairSetting.
  ///
  /// In en, this message translates to:
  /// **'Pair of dumbbells'**
  String get pairSetting;

  /// No description provided for @pairSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Log the weight of one. Total lifted counts both.'**
  String get pairSettingHint;

  /// No description provided for @helpCommon.
  ///
  /// In en, this message translates to:
  /// **'Common questions'**
  String get helpCommon;

  /// No description provided for @helpQuestions.
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get helpQuestions;

  /// No description provided for @helpNoResults.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches that. Try another word'**
  String get helpNoResults;

  /// No description provided for @helpLbQ.
  ///
  /// In en, this message translates to:
  /// **'Can I use lb for just one exercise?'**
  String get helpLbQ;

  /// No description provided for @helpLbA.
  ///
  /// In en, this message translates to:
  /// **'Yes. During the workout, open the exercise’s ⋯ menu and pick “{option}”.'**
  String helpLbA(String option);

  /// No description provided for @helpSupersetQ.
  ///
  /// In en, this message translates to:
  /// **'How do I make a superset?'**
  String get helpSupersetQ;

  /// No description provided for @helpSupersetA.
  ///
  /// In en, this message translates to:
  /// **'In the routine editor, tap the link between two exercises to chain them. Tap it again to turn the pair into a jump set, which rests between the two.'**
  String get helpSupersetA;

  /// No description provided for @helpRangeQ.
  ///
  /// In en, this message translates to:
  /// **'How do I set a rep range like 8-12?'**
  String get helpRangeQ;

  /// No description provided for @helpRangeA.
  ///
  /// In en, this message translates to:
  /// **'In the routine editor, long press the reps.'**
  String get helpRangeA;

  /// No description provided for @helpRestQ.
  ///
  /// In en, this message translates to:
  /// **'Can each exercise have its own rest?'**
  String get helpRestQ;

  /// No description provided for @helpRestA.
  ///
  /// In en, this message translates to:
  /// **'Yes: open the exercise › {settings} › {rest}. Your default rest is in Settings › {section}.'**
  String helpRestA(String settings, String rest, String section);

  /// No description provided for @helpSidesQ.
  ///
  /// In en, this message translates to:
  /// **'How do I log left and right separately?'**
  String get helpSidesQ;

  /// No description provided for @helpSidesA.
  ///
  /// In en, this message translates to:
  /// **'Open the exercise › {settings} › {sides}.'**
  String helpSidesA(String settings, String sides);

  /// No description provided for @helpPairQ.
  ///
  /// In en, this message translates to:
  /// **'Dumbbells: do I log one or both?'**
  String get helpPairQ;

  /// No description provided for @helpPairA.
  ///
  /// In en, this message translates to:
  /// **'One. Turn on “{pair}” in the exercise’s settings and total lifted counts both.'**
  String helpPairA(String pair);

  /// No description provided for @helpKeepQ.
  ///
  /// In en, this message translates to:
  /// **'Can a timed set keep going past the time?'**
  String get helpKeepQ;

  /// No description provided for @helpKeepA.
  ///
  /// In en, this message translates to:
  /// **'Yes: turn on “{keep}” in the exercise’s settings. It beeps at your time and keeps counting until you stop it.'**
  String helpKeepA(String keep);

  /// No description provided for @helpDayOffQ.
  ///
  /// In en, this message translates to:
  /// **'How do I mark a rest, sick or travel day?'**
  String get helpDayOffQ;

  /// No description provided for @helpDayOffA.
  ///
  /// In en, this message translates to:
  /// **'On Home, press and hold the day on the calendar. Your streak and the reminder leave it alone.'**
  String get helpDayOffA;

  /// No description provided for @helpImportQ.
  ///
  /// In en, this message translates to:
  /// **'Can I bring my workouts from Hevy, Strong or another app?'**
  String get helpImportQ;

  /// No description provided for @helpImportA.
  ///
  /// In en, this message translates to:
  /// **'Yes: Settings › {section} › {row}. It also reads FitNotes, Fitbod, JEFIT, StrongLifts, Liftosaur and Lyfta.'**
  String helpImportA(String section, String row);

  /// No description provided for @helpPhoneQ.
  ///
  /// In en, this message translates to:
  /// **'How do I move my data to a new phone?'**
  String get helpPhoneQ;

  /// No description provided for @helpPhoneA.
  ///
  /// In en, this message translates to:
  /// **'Export a copy in Settings › {section} and open it on the new phone with “{import}”.'**
  String helpPhoneA(String section, String import);

  /// No description provided for @helpSlowQ.
  ///
  /// In en, this message translates to:
  /// **'The app feels slow on my phone'**
  String get helpSlowQ;

  /// No description provided for @helpSlowA.
  ///
  /// In en, this message translates to:
  /// **'Settings › {section} › {perf} › {lite}. It turns off blur, the heaviest part.'**
  String helpSlowA(String section, String perf, String lite);

  /// No description provided for @helpStreakQ.
  ///
  /// In en, this message translates to:
  /// **'Why did my streak break?'**
  String get helpStreakQ;

  /// No description provided for @helpStreakA.
  ///
  /// In en, this message translates to:
  /// **'With a weekly plan, a planned day without a workout breaks it. Mark the day off with a long press on Home, or set Settings › {section} › {row} to weeks or your weekly goal.'**
  String helpStreakA(String section, String row);

  /// No description provided for @helpPlatesQ.
  ///
  /// In en, this message translates to:
  /// **'How many plates go on the bar?'**
  String get helpPlatesQ;

  /// No description provided for @helpPlatesA.
  ///
  /// In en, this message translates to:
  /// **'Use “{tool}” in Tools. Your gym’s plates and bar are set in “{places}”.'**
  String helpPlatesA(String tool, String places);

  /// No description provided for @helpRaceQ.
  ///
  /// In en, this message translates to:
  /// **'How do I compare with my last workout?'**
  String get helpRaceQ;

  /// No description provided for @helpRaceA.
  ///
  /// In en, this message translates to:
  /// **'During the workout, tap the pill at the top: “{race}”.'**
  String helpRaceA(String race);

  /// No description provided for @helpFastQ.
  ///
  /// In en, this message translates to:
  /// **'I forgot to end my fast'**
  String get helpFastQ;

  /// No description provided for @helpFastA.
  ///
  /// In en, this message translates to:
  /// **'End it and tap “{adjust}” on the notice, or tap the fast in the fasting sheet to change its times.'**
  String helpFastA(String adjust);

  /// No description provided for @helpGo.
  ///
  /// In en, this message translates to:
  /// **'Show me'**
  String get helpGo;

  /// No description provided for @helpHomeOrderQ.
  ///
  /// In en, this message translates to:
  /// **'Can I change the order of Home?'**
  String get helpHomeOrderQ;

  /// No description provided for @helpHomeOrderA.
  ///
  /// In en, this message translates to:
  /// **'Yes: Settings › {section} › “{row}”. Hold and drag the sections, or turn off the ones you don’t use.'**
  String helpHomeOrderA(String section, String row);

  /// No description provided for @helpCustomQ.
  ///
  /// In en, this message translates to:
  /// **'Can I create my own exercise?'**
  String get helpCustomQ;

  /// No description provided for @helpCustomA.
  ///
  /// In en, this message translates to:
  /// **'Yes: in Exercises, tap “{button}”. You pick its name, muscles and equipment, and it works like any other.'**
  String helpCustomA(String button);

  /// No description provided for @helpWarmupQ.
  ///
  /// In en, this message translates to:
  /// **'Can the app add warm-up sets for me?'**
  String get helpWarmupQ;

  /// No description provided for @helpWarmupA.
  ///
  /// In en, this message translates to:
  /// **'Yes: open the exercise › {settings} › “{warm}”. To work them out by hand, use “{tool}” in Tools.'**
  String helpWarmupA(String settings, String warm, String tool);

  /// No description provided for @helpPassQ.
  ///
  /// In en, this message translates to:
  /// **'Can I keep my gym membership card in the app?'**
  String get helpPassQ;

  /// No description provided for @helpPassA.
  ///
  /// In en, this message translates to:
  /// **'Yes: “{row}” in Settings › {section}. It shows the barcode or QR code to scan at the door.'**
  String helpPassA(String row, String section);

  /// No description provided for @helpStepsQ.
  ///
  /// In en, this message translates to:
  /// **'Why don’t I see my steps?'**
  String get helpStepsQ;

  /// No description provided for @helpStepsA.
  ///
  /// In en, this message translates to:
  /// **'Steps are read from Health Connect, which comes with Android 14 and later. On older phones it isn’t available. If you have it, turn on “{row}” in Settings › {section}.'**
  String helpStepsA(String row, String section);

  /// No description provided for @helpNfcQ.
  ///
  /// In en, this message translates to:
  /// **'Can I start my workout by tapping my phone?'**
  String get helpNfcQ;

  /// No description provided for @helpNfcA.
  ///
  /// In en, this message translates to:
  /// **'Yes, with an NFC sticker: “{row}” in Settings › {section}. Stick it at the gym and tapping it opens today’s workout.'**
  String helpNfcA(String row, String section);

  /// No description provided for @helpCleanQ.
  ///
  /// In en, this message translates to:
  /// **'How do I make the Nutrition screen cleaner?'**
  String get helpCleanQ;

  /// No description provided for @helpCleanA.
  ///
  /// In en, this message translates to:
  /// **'In Nutrition, tap the sliders button at the top (“{button}”) and turn off whatever you don’t track.'**
  String helpCleanA(String button);

  /// No description provided for @alsoWorksMuscles.
  ///
  /// In en, this message translates to:
  /// **'Also works {muscles}'**
  String alsoWorksMuscles(String muscles);

  /// No description provided for @wearSyncAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow Bluetooth'**
  String get wearSyncAllow;

  /// No description provided for @wearSyncSearching.
  ///
  /// In en, this message translates to:
  /// **'Looking for the phone…'**
  String get wearSyncSearching;

  /// No description provided for @wearSyncNotFound.
  ///
  /// In en, this message translates to:
  /// **'Phone not found'**
  String get wearSyncNotFound;

  /// No description provided for @wearSyncBluetoothOff.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is off'**
  String get wearSyncBluetoothOff;

  /// No description provided for @watchRow.
  ///
  /// In en, this message translates to:
  /// **'Wear OS watch'**
  String get watchRow;

  /// No description provided for @watchTitle.
  ///
  /// In en, this message translates to:
  /// **'Wear OS watch'**
  String get watchTitle;

  /// No description provided for @watchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your routines on your wrist, your workouts back on your phone'**
  String get watchSubtitle;

  /// No description provided for @watchPoint1.
  ///
  /// In en, this message translates to:
  /// **'Install StrideLift on the watch'**
  String get watchPoint1;

  /// No description provided for @watchPoint1Body.
  ///
  /// In en, this message translates to:
  /// **'It\'s the same app as on the phone. Tap to see the install guide.'**
  String get watchPoint1Body;

  /// No description provided for @watchPoint2.
  ///
  /// In en, this message translates to:
  /// **'Open StrideLift on both'**
  String get watchPoint2;

  /// No description provided for @watchPoint2Body.
  ///
  /// In en, this message translates to:
  /// **'They sync on their own over the Bluetooth that already links phone and watch. No internet.'**
  String get watchPoint2Body;

  /// No description provided for @watchPoint3.
  ///
  /// In en, this message translates to:
  /// **'Train with the watch'**
  String get watchPoint3;

  /// No description provided for @watchPoint3Body.
  ///
  /// In en, this message translates to:
  /// **'What you do on the watch reaches the phone the next time both are open.'**
  String get watchPoint3Body;

  /// No description provided for @watchUse.
  ///
  /// In en, this message translates to:
  /// **'Sync with the watch'**
  String get watchUse;

  /// No description provided for @watchUseHint.
  ///
  /// In en, this message translates to:
  /// **'Only if you have a watch. It asks to use Bluetooth'**
  String get watchUseHint;

  /// No description provided for @watchTurnOnBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Turn on Bluetooth'**
  String get watchTurnOnBluetooth;

  /// No description provided for @watchSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get watchSyncNow;

  /// No description provided for @watchSearching.
  ///
  /// In en, this message translates to:
  /// **'Looking for the watch…'**
  String get watchSearching;

  /// No description provided for @watchSearchingHint.
  ///
  /// In en, this message translates to:
  /// **'Open StrideLift on the watch if it isn\'t open yet.'**
  String get watchSearchingHint;

  /// No description provided for @watchBluetoothOff.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is off.'**
  String get watchBluetoothOff;

  /// No description provided for @watchNotFound.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t find the watch. Open StrideLift on it and try again.'**
  String get watchNotFound;

  /// No description provided for @watchNever.
  ///
  /// In en, this message translates to:
  /// **'Not synced yet.'**
  String get watchNever;

  /// No description provided for @watchLast.
  ///
  /// In en, this message translates to:
  /// **'Synced {when}.'**
  String watchLast(String when);

  /// No description provided for @watchLastWith.
  ///
  /// In en, this message translates to:
  /// **'Synced with {name} {when}.'**
  String watchLastWith(String name, String when);

  /// No description provided for @watchTip.
  ///
  /// In en, this message translates to:
  /// **'Beta: not tested on every watch yet. If it fails, tell us on GitHub.'**
  String get watchTip;

  /// No description provided for @mineralsTracker.
  ///
  /// In en, this message translates to:
  /// **'Iron and potassium'**
  String get mineralsTracker;

  /// No description provided for @ironLabel.
  ///
  /// In en, this message translates to:
  /// **'Iron'**
  String get ironLabel;

  /// No description provided for @potassiumLabel.
  ///
  /// In en, this message translates to:
  /// **'Potassium'**
  String get potassiumLabel;

  /// No description provided for @mineralsCoverage.
  ///
  /// In en, this message translates to:
  /// **'{known} of {total} foods today have iron and potassium'**
  String mineralsCoverage(int known, int total);

  /// No description provided for @mineralsHint.
  ///
  /// In en, this message translates to:
  /// **'Few foods in the list come with iron and potassium, so the total only counts the ones that do. Add them to your own foods or with the AI.'**
  String get mineralsHint;

  /// No description provided for @qsRow.
  ///
  /// In en, this message translates to:
  /// **'Quick Settings tiles'**
  String get qsRow;

  /// No description provided for @qsRowHint.
  ///
  /// In en, this message translates to:
  /// **'Today\'s workout or your gym pass, from the top panel'**
  String get qsRowHint;

  /// No description provided for @qsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Settings tiles'**
  String get qsTitle;

  /// No description provided for @qsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pull down Quick Settings and get there in one tap, without looking for the app'**
  String get qsSubtitle;

  /// No description provided for @qsToday.
  ///
  /// In en, this message translates to:
  /// **'Today\'s workout'**
  String get qsToday;

  /// No description provided for @qsTodayHint.
  ///
  /// In en, this message translates to:
  /// **'Like the NFC sticker: opens what\'s planned for today'**
  String get qsTodayHint;

  /// No description provided for @qsPass.
  ///
  /// In en, this message translates to:
  /// **'Gym pass'**
  String get qsPass;

  /// No description provided for @qsPassHint.
  ///
  /// In en, this message translates to:
  /// **'Opens {name} so you can scan it at the door'**
  String qsPassHint(String name);

  /// No description provided for @qsPassNone.
  ///
  /// In en, this message translates to:
  /// **'Add your gym pass first'**
  String get qsPassNone;

  /// No description provided for @qsRest.
  ///
  /// In en, this message translates to:
  /// **'Rest day'**
  String get qsRest;

  /// No description provided for @qsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get qsAdd;

  /// No description provided for @qsAdded.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get qsAdded;

  /// No description provided for @qsManual.
  ///
  /// In en, this message translates to:
  /// **'Pull down Quick Settings, tap the pencil and drag the StrideLift tile into yours.'**
  String get qsManual;

  /// No description provided for @qsPassUse.
  ///
  /// In en, this message translates to:
  /// **'Open from Quick Settings'**
  String get qsPassUse;

  /// No description provided for @qsPassUseHint.
  ///
  /// In en, this message translates to:
  /// **'The Quick Settings tile opens this pass'**
  String get qsPassUseHint;

  /// No description provided for @measureAbdomen.
  ///
  /// In en, this message translates to:
  /// **'Belly'**
  String get measureAbdomen;

  /// No description provided for @bfNeckBelow.
  ///
  /// In en, this message translates to:
  /// **'Neck (below the Adam\'s apple)'**
  String get bfNeckBelow;

  /// No description provided for @bfAbdomen.
  ///
  /// In en, this message translates to:
  /// **'Belly (at the navel)'**
  String get bfAbdomen;

  /// No description provided for @bfWaistNarrow.
  ///
  /// In en, this message translates to:
  /// **'Waist (narrowest point)'**
  String get bfWaistNarrow;

  /// No description provided for @bfHipWide.
  ///
  /// In en, this message translates to:
  /// **'Hip (widest point)'**
  String get bfHipWide;

  /// No description provided for @measureBp.
  ///
  /// In en, this message translates to:
  /// **'Blood pressure'**
  String get measureBp;

  /// No description provided for @measureLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get measureLeft;

  /// No description provided for @measureRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get measureRight;

  /// No description provided for @measureLeftShort.
  ///
  /// In en, this message translates to:
  /// **'L'**
  String get measureLeftShort;

  /// No description provided for @measureRightShort.
  ///
  /// In en, this message translates to:
  /// **'R'**
  String get measureRightShort;

  /// No description provided for @measureOneValue.
  ///
  /// In en, this message translates to:
  /// **'One value'**
  String get measureOneValue;

  /// No description provided for @measureNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get measureNoteHint;

  /// No description provided for @bpHigh.
  ///
  /// In en, this message translates to:
  /// **'Systolic'**
  String get bpHigh;

  /// No description provided for @bpLow.
  ///
  /// In en, this message translates to:
  /// **'Diastolic'**
  String get bpLow;

  /// No description provided for @bpPulse.
  ///
  /// In en, this message translates to:
  /// **'Pulse'**
  String get bpPulse;

  /// No description provided for @bpPulseAdd.
  ///
  /// In en, this message translates to:
  /// **'+ Pulse'**
  String get bpPulseAdd;

  /// No description provided for @autoHold.
  ///
  /// In en, this message translates to:
  /// **'Chain timed sets'**
  String get autoHold;

  /// No description provided for @autoHoldHint.
  ///
  /// In en, this message translates to:
  /// **'After the rest, the next timed set starts on its own'**
  String get autoHoldHint;

  /// No description provided for @recoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Recovery'**
  String get recoveryTitle;

  /// No description provided for @recoverySettingHint.
  ///
  /// In en, this message translates to:
  /// **'Sauna, cold and breathing, kept apart from your lifting'**
  String get recoverySettingHint;

  /// No description provided for @recoveryKindSauna.
  ///
  /// In en, this message translates to:
  /// **'Sauna'**
  String get recoveryKindSauna;

  /// No description provided for @recoveryKindCold.
  ///
  /// In en, this message translates to:
  /// **'Cold plunge'**
  String get recoveryKindCold;

  /// No description provided for @recoveryKindContrast.
  ///
  /// In en, this message translates to:
  /// **'Hot and cold in turns'**
  String get recoveryKindContrast;

  /// No description provided for @recoveryKindBreath.
  ///
  /// In en, this message translates to:
  /// **'Breathing'**
  String get recoveryKindBreath;

  /// No description provided for @recoveryDescSauna.
  ///
  /// In en, this message translates to:
  /// **'Time, heat and rounds'**
  String get recoveryDescSauna;

  /// No description provided for @recoveryDescCold.
  ///
  /// In en, this message translates to:
  /// **'Ice bath or cold shower'**
  String get recoveryDescCold;

  /// No description provided for @recoveryDescContrast.
  ///
  /// In en, this message translates to:
  /// **'Hot and cold, round after round'**
  String get recoveryDescContrast;

  /// No description provided for @recoveryDescBreath.
  ///
  /// In en, this message translates to:
  /// **'Guided, to slow everything down'**
  String get recoveryDescBreath;

  /// No description provided for @recoveryThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get recoveryThisWeek;

  /// No description provided for @recoveryHeat.
  ///
  /// In en, this message translates to:
  /// **'Heat'**
  String get recoveryHeat;

  /// No description provided for @recoveryCold.
  ///
  /// In en, this message translates to:
  /// **'Cold'**
  String get recoveryCold;

  /// No description provided for @recoveryLog.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get recoveryLog;

  /// No description provided for @recoveryRecent.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get recoveryRecent;

  /// No description provided for @recoveryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing yet. Log a sauna, a cold plunge or a few minutes of breathing: it stays apart from your workouts.'**
  String get recoveryEmpty;

  /// No description provided for @recoveryMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get recoveryMinutes;

  /// No description provided for @recoveryTemp.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get recoveryTemp;

  /// No description provided for @recoveryRounds.
  ///
  /// In en, this message translates to:
  /// **'Rounds'**
  String get recoveryRounds;

  /// No description provided for @recoveryAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get recoveryAdd;

  /// No description provided for @recoveryNoteHint.
  ///
  /// In en, this message translates to:
  /// **'How did it feel? (optional)'**
  String get recoveryNoteHint;

  /// No description provided for @recoveryTimer.
  ///
  /// In en, this message translates to:
  /// **'Time it'**
  String get recoveryTimer;

  /// No description provided for @recoveryTimerStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get recoveryTimerStop;

  /// No description provided for @recoveryDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this entry?'**
  String get recoveryDeleteTitle;

  /// No description provided for @recoveryRoundsCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 round} other{{n} rounds}}'**
  String recoveryRoundsCount(int n);

  /// No description provided for @recoveryHomeDetail.
  ///
  /// In en, this message translates to:
  /// **'{min} min this week'**
  String recoveryHomeDetail(int min);

  /// No description provided for @breathIn.
  ///
  /// In en, this message translates to:
  /// **'Breathe in'**
  String get breathIn;

  /// No description provided for @breathHold.
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get breathHold;

  /// No description provided for @breathOut.
  ///
  /// In en, this message translates to:
  /// **'Breathe out'**
  String get breathOut;

  /// No description provided for @breathRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get breathRest;

  /// No description provided for @breathBox.
  ///
  /// In en, this message translates to:
  /// **'Box'**
  String get breathBox;

  /// No description provided for @breathRelax.
  ///
  /// In en, this message translates to:
  /// **'Relax'**
  String get breathRelax;

  /// No description provided for @breathEven.
  ///
  /// In en, this message translates to:
  /// **'Even'**
  String get breathEven;

  /// No description provided for @breathStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get breathStart;

  /// No description provided for @breathAgain.
  ///
  /// In en, this message translates to:
  /// **'Again'**
  String get breathAgain;

  /// No description provided for @breathDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get breathDone;

  /// No description provided for @mealAiNoData.
  ///
  /// In en, this message translates to:
  /// **'The AI answered in words, with no data'**
  String get mealAiNoData;

  /// No description provided for @mealAiNoDataHint.
  ///
  /// In en, this message translates to:
  /// **'Paste the whole request again. Some assistants refuse when they can’t see the photo or the meal isn’t clear: describe it in one sentence.'**
  String get mealAiNoDataHint;

  /// No description provided for @mealAiCutOff.
  ///
  /// In en, this message translates to:
  /// **'The answer got cut off'**
  String get mealAiCutOff;

  /// No description provided for @mealAiCutOffHint.
  ///
  /// In en, this message translates to:
  /// **'Ask it to send the rest, or to answer with fewer foods.'**
  String get mealAiCutOffHint;

  /// No description provided for @recoveryGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get recoveryGoal;

  /// No description provided for @recoveryRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get recoveryRest;

  /// No description provided for @recoveryStart.
  ///
  /// In en, this message translates to:
  /// **'Start timer'**
  String get recoveryStart;

  /// No description provided for @recoveryJustLog.
  ///
  /// In en, this message translates to:
  /// **'Log without the timer'**
  String get recoveryJustLog;

  /// No description provided for @recoveryWhen.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get recoveryWhen;

  /// No description provided for @recoveryWhenHelp.
  ///
  /// In en, this message translates to:
  /// **'When was the session?'**
  String get recoveryWhenHelp;

  /// No description provided for @recoveryErrFuture.
  ///
  /// In en, this message translates to:
  /// **'That time hasn\'t come yet'**
  String get recoveryErrFuture;

  /// No description provided for @recoveryRoundOf.
  ///
  /// In en, this message translates to:
  /// **'Round {n} of {total}'**
  String recoveryRoundOf(int n, int total);

  /// No description provided for @recoveryPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get recoveryPause;

  /// No description provided for @recoveryResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get recoveryResume;

  /// No description provided for @recoveryNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get recoveryNext;

  /// No description provided for @recoveryFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get recoveryFinish;

  /// No description provided for @recoveryOvertime.
  ///
  /// In en, this message translates to:
  /// **'Extra'**
  String get recoveryOvertime;

  /// No description provided for @recoveryFeel.
  ///
  /// In en, this message translates to:
  /// **'How did it feel?'**
  String get recoveryFeel;

  /// No description provided for @recoveryFeelLow.
  ///
  /// In en, this message translates to:
  /// **'Worse'**
  String get recoveryFeelLow;

  /// No description provided for @recoveryFeelHigh.
  ///
  /// In en, this message translates to:
  /// **'Better'**
  String get recoveryFeelHigh;

  /// No description provided for @recoveryGoalHeat.
  ///
  /// In en, this message translates to:
  /// **'Heat goal (minutes a week)'**
  String get recoveryGoalHeat;

  /// No description provided for @recoveryGoalCold.
  ///
  /// In en, this message translates to:
  /// **'Cold goal (minutes a week)'**
  String get recoveryGoalCold;

  /// No description provided for @recoveryOfGoal.
  ///
  /// In en, this message translates to:
  /// **'of {min} min this week'**
  String recoveryOfGoal(int min);

  /// No description provided for @recoveryBestCold.
  ///
  /// In en, this message translates to:
  /// **'Longest cold: {time}'**
  String recoveryBestCold(String time);

  /// No description provided for @recoveryBestHold.
  ///
  /// In en, this message translates to:
  /// **'Longest hold: {time}'**
  String recoveryBestHold(String time);

  /// No description provided for @recoveryMobility.
  ///
  /// In en, this message translates to:
  /// **'Mobility and stretching'**
  String get recoveryMobility;

  /// No description provided for @recoveryMobilityHint.
  ///
  /// In en, this message translates to:
  /// **'Open the stretches in the library'**
  String get recoveryMobilityHint;

  /// No description provided for @recoveryTipTitle.
  ///
  /// In en, this message translates to:
  /// **'Before you start'**
  String get recoveryTipTitle;

  /// No description provided for @recoveryTipBody.
  ///
  /// In en, this message translates to:
  /// **'Drink water, get out if you feel dizzy and never do intense cold alone. If you have a heart or blood pressure condition, ask your doctor first.'**
  String get recoveryTipBody;

  /// No description provided for @recoveryTipOk.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get recoveryTipOk;

  /// No description provided for @breathRetention.
  ///
  /// In en, this message translates to:
  /// **'Retention'**
  String get breathRetention;

  /// No description provided for @breathRetentionHow.
  ///
  /// In en, this message translates to:
  /// **'{breaths} deep breaths, then breathe out and hold as long as is comfortable. {rounds} rounds.'**
  String breathRetentionHow(int breaths, int rounds);

  /// No description provided for @breathRetentionSafe.
  ///
  /// In en, this message translates to:
  /// **'Sit or lie down, never in water or while driving.'**
  String get breathRetentionSafe;

  /// No description provided for @breathFast.
  ///
  /// In en, this message translates to:
  /// **'Breathe deep'**
  String get breathFast;

  /// No description provided for @breathHoldOut.
  ///
  /// In en, this message translates to:
  /// **'Breathe out and hold'**
  String get breathHoldOut;

  /// No description provided for @breathRelease.
  ///
  /// In en, this message translates to:
  /// **'Breathe'**
  String get breathRelease;

  /// No description provided for @breathRecover.
  ///
  /// In en, this message translates to:
  /// **'Breathe in and hold'**
  String get breathRecover;

  /// No description provided for @bodyLoadSetting.
  ///
  /// In en, this message translates to:
  /// **'Count your body weight'**
  String get bodyLoadSetting;

  /// No description provided for @bodyLoadSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Total lifted uses your body weight that day plus the added weight (minus the help on assisted ones). Records still use the added weight.'**
  String get bodyLoadSettingHint;

  /// No description provided for @lengthUnitsLabel.
  ///
  /// In en, this message translates to:
  /// **'Body measurements'**
  String get lengthUnitsLabel;

  /// No description provided for @workoutFullView.
  ///
  /// In en, this message translates to:
  /// **'Full view'**
  String get workoutFullView;

  /// No description provided for @routineRepeatTag.
  ///
  /// In en, this message translates to:
  /// **'Block {n} of {total}'**
  String routineRepeatTag(int n, int total);

  /// No description provided for @routineAddAgain.
  ///
  /// In en, this message translates to:
  /// **'Add again'**
  String get routineAddAgain;

  /// No description provided for @routineAddAgainHint.
  ///
  /// In en, this message translates to:
  /// **'Do it again later in this workout, with its own sets'**
  String get routineAddAgainHint;

  /// No description provided for @routineAddedAgain.
  ///
  /// In en, this message translates to:
  /// **'Added again at the end'**
  String get routineAddedAgain;

  /// No description provided for @routineAddedAgainHint.
  ///
  /// In en, this message translates to:
  /// **'Drag it to where you do it'**
  String get routineAddedAgainHint;

  /// No description provided for @restGlowSetting.
  ///
  /// In en, this message translates to:
  /// **'Light at the end of rest'**
  String get restGlowSetting;

  /// No description provided for @restGlowHint.
  ///
  /// In en, this message translates to:
  /// **'The edges of the screen glow when rest is over, so you notice it even if you cannot hear the beep'**
  String get restGlowHint;

  /// No description provided for @bodyweightRatio.
  ///
  /// In en, this message translates to:
  /// **'Your best single lift is about {x}× your body weight'**
  String bodyweightRatio(String x);

  /// No description provided for @healthAddReading.
  ///
  /// In en, this message translates to:
  /// **'Add a reading'**
  String get healthAddReading;

  /// No description provided for @healthFromYours.
  ///
  /// In en, this message translates to:
  /// **'From Health Connect and your own readings · last 30 days'**
  String get healthFromYours;

  /// No description provided for @reportKindSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get reportKindSummary;

  /// No description provided for @reportKindSummaryHint.
  ///
  /// In en, this message translates to:
  /// **'The period at a glance: totals, records and averages'**
  String get reportKindSummaryHint;

  /// No description provided for @reportKindTraining.
  ///
  /// In en, this message translates to:
  /// **'Training'**
  String get reportKindTraining;

  /// No description provided for @reportKindTrainingHint.
  ///
  /// In en, this message translates to:
  /// **'For your coach: every workout with its sets, RPE and notes'**
  String get reportKindTrainingHint;

  /// No description provided for @reportKindNutrition.
  ///
  /// In en, this message translates to:
  /// **'Nutrition'**
  String get reportKindNutrition;

  /// No description provided for @reportKindNutritionHint.
  ///
  /// In en, this message translates to:
  /// **'For your nutritionist: goals, daily totals and every meal'**
  String get reportKindNutritionHint;

  /// No description provided for @reportKindFull.
  ///
  /// In en, this message translates to:
  /// **'Everything'**
  String get reportKindFull;

  /// No description provided for @reportKindFullHint.
  ///
  /// In en, this message translates to:
  /// **'Training, nutrition, body and health, day by day'**
  String get reportKindFullHint;

  /// No description provided for @reportKindFullNoFoodHint.
  ///
  /// In en, this message translates to:
  /// **'Training, body and health, day by day'**
  String get reportKindFullNoFoodHint;

  /// No description provided for @reportKickerTraining.
  ///
  /// In en, this message translates to:
  /// **'DETAILED TRAINING REPORT'**
  String get reportKickerTraining;

  /// No description provided for @reportKickerNutrition.
  ///
  /// In en, this message translates to:
  /// **'NUTRITION REPORT'**
  String get reportKickerNutrition;

  /// No description provided for @reportKickerFull.
  ///
  /// In en, this message translates to:
  /// **'COMPLETE REPORT'**
  String get reportKickerFull;

  /// No description provided for @reportWorkoutLog.
  ///
  /// In en, this message translates to:
  /// **'Workout log'**
  String get reportWorkoutLog;

  /// No description provided for @reportFoodLog.
  ///
  /// In en, this message translates to:
  /// **'Food log'**
  String get reportFoodLog;

  /// No description provided for @reportDayByDay.
  ///
  /// In en, this message translates to:
  /// **'Day by day'**
  String get reportDayByDay;

  /// No description provided for @reportGoalsLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily goal'**
  String get reportGoalsLabel;

  /// No description provided for @reportGoalsRest.
  ///
  /// In en, this message translates to:
  /// **'Goal on rest days'**
  String get reportGoalsRest;

  /// No description provided for @reportKcalOnTarget.
  ///
  /// In en, this message translates to:
  /// **'Days within 10 % of the calorie goal'**
  String get reportKcalOnTarget;

  /// No description provided for @reportProteinMet.
  ///
  /// In en, this message translates to:
  /// **'Days reaching the protein goal'**
  String get reportProteinMet;

  /// No description provided for @reportDailyTotals.
  ///
  /// In en, this message translates to:
  /// **'Daily totals'**
  String get reportDailyTotals;

  /// No description provided for @reportDateCol.
  ///
  /// In en, this message translates to:
  /// **'DATE'**
  String get reportDateCol;

  /// No description provided for @reportReadings.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 reading} other{{n} readings}}'**
  String reportReadings(int n);

  /// No description provided for @reportHealthAvg.
  ///
  /// In en, this message translates to:
  /// **'Health · daily average'**
  String get reportHealthAvg;

  /// No description provided for @reportBodyHealth.
  ///
  /// In en, this message translates to:
  /// **'Body and health'**
  String get reportBodyHealth;

  /// No description provided for @reportCopyMarkdown.
  ///
  /// In en, this message translates to:
  /// **'Copy as Markdown'**
  String get reportCopyMarkdown;

  /// No description provided for @reportDetailCap.
  ///
  /// In en, this message translates to:
  /// **'Detailed reports cover up to {n} days, ending on the last day you chose.'**
  String reportDetailCap(int n);

  /// No description provided for @nutritionCopyDay.
  ///
  /// In en, this message translates to:
  /// **'Copy as text'**
  String get nutritionCopyDay;

  /// No description provided for @nutritionCopyFood.
  ///
  /// In en, this message translates to:
  /// **'Food only'**
  String get nutritionCopyFood;

  /// No description provided for @nutritionCopyFoodHint.
  ///
  /// In en, this message translates to:
  /// **'Meals, foods, calories and macros'**
  String get nutritionCopyFoodHint;

  /// No description provided for @nutritionCopyAll.
  ///
  /// In en, this message translates to:
  /// **'The whole day'**
  String get nutritionCopyAll;

  /// No description provided for @nutritionCopyAllHint.
  ///
  /// In en, this message translates to:
  /// **'Also your workout, weight and health data'**
  String get nutritionCopyAllHint;

  /// No description provided for @routineGroupHint.
  ///
  /// In en, this message translates to:
  /// **'A group is a folder to sort your routines. The exercises stay with the routine.'**
  String get routineGroupHint;

  /// No description provided for @ramadanSuhoor.
  ///
  /// In en, this message translates to:
  /// **'Suhoor'**
  String get ramadanSuhoor;

  /// No description provided for @ramadanIftar.
  ///
  /// In en, this message translates to:
  /// **'Iftar'**
  String get ramadanIftar;

  /// No description provided for @ramadanMode.
  ///
  /// In en, this message translates to:
  /// **'Ramadan mode'**
  String get ramadanMode;

  /// No description provided for @ramadanModeHint.
  ///
  /// In en, this message translates to:
  /// **'Fast from suhoor to iftar every day, count your fasts and the days to make up. Breakfast and dinner become Suhoor and Iftar.'**
  String get ramadanModeHint;

  /// No description provided for @ramadanTimesHint.
  ///
  /// In en, this message translates to:
  /// **'Use your city\'s times and adjust them every few days.'**
  String get ramadanTimesHint;

  /// No description provided for @ramadanDay.
  ///
  /// In en, this message translates to:
  /// **'Ramadan · day {n}'**
  String ramadanDay(int n);

  /// No description provided for @ramadanUntilIftar.
  ///
  /// In en, this message translates to:
  /// **'Until iftar'**
  String get ramadanUntilIftar;

  /// No description provided for @ramadanEatWindow.
  ///
  /// In en, this message translates to:
  /// **'You can eat'**
  String get ramadanEatWindow;

  /// No description provided for @ramadanIftarAt.
  ///
  /// In en, this message translates to:
  /// **'Iftar at {time}'**
  String ramadanIftarAt(String time);

  /// No description provided for @ramadanSuhoorUntil.
  ///
  /// In en, this message translates to:
  /// **'Suhoor until {time}'**
  String ramadanSuhoorUntil(String time);

  /// No description provided for @ramadanSkippedToday.
  ///
  /// In en, this message translates to:
  /// **'Not fasting today'**
  String get ramadanSkippedToday;

  /// No description provided for @ramadanSkippedHint.
  ///
  /// In en, this message translates to:
  /// **'It counts as a day to make up'**
  String get ramadanSkippedHint;

  /// No description provided for @ramadanFasted.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 fast} other{{n} fasts}}'**
  String ramadanFasted(int n);

  /// No description provided for @ramadanOwed.
  ///
  /// In en, this message translates to:
  /// **'{n} to make up'**
  String ramadanOwed(int n);

  /// No description provided for @ramadanSkip.
  ///
  /// In en, this message translates to:
  /// **'Not fasting today'**
  String get ramadanSkip;

  /// No description provided for @ramadanSkipUndo.
  ///
  /// In en, this message translates to:
  /// **'Fasting today'**
  String get ramadanSkipUndo;

  /// No description provided for @ramadanRestart.
  ///
  /// In en, this message translates to:
  /// **'Start a new Ramadan'**
  String get ramadanRestart;

  /// No description provided for @ramadanRestartBody.
  ///
  /// In en, this message translates to:
  /// **'Your fasts and days to make up go back to zero.'**
  String get ramadanRestartBody;

  /// No description provided for @trendFullView.
  ///
  /// In en, this message translates to:
  /// **'Full view'**
  String get trendFullView;

  /// No description provided for @trendTop.
  ///
  /// In en, this message translates to:
  /// **'Heaviest set'**
  String get trendTop;

  /// No description provided for @trendTopAssisted.
  ///
  /// In en, this message translates to:
  /// **'Least assistance'**
  String get trendTopAssisted;

  /// No description provided for @trendReps.
  ///
  /// In en, this message translates to:
  /// **'Most reps'**
  String get trendReps;

  /// No description provided for @trendVolume.
  ///
  /// In en, this message translates to:
  /// **'Total lifted'**
  String get trendVolume;

  /// No description provided for @trendTotalReps.
  ///
  /// In en, this message translates to:
  /// **'Total reps'**
  String get trendTotalReps;

  /// No description provided for @trendSlope.
  ///
  /// In en, this message translates to:
  /// **'Trend'**
  String get trendSlope;

  /// No description provided for @trendFlat.
  ///
  /// In en, this message translates to:
  /// **'Steady'**
  String get trendFlat;

  /// No description provided for @trendUpMonth.
  ///
  /// In en, this message translates to:
  /// **'Up about {v} a month'**
  String trendUpMonth(String v);

  /// No description provided for @trendDownMonth.
  ///
  /// In en, this message translates to:
  /// **'Down about {v} a month'**
  String trendDownMonth(String v);

  /// No description provided for @trendUpWeek.
  ///
  /// In en, this message translates to:
  /// **'Up about {v} a week'**
  String trendUpWeek(String v);

  /// No description provided for @trendDownWeek.
  ///
  /// In en, this message translates to:
  /// **'Down about {v} a week'**
  String trendDownWeek(String v);

  /// No description provided for @trendFlatLine.
  ///
  /// In en, this message translates to:
  /// **'Steady over this period'**
  String get trendFlatLine;

  /// No description provided for @trendPerMonth.
  ///
  /// In en, this message translates to:
  /// **'{v}/mo'**
  String trendPerMonth(String v);

  /// No description provided for @trendPerWeek.
  ///
  /// In en, this message translates to:
  /// **'{v}/wk'**
  String trendPerWeek(String v);

  /// No description provided for @trendLineHint.
  ///
  /// In en, this message translates to:
  /// **'The dashed line is your trend. Drag across the chart to see each day.'**
  String get trendLineHint;

  /// No description provided for @trendNeedMore.
  ///
  /// In en, this message translates to:
  /// **'Log it a couple more times in this period to see a trend.'**
  String get trendNeedMore;

  /// No description provided for @muscleGoalsHint.
  ///
  /// In en, this message translates to:
  /// **'How many hard sets you want for each muscle. Pick a level for all of them, then fine-tune any muscle.'**
  String get muscleGoalsHint;

  /// No description provided for @muscleGoalsAll.
  ///
  /// In en, this message translates to:
  /// **'All muscles'**
  String get muscleGoalsAll;

  /// No description provided for @muscleLevelKeep.
  ///
  /// In en, this message translates to:
  /// **'Maintain'**
  String get muscleLevelKeep;

  /// No description provided for @muscleLevelLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get muscleLevelLight;

  /// No description provided for @muscleLevelStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get muscleLevelStandard;

  /// No description provided for @muscleLevelHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get muscleLevelHigh;

  /// No description provided for @muscleLevelMax.
  ///
  /// In en, this message translates to:
  /// **'Very high'**
  String get muscleLevelMax;

  /// No description provided for @muscleGoalsWeek.
  ///
  /// In en, this message translates to:
  /// **'Per week'**
  String get muscleGoalsWeek;

  /// No description provided for @muscleGoalsMonth.
  ///
  /// In en, this message translates to:
  /// **'Per month'**
  String get muscleGoalsMonth;

  /// No description provided for @muscleGoalOff.
  ///
  /// In en, this message translates to:
  /// **'Not training it'**
  String get muscleGoalOff;

  /// No description provided for @muscleGoalReset.
  ///
  /// In en, this message translates to:
  /// **'Same as all'**
  String get muscleGoalReset;

  /// No description provided for @muscleGoalsEdit.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get muscleGoalsEdit;

  /// No description provided for @muscleOfGoal.
  ///
  /// In en, this message translates to:
  /// **'{done} of {goal}'**
  String muscleOfGoal(String done, String goal);

  /// No description provided for @muscleGoalsMet.
  ///
  /// In en, this message translates to:
  /// **'{n} of {total} muscles on target'**
  String muscleGoalsMet(int n, int total);

  /// No description provided for @addMusclesWidget.
  ///
  /// In en, this message translates to:
  /// **'Add sets per muscle widget'**
  String get addMusclesWidget;

  /// No description provided for @widgetHintMuscles.
  ///
  /// In en, this message translates to:
  /// **'Your sets this week for each muscle, as a list'**
  String get widgetHintMuscles;

  /// No description provided for @bodyShareSetting.
  ///
  /// In en, this message translates to:
  /// **'Share of body weight'**
  String get bodyShareSetting;

  /// No description provided for @bodyShareHint.
  ///
  /// In en, this message translates to:
  /// **'How much of your weight you move. Push-ups are about 65 %, pull-ups and squats 100 %.'**
  String get bodyShareHint;

  /// No description provided for @bodyShareCustom.
  ///
  /// In en, this message translates to:
  /// **'Your own · tap to go back to {percent} %'**
  String bodyShareCustom(int percent);

  /// No description provided for @recoveryAdjust.
  ///
  /// In en, this message translates to:
  /// **'Adjust'**
  String get recoveryAdjust;

  /// No description provided for @recoverySpeedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your recovery'**
  String get recoverySpeedTitle;

  /// No description provided for @recoverySpeedHint.
  ///
  /// In en, this message translates to:
  /// **'This is where the estimate starts. Your answers fine-tune it for each muscle.'**
  String get recoverySpeedHint;

  /// No description provided for @recoverySpeedLabel.
  ///
  /// In en, this message translates to:
  /// **'How fast you recover'**
  String get recoverySpeedLabel;

  /// No description provided for @recoverySpeedFast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get recoverySpeedFast;

  /// No description provided for @recoverySpeedNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get recoverySpeedNormal;

  /// No description provided for @recoverySpeedSlow.
  ///
  /// In en, this message translates to:
  /// **'Slow'**
  String get recoverySpeedSlow;

  /// No description provided for @recoveryHowItWorks.
  ///
  /// In en, this message translates to:
  /// **'Your answer counts most. When you say how a muscle feels, the chart starts from there and goes up again with time. A new workout for that muscle makes it an estimate again.\n\nWithout an answer the app estimates: the more sets, the harder and the more recent, the less recovered. It cannot feel what you feel.\n\nFrom several answers it slowly learns how fast each of your muscles recovers. One unusual day changes little.\n\nSoreness is only a hint. You decide if you train.'**
  String get recoveryHowItWorks;

  /// No description provided for @soreAskOne.
  ///
  /// In en, this message translates to:
  /// **'{group, select, chest{How does your chest feel today?} back{How does your back feel today?} shoulders{How do your shoulders feel today?} arms{How do your arms feel today?} core{How does your belly feel today?} other{How do your legs feel today?}}'**
  String soreAskOne(String group);

  /// No description provided for @soreAskMany.
  ///
  /// In en, this message translates to:
  /// **'How do your {groups} feel today?'**
  String soreAskMany(String groups);

  /// No description provided for @soreGroup.
  ///
  /// In en, this message translates to:
  /// **'{group, select, chest{chest} back{back} shoulders{shoulders} arms{arms} core{belly} other{legs}}'**
  String soreGroup(String group);

  /// No description provided for @soreAskMuscle.
  ///
  /// In en, this message translates to:
  /// **'How does it feel today: {muscle}?'**
  String soreAskMuscle(String muscle);

  /// No description provided for @soreAfterOne.
  ///
  /// In en, this message translates to:
  /// **'One day after your workout'**
  String get soreAfterOne;

  /// No description provided for @soreAfterTwo.
  ///
  /// In en, this message translates to:
  /// **'Two days after your workout'**
  String get soreAfterTwo;

  /// No description provided for @soreAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get soreAll;

  /// No description provided for @soreFresh.
  ///
  /// In en, this message translates to:
  /// **'Fresh'**
  String get soreFresh;

  /// No description provided for @soreLittle.
  ///
  /// In en, this message translates to:
  /// **'A little sore'**
  String get soreLittle;

  /// No description provided for @soreSore.
  ///
  /// In en, this message translates to:
  /// **'Sore'**
  String get soreSore;

  /// No description provided for @soreVery.
  ///
  /// In en, this message translates to:
  /// **'Very sore'**
  String get soreVery;

  /// No description provided for @soreSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get soreSkip;

  /// No description provided for @sorePain.
  ///
  /// In en, this message translates to:
  /// **'It hurts, not muscle soreness'**
  String get sorePain;

  /// No description provided for @soreSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved. The recovery chart uses it.'**
  String get soreSaved;

  /// No description provided for @soreYouSaidToday.
  ///
  /// In en, this message translates to:
  /// **'You said today: {word}'**
  String soreYouSaidToday(String word);

  /// No description provided for @soreYouSaidOn.
  ///
  /// In en, this message translates to:
  /// **'You said on {day}: {word}'**
  String soreYouSaidOn(String day, String word);

  /// No description provided for @soreYouSaidShort.
  ///
  /// In en, this message translates to:
  /// **'You said'**
  String get soreYouSaidShort;

  /// No description provided for @soreEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimate'**
  String get soreEstimate;

  /// No description provided for @soreEstimateWhy.
  ///
  /// In en, this message translates to:
  /// **'Estimated from your last workouts. You have not said how it feels.'**
  String get soreEstimateWhy;

  /// No description provided for @soreEstimateRest.
  ///
  /// In en, this message translates to:
  /// **'Estimate: no workout for it in the last days.'**
  String get soreEstimateRest;

  /// No description provided for @soreKnownNone.
  ///
  /// In en, this message translates to:
  /// **'All of it is an estimate. You have not said how you feel.'**
  String get soreKnownNone;

  /// No description provided for @soreKnownSome.
  ///
  /// In en, this message translates to:
  /// **'{n} of {total} worked muscles from your answers, the rest is an estimate.'**
  String soreKnownSome(int n, int total);

  /// No description provided for @soreKnownAll.
  ///
  /// In en, this message translates to:
  /// **'From your answers for all {total} worked muscles.'**
  String soreKnownAll(int total);

  /// No description provided for @soreTell.
  ///
  /// In en, this message translates to:
  /// **'How does it feel?'**
  String get soreTell;

  /// No description provided for @soreChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get soreChange;

  /// No description provided for @soreAskSetting.
  ///
  /// In en, this message translates to:
  /// **'Ask how my muscles feel'**
  String get soreAskSetting;

  /// No description provided for @soreAskSettingHint.
  ///
  /// In en, this message translates to:
  /// **'One question on the first and second day after a workout'**
  String get soreAskSettingHint;

  /// No description provided for @soreRemind.
  ///
  /// In en, this message translates to:
  /// **'Remind me to answer'**
  String get soreRemind;

  /// No description provided for @soreRemindHint.
  ///
  /// In en, this message translates to:
  /// **'A quiet notification at 10 in the morning, only on those days'**
  String get soreRemindHint;

  /// No description provided for @soreNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'How do your muscles feel?'**
  String get soreNoteTitle;

  /// No description provided for @soreNoteBody.
  ///
  /// In en, this message translates to:
  /// **'One tap keeps your recovery chart right.'**
  String get soreNoteBody;

  /// No description provided for @soreLearned.
  ///
  /// In en, this message translates to:
  /// **'Learned from your answers: {list}'**
  String soreLearned(String list);

  /// No description provided for @soreLearnedSlow.
  ///
  /// In en, this message translates to:
  /// **'{muscle} slower'**
  String soreLearnedSlow(String muscle);

  /// No description provided for @soreLearnedFast.
  ///
  /// In en, this message translates to:
  /// **'{muscle} faster'**
  String soreLearnedFast(String muscle);

  /// No description provided for @factMuscleSaid.
  ///
  /// In en, this message translates to:
  /// **'You said it is sore: {muscle}.'**
  String factMuscleSaid(String muscle);

  /// No description provided for @trendChange.
  ///
  /// In en, this message translates to:
  /// **'Change in this period'**
  String get trendChange;

  /// No description provided for @trendCount.
  ///
  /// In en, this message translates to:
  /// **'Entries'**
  String get trendCount;

  /// No description provided for @trendLow.
  ///
  /// In en, this message translates to:
  /// **'Lowest'**
  String get trendLow;

  /// No description provided for @dayTapHint.
  ///
  /// In en, this message translates to:
  /// **'Tap an exercise or the time to fix it.'**
  String get dayTapHint;

  /// No description provided for @forgotEndTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot to finish?'**
  String get forgotEndTitle;

  /// No description provided for @forgotEndBody.
  ///
  /// In en, this message translates to:
  /// **'Your last set was at {time}. If you stopped there, end the workout at that time so the duration is right.'**
  String forgotEndBody(String time);

  /// No description provided for @forgotEndAction.
  ///
  /// In en, this message translates to:
  /// **'End at {time}'**
  String forgotEndAction(String time);

  /// No description provided for @suppProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Supplement streak'**
  String get suppProgressTitle;

  /// No description provided for @suppProgressAll.
  ///
  /// In en, this message translates to:
  /// **'All supplements'**
  String get suppProgressAll;

  /// No description provided for @suppStreakNow.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get suppStreakNow;

  /// No description provided for @suppStreakBest.
  ///
  /// In en, this message translates to:
  /// **'Best streak'**
  String get suppStreakBest;

  /// No description provided for @suppThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get suppThisMonth;

  /// No description provided for @suppDaysN.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 day} other{{n} days}}'**
  String suppDaysN(int n);

  /// No description provided for @suppLegendAll.
  ///
  /// In en, this message translates to:
  /// **'All taken'**
  String get suppLegendAll;

  /// No description provided for @suppLegendSome.
  ///
  /// In en, this message translates to:
  /// **'Some'**
  String get suppLegendSome;

  /// No description provided for @suppLegendNone.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get suppLegendNone;

  /// No description provided for @suppEachOne.
  ///
  /// In en, this message translates to:
  /// **'Each one, last 30 days'**
  String get suppEachOne;

  /// No description provided for @suppSince.
  ///
  /// In en, this message translates to:
  /// **'Taking it since'**
  String get suppSince;

  /// No description provided for @suppTotalTakes.
  ///
  /// In en, this message translates to:
  /// **'Times taken'**
  String get suppTotalTakes;

  /// No description provided for @suppLast30.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get suppLast30;

  /// No description provided for @suppNotDueYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing due yet'**
  String get suppNotDueYet;

  /// No description provided for @scanRow.
  ///
  /// In en, this message translates to:
  /// **'Scan a barcode'**
  String get scanRow;

  /// No description provided for @scanRowHint.
  ///
  /// In en, this message translates to:
  /// **'Read the numbers from a food pack'**
  String get scanRowHint;

  /// No description provided for @scannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan a food pack'**
  String get scannerTitle;

  /// No description provided for @packType.
  ///
  /// In en, this message translates to:
  /// **'Type the number'**
  String get packType;

  /// No description provided for @packTypeHint.
  ///
  /// In en, this message translates to:
  /// **'The digits under the bars'**
  String get packTypeHint;

  /// No description provided for @packTypeGo.
  ///
  /// In en, this message translates to:
  /// **'Find it'**
  String get packTypeGo;

  /// No description provided for @packPhoto.
  ///
  /// In en, this message translates to:
  /// **'Choose a photo'**
  String get packPhoto;

  /// No description provided for @packFrameHint.
  ///
  /// In en, this message translates to:
  /// **'Hold the barcode inside the frame'**
  String get packFrameHint;

  /// No description provided for @packLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get packLight;

  /// No description provided for @packQrNo.
  ///
  /// In en, this message translates to:
  /// **'This QR code has no product number. Try the striped barcode.'**
  String get packQrNo;

  /// No description provided for @packBadCheck.
  ///
  /// In en, this message translates to:
  /// **'These digits do not fit together. Check them once more.'**
  String get packBadCheck;

  /// No description provided for @packBadLength.
  ///
  /// In en, this message translates to:
  /// **'A barcode has 8, 12, 13 or 14 digits.'**
  String get packBadLength;

  /// No description provided for @packBadCode.
  ///
  /// In en, this message translates to:
  /// **'That is not a product barcode.'**
  String get packBadCode;

  /// No description provided for @packPhotoNone.
  ///
  /// In en, this message translates to:
  /// **'No barcode found in this photo'**
  String get packPhotoNone;

  /// No description provided for @packPhotoNoneHint.
  ///
  /// In en, this message translates to:
  /// **'Try a closer and sharper one.'**
  String get packPhotoNoneHint;

  /// No description provided for @packNoCamera.
  ///
  /// In en, this message translates to:
  /// **'It works without the camera too'**
  String get packNoCamera;

  /// No description provided for @packNoCameraHint.
  ///
  /// In en, this message translates to:
  /// **'Type the number under the bars, or choose a photo of the pack.'**
  String get packNoCameraHint;

  /// No description provided for @packAllowCamera.
  ///
  /// In en, this message translates to:
  /// **'Allow the camera'**
  String get packAllowCamera;

  /// No description provided for @packPhoneSettings.
  ///
  /// In en, this message translates to:
  /// **'Open phone settings'**
  String get packPhoneSettings;

  /// No description provided for @packAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Look it up on the internet?'**
  String get packAskTitle;

  /// No description provided for @packAskBody.
  ///
  /// In en, this message translates to:
  /// **'This pack is not on your phone yet. Open Food Facts, a free public food list, may know it. Only the barcode number is sent.'**
  String get packAskBody;

  /// No description provided for @packAskYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, look up packs'**
  String get packAskYes;

  /// No description provided for @packAskNo.
  ///
  /// In en, this message translates to:
  /// **'No, stay offline'**
  String get packAskNo;

  /// No description provided for @packLooking.
  ///
  /// In en, this message translates to:
  /// **'Looking for this pack'**
  String get packLooking;

  /// No description provided for @packUnknown.
  ///
  /// In en, this message translates to:
  /// **'Not in the list yet'**
  String get packUnknown;

  /// No description provided for @packUnknownBody.
  ///
  /// In en, this message translates to:
  /// **'Nobody has added this pack to Open Food Facts. Copy the numbers from the pack once, and your phone remembers them.'**
  String get packUnknownBody;

  /// No description provided for @packNoNumbers.
  ///
  /// In en, this message translates to:
  /// **'Found, but without numbers'**
  String get packNoNumbers;

  /// No description provided for @packNoNumbersBody.
  ///
  /// In en, this message translates to:
  /// **'{name} is in the list, but its food numbers are missing. Copy them from the pack once, and your phone remembers them.'**
  String packNoNumbersBody(String name);

  /// No description provided for @packOffline.
  ///
  /// In en, this message translates to:
  /// **'No internet right now'**
  String get packOffline;

  /// No description provided for @packSlow.
  ///
  /// In en, this message translates to:
  /// **'The internet is too slow right now'**
  String get packSlow;

  /// No description provided for @packBusy.
  ///
  /// In en, this message translates to:
  /// **'The food list is busy right now'**
  String get packBusy;

  /// No description provided for @packDamaged.
  ///
  /// In en, this message translates to:
  /// **'The food list sent something unreadable'**
  String get packDamaged;

  /// No description provided for @packLaterBody.
  ///
  /// In en, this message translates to:
  /// **'The barcode is saved and StrideLift tries again later. You can also add the pack yourself.'**
  String get packLaterBody;

  /// No description provided for @packOff.
  ///
  /// In en, this message translates to:
  /// **'This pack is not on your phone yet'**
  String get packOff;

  /// No description provided for @packOffBody.
  ///
  /// In en, this message translates to:
  /// **'Looking things up on the internet is switched off. Add the pack yourself, or switch it on.'**
  String get packOffBody;

  /// No description provided for @packSwitchOn.
  ///
  /// In en, this message translates to:
  /// **'Switch on and look it up'**
  String get packSwitchOn;

  /// No description provided for @packAddOwn.
  ///
  /// In en, this message translates to:
  /// **'Add it yourself'**
  String get packAddOwn;

  /// No description provided for @packCode.
  ///
  /// In en, this message translates to:
  /// **'Barcode {code}'**
  String packCode(String code);

  /// No description provided for @packFormTitle.
  ///
  /// In en, this message translates to:
  /// **'Add this pack'**
  String get packFormTitle;

  /// No description provided for @packFixTitle.
  ///
  /// In en, this message translates to:
  /// **'Correct the numbers'**
  String get packFixTitle;

  /// No description provided for @packFormHint.
  ///
  /// In en, this message translates to:
  /// **'Copy the numbers from the pack. Leave empty what it does not say.'**
  String get packFormHint;

  /// No description provided for @packKindFood.
  ///
  /// In en, this message translates to:
  /// **'Food (g)'**
  String get packKindFood;

  /// No description provided for @packKindDrink.
  ///
  /// In en, this message translates to:
  /// **'Drink (ml)'**
  String get packKindDrink;

  /// No description provided for @packPerPortion.
  ///
  /// In en, this message translates to:
  /// **'One portion'**
  String get packPerPortion;

  /// No description provided for @packPortionSize.
  ///
  /// In en, this message translates to:
  /// **'ONE PORTION HAS'**
  String get packPortionSize;

  /// No description provided for @packNeedName.
  ///
  /// In en, this message translates to:
  /// **'Give the pack a name first.'**
  String get packNeedName;

  /// No description provided for @packNeedNumber.
  ///
  /// In en, this message translates to:
  /// **'Type at least one number from the pack.'**
  String get packNeedNumber;

  /// No description provided for @packSource.
  ///
  /// In en, this message translates to:
  /// **'Data from Open Food Facts'**
  String get packSource;

  /// No description provided for @packSourceOwn.
  ///
  /// In en, this message translates to:
  /// **'Your own numbers for this barcode'**
  String get packSourceOwn;

  /// No description provided for @packWrong.
  ///
  /// In en, this message translates to:
  /// **'Wrong numbers?'**
  String get packWrong;

  /// No description provided for @packOdd.
  ///
  /// In en, this message translates to:
  /// **'These numbers look odd. Check the pack.'**
  String get packOdd;

  /// No description provided for @packMissing.
  ///
  /// In en, this message translates to:
  /// **'Not known and not counted: {list}.'**
  String packMissing(String list);

  /// No description provided for @notKnown.
  ///
  /// In en, this message translates to:
  /// **'not known'**
  String get notKnown;

  /// No description provided for @packUnitPack.
  ///
  /// In en, this message translates to:
  /// **'Pack'**
  String get packUnitPack;

  /// No description provided for @packUnitSingle.
  ///
  /// In en, this message translates to:
  /// **'Single pack'**
  String get packUnitSingle;

  /// No description provided for @packUnitPortion.
  ///
  /// In en, this message translates to:
  /// **'Portion'**
  String get packUnitPortion;

  /// No description provided for @packHalf.
  ///
  /// In en, this message translates to:
  /// **'Half pack'**
  String get packHalf;

  /// No description provided for @packWhole.
  ///
  /// In en, this message translates to:
  /// **'Whole pack'**
  String get packWhole;

  /// No description provided for @packTimes.
  ///
  /// In en, this message translates to:
  /// **'{count} × {unit}'**
  String packTimes(String count, String unit);

  /// No description provided for @packNoName.
  ///
  /// In en, this message translates to:
  /// **'Pack {code}'**
  String packNoName(String code);

  /// No description provided for @packAnother.
  ///
  /// In en, this message translates to:
  /// **'Scan another'**
  String get packAnother;

  /// No description provided for @packWaitTitle.
  ///
  /// In en, this message translates to:
  /// **'Scanned packs'**
  String get packWaitTitle;

  /// No description provided for @packWaiting.
  ///
  /// In en, this message translates to:
  /// **'Not found yet. Tap to try again.'**
  String get packWaiting;

  /// No description provided for @packWaitFound.
  ///
  /// In en, this message translates to:
  /// **'Found. Tap to add it.'**
  String get packWaitFound;

  /// No description provided for @packWaitUnknown.
  ///
  /// In en, this message translates to:
  /// **'Not on the list yet. Tap to add it yourself.'**
  String get packWaitUnknown;

  /// No description provided for @packForget.
  ///
  /// In en, this message translates to:
  /// **'Remove barcode {code}'**
  String packForget(String code);

  /// No description provided for @packSwitch.
  ///
  /// In en, this message translates to:
  /// **'Look up products on the internet'**
  String get packSwitch;

  /// No description provided for @packSwitchHint.
  ///
  /// In en, this message translates to:
  /// **'Sends only the barcode to Open Food Facts'**
  String get packSwitchHint;

  /// No description provided for @gapNote.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 food has} other{{count} foods have}} no value for {names}. + means at least.'**
  String gapNote(int count, String names);

  /// No description provided for @gapTitle.
  ///
  /// In en, this message translates to:
  /// **'Not known yet'**
  String get gapTitle;

  /// No description provided for @gapHint.
  ///
  /// In en, this message translates to:
  /// **'Fill in a number from the pack and it counts from then on.'**
  String get gapHint;

  /// No description provided for @gapRow.
  ///
  /// In en, this message translates to:
  /// **'No value for {names}'**
  String gapRow(String names);

  /// No description provided for @gapFill.
  ///
  /// In en, this message translates to:
  /// **'Fill it in'**
  String get gapFill;

  /// No description provided for @gapMost.
  ///
  /// In en, this message translates to:
  /// **'Left at most'**
  String get gapMost;

  /// No description provided for @gapLegend.
  ///
  /// In en, this message translates to:
  /// **'+ means at least, ? means not known.'**
  String get gapLegend;

  /// No description provided for @gapAverage.
  ///
  /// In en, this message translates to:
  /// **'Days with a missing value are left out of the average for {names}.'**
  String gapAverage(String names);

  /// No description provided for @packUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Use the new numbers there too?'**
  String get packUpdateTitle;

  /// No description provided for @packUpdateBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{This food is in 1 logged or saved meal} other{This food is in {count} logged or saved meals}} with the old numbers.'**
  String packUpdateBody(int count);

  /// No description provided for @packUpdateYes.
  ///
  /// In en, this message translates to:
  /// **'Use them'**
  String get packUpdateYes;

  /// No description provided for @packUpdateNo.
  ///
  /// In en, this message translates to:
  /// **'Leave as it was'**
  String get packUpdateNo;

  /// No description provided for @packUpdated.
  ///
  /// In en, this message translates to:
  /// **'New numbers used everywhere'**
  String get packUpdated;

  /// No description provided for @packMany.
  ///
  /// In en, this message translates to:
  /// **'Too many packs at once'**
  String get packMany;

  /// No description provided for @packWaitOffline.
  ///
  /// In en, this message translates to:
  /// **'No internet. Will try again.'**
  String get packWaitOffline;

  /// No description provided for @packWaitSlow.
  ///
  /// In en, this message translates to:
  /// **'Internet too slow. Will try again.'**
  String get packWaitSlow;

  /// No description provided for @packWaitBusy.
  ///
  /// In en, this message translates to:
  /// **'The food list was busy. Tap to try again.'**
  String get packWaitBusy;

  /// No description provided for @packWaitMany.
  ///
  /// In en, this message translates to:
  /// **'Too many at once. Try in a minute.'**
  String get packWaitMany;

  /// No description provided for @packWaitDamaged.
  ///
  /// In en, this message translates to:
  /// **'The answer could not be read. Tap to try again.'**
  String get packWaitDamaged;

  /// No description provided for @packSection.
  ///
  /// In en, this message translates to:
  /// **'Packs and internet'**
  String get packSection;

  /// No description provided for @scannerKicker.
  ///
  /// In en, this message translates to:
  /// **'Read the barcode instead of typing'**
  String get scannerKicker;

  /// No description provided for @scannerBody.
  ///
  /// In en, this message translates to:
  /// **'The camera only reads the barcode. The picture is never saved and never leaves your phone.'**
  String get scannerBody;

  /// No description provided for @scannerBody2.
  ///
  /// In en, this message translates to:
  /// **'No camera at hand? Type the number under the bars.'**
  String get scannerBody2;

  /// No description provided for @scannerGet.
  ///
  /// In en, this message translates to:
  /// **'Open the camera'**
  String get scannerGet;

  /// No description provided for @routeDistanceCaps.
  ///
  /// In en, this message translates to:
  /// **'DISTANCE'**
  String get routeDistanceCaps;

  /// No description provided for @routeSplits.
  ///
  /// In en, this message translates to:
  /// **'Splits'**
  String get routeSplits;

  /// No description provided for @routePaceCaps.
  ///
  /// In en, this message translates to:
  /// **'PACE'**
  String get routePaceCaps;

  /// No description provided for @routeLabel.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get routeLabel;

  /// No description provided for @routeMoving.
  ///
  /// In en, this message translates to:
  /// **'Moving time'**
  String get routeMoving;

  /// No description provided for @routeClimb.
  ///
  /// In en, this message translates to:
  /// **'Elevation gain'**
  String get routeClimb;

  /// No description provided for @routeHeart.
  ///
  /// In en, this message translates to:
  /// **'Avg heart rate'**
  String get routeHeart;

  /// No description provided for @routeSpeed.
  ///
  /// In en, this message translates to:
  /// **'Avg speed'**
  String get routeSpeed;

  /// No description provided for @routeEnergy.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get routeEnergy;

  /// No description provided for @routeBpm.
  ///
  /// In en, this message translates to:
  /// **'bpm'**
  String get routeBpm;

  /// No description provided for @routeLook.
  ///
  /// In en, this message translates to:
  /// **'Route style'**
  String get routeLook;

  /// No description provided for @routeLookNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get routeLookNormal;

  /// No description provided for @routeLook3d.
  ///
  /// In en, this message translates to:
  /// **'3D'**
  String get routeLook3d;

  /// No description provided for @routeLookLed.
  ///
  /// In en, this message translates to:
  /// **'LED'**
  String get routeLookLed;

  /// No description provided for @routeLineColor.
  ///
  /// In en, this message translates to:
  /// **'Line color'**
  String get routeLineColor;

  /// No description provided for @importRoute.
  ///
  /// In en, this message translates to:
  /// **'Import a route'**
  String get importRoute;

  /// No description provided for @importRouteHint.
  ///
  /// In en, this message translates to:
  /// **'GPX or FIT · Strava, Garmin, Komoot'**
  String get importRouteHint;

  /// No description provided for @routeNoneFound.
  ///
  /// In en, this message translates to:
  /// **'No route in that file'**
  String get routeNoneFound;

  /// No description provided for @routeAlreadyHere.
  ///
  /// In en, this message translates to:
  /// **'Those routes were already here'**
  String get routeAlreadyHere;

  /// No description provided for @routesAdded.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Route added} other{{n} routes added}}'**
  String routesAdded(int n);

  /// No description provided for @routeAdd.
  ///
  /// In en, this message translates to:
  /// **'Add the route'**
  String get routeAdd;

  /// No description provided for @routeAddHint.
  ///
  /// In en, this message translates to:
  /// **'GPX or FIT from your watch, Strava or Komoot'**
  String get routeAddHint;

  /// No description provided for @useRuler.
  ///
  /// In en, this message translates to:
  /// **'Use the ruler'**
  String get useRuler;

  /// No description provided for @aiSetting.
  ///
  /// In en, this message translates to:
  /// **'Features with AI'**
  String get aiSetting;

  /// No description provided for @importPasteHintNoAi.
  ///
  /// In en, this message translates to:
  /// **'Paste a routine here: one shared from StrideLift, JSON or CSV.'**
  String get importPasteHintNoAi;

  /// No description provided for @momentAddNote.
  ///
  /// In en, this message translates to:
  /// **'Add a note'**
  String get momentAddNote;

  /// No description provided for @momentNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Photo note'**
  String get momentNoteTitle;

  /// No description provided for @momentNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Pump, lighting, time of day…'**
  String get momentNoteHint;

  /// No description provided for @saveChangesPickBody.
  ///
  /// In en, this message translates to:
  /// **'Pick the changes to keep. Next time you start the routine, it will have them.'**
  String get saveChangesPickBody;

  /// No description provided for @stretchStartNow.
  ///
  /// In en, this message translates to:
  /// **'Start now'**
  String get stretchStartNow;

  /// No description provided for @stretchStartHint.
  ///
  /// In en, this message translates to:
  /// **'A session with just this stretch, to log it'**
  String get stretchStartHint;

  /// No description provided for @stretchAddToSession.
  ///
  /// In en, this message translates to:
  /// **'Add to the workout'**
  String get stretchAddToSession;

  /// No description provided for @stretchAddHint.
  ///
  /// In en, this message translates to:
  /// **'It goes into the workout you have open'**
  String get stretchAddHint;

  /// No description provided for @hevyPasteRow.
  ///
  /// In en, this message translates to:
  /// **'Paste a workout from Hevy'**
  String get hevyPasteRow;

  /// No description provided for @hevyPasteHint.
  ///
  /// In en, this message translates to:
  /// **'In Hevy, share the workout as text, copy it and paste it here. Exercises are matched to the library by name.'**
  String get hevyPasteHint;

  /// No description provided for @hevyPasteNothing.
  ///
  /// In en, this message translates to:
  /// **'No sets in this text yet.'**
  String get hevyPasteNothing;

  /// No description provided for @hevyImport.
  ///
  /// In en, this message translates to:
  /// **'Add to history'**
  String get hevyImport;

  /// No description provided for @routesBeta.
  ///
  /// In en, this message translates to:
  /// **'Routes'**
  String get routesBeta;

  /// No description provided for @routesBetaHint.
  ///
  /// In en, this message translates to:
  /// **'Runs, rides and hikes from GPX or FIT files'**
  String get routesBetaHint;

  /// No description provided for @routesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Import a run, ride or hike from Strava, Garmin, Komoot or your watch (GPX or FIT) and it shows up here with its map, splits and bests.'**
  String get routesEmpty;

  /// No description provided for @routesHomeDetail.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 route} other{{n} routes}} this month · {distance}'**
  String routesHomeDetail(int n, String distance);

  /// No description provided for @routeBestsCaps.
  ///
  /// In en, this message translates to:
  /// **'BESTS'**
  String get routeBestsCaps;

  /// No description provided for @routeRecord.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get routeRecord;

  /// No description provided for @routeLongest.
  ///
  /// In en, this message translates to:
  /// **'Longest'**
  String get routeLongest;

  /// No description provided for @routeYourBest.
  ///
  /// In en, this message translates to:
  /// **'Your best {time}'**
  String routeYourBest(String time);

  /// No description provided for @widgetGlassSetting.
  ///
  /// In en, this message translates to:
  /// **'See-through background'**
  String get widgetGlassSetting;

  /// No description provided for @widgetGlassHint.
  ///
  /// In en, this message translates to:
  /// **'Lets your wallpaper show behind the widgets. On Samsung with One UI 7 or later it shows blurred.'**
  String get widgetGlassHint;

  /// No description provided for @widgetOpacity.
  ///
  /// In en, this message translates to:
  /// **'Opacity'**
  String get widgetOpacity;

  /// No description provided for @saveToMyFoods.
  ///
  /// In en, this message translates to:
  /// **'Save to My foods'**
  String get saveToMyFoods;

  /// No description provided for @savedToMyFoods.
  ///
  /// In en, this message translates to:
  /// **'Saved to My foods'**
  String get savedToMyFoods;

  /// No description provided for @feelTitle.
  ///
  /// In en, this message translates to:
  /// **'How did it go?'**
  String get feelTitle;

  /// No description provided for @feelStars.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get feelStars;

  /// No description provided for @feelStrain.
  ///
  /// In en, this message translates to:
  /// **'Effort'**
  String get feelStrain;

  /// No description provided for @strainLevel1.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get strainLevel1;

  /// No description provided for @strainLevel2.
  ///
  /// In en, this message translates to:
  /// **'Comfortable'**
  String get strainLevel2;

  /// No description provided for @strainLevel3.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get strainLevel3;

  /// No description provided for @strainLevel4.
  ///
  /// In en, this message translates to:
  /// **'Very hard'**
  String get strainLevel4;

  /// No description provided for @strainLevel5.
  ///
  /// In en, this message translates to:
  /// **'All out'**
  String get strainLevel5;

  /// No description provided for @stickerAdd.
  ///
  /// In en, this message translates to:
  /// **'Add another'**
  String get stickerAdd;

  /// No description provided for @inYourRoutines.
  ///
  /// In en, this message translates to:
  /// **'In your routines'**
  String get inYourRoutines;

  /// No description provided for @progEffortCap.
  ///
  /// In en, this message translates to:
  /// **'Max effort'**
  String get progEffortCap;

  /// No description provided for @nextTough.
  ///
  /// In en, this message translates to:
  /// **'same weight: last time went past {cap}'**
  String nextTough(String cap);

  /// No description provided for @colorPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Your colour'**
  String get colorPickTitle;

  /// No description provided for @colorPickUse.
  ///
  /// In en, this message translates to:
  /// **'Use this colour'**
  String get colorPickUse;

  /// No description provided for @tplCalisPush.
  ///
  /// In en, this message translates to:
  /// **'5-level bodyweight push progression from negatives to one-arm push-ups'**
  String get tplCalisPush;

  /// No description provided for @tplCalisPull.
  ///
  /// In en, this message translates to:
  /// **'Warm-up plus 5 levels from rows and hangs to strict pull-ups'**
  String get tplCalisPull;

  /// No description provided for @tplCalisSquat.
  ///
  /// In en, this message translates to:
  /// **'Warm-up plus 5 levels from deep squats to unassisted pistol squats'**
  String get tplCalisSquat;

  /// No description provided for @holdToFinish.
  ///
  /// In en, this message translates to:
  /// **'Hold to finish'**
  String get holdToFinish;

  /// No description provided for @arrangeAction.
  ///
  /// In en, this message translates to:
  /// **'Arrange'**
  String get arrangeAction;

  /// No description provided for @arrangeTitle.
  ///
  /// In en, this message translates to:
  /// **'Arrange this routine'**
  String get arrangeTitle;

  /// No description provided for @arrangeSpread.
  ///
  /// In en, this message translates to:
  /// **'Spread the muscles'**
  String get arrangeSpread;

  /// No description provided for @arrangeSpreadHint.
  ///
  /// In en, this message translates to:
  /// **'Reorders so the same muscle doesn\'t come twice in a row'**
  String get arrangeSpreadHint;

  /// No description provided for @arrangePair.
  ///
  /// In en, this message translates to:
  /// **'Make supersets'**
  String get arrangePair;

  /// No description provided for @arrangePairHint.
  ///
  /// In en, this message translates to:
  /// **'Links back-to-back exercises that share no muscle'**
  String get arrangePairHint;

  /// No description provided for @arrangeSpreadDone.
  ///
  /// In en, this message translates to:
  /// **'Routine reordered'**
  String get arrangeSpreadDone;

  /// No description provided for @arrangePairDone.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 superset made} other{{n} supersets made}}'**
  String arrangePairDone(int n);

  /// No description provided for @arrangeNothing.
  ///
  /// In en, this message translates to:
  /// **'Already in good order'**
  String get arrangeNothing;

  /// No description provided for @wearHeartLive.
  ///
  /// In en, this message translates to:
  /// **'Heart rate during workouts'**
  String get wearHeartLive;

  /// No description provided for @bpReadings.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{No readings yet} one{1 reading} other{{n} readings}}'**
  String bpReadings(int n);

  /// No description provided for @bpNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get bpNormal;

  /// No description provided for @bpElevated.
  ///
  /// In en, this message translates to:
  /// **'Elevated'**
  String get bpElevated;

  /// No description provided for @bpStage1.
  ///
  /// In en, this message translates to:
  /// **'High · stage 1'**
  String get bpStage1;

  /// No description provided for @bpStage2.
  ///
  /// In en, this message translates to:
  /// **'High · stage 2'**
  String get bpStage2;

  /// No description provided for @bpCrisis.
  ///
  /// In en, this message translates to:
  /// **'Very high'**
  String get bpCrisis;

  /// No description provided for @bpInNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal readings'**
  String get bpInNormal;

  /// No description provided for @bpShare.
  ///
  /// In en, this message translates to:
  /// **'{a} of {b}'**
  String bpShare(int a, int b);

  /// No description provided for @bpAvgPulse.
  ///
  /// In en, this message translates to:
  /// **'Average pulse'**
  String get bpAvgPulse;

  /// No description provided for @bpGuide.
  ///
  /// In en, this message translates to:
  /// **'Categories follow the AHA guide: normal is under 120/80.'**
  String get bpGuide;

  /// No description provided for @bpEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log your blood pressure and you\'ll see it here: the latest reading, how it changes and every entry.'**
  String get bpEmpty;

  /// No description provided for @bpDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this reading?'**
  String get bpDeleteTitle;

  /// No description provided for @historyAsRoutine.
  ///
  /// In en, this message translates to:
  /// **'Save as a routine'**
  String get historyAsRoutine;

  /// No description provided for @historyAllWarmup.
  ///
  /// In en, this message translates to:
  /// **'Mark all as warm-up'**
  String get historyAllWarmup;

  /// No description provided for @historyUnmarkWarmup.
  ///
  /// In en, this message translates to:
  /// **'Undo warm-up'**
  String get historyUnmarkWarmup;

  /// No description provided for @openExerciseSettings.
  ///
  /// In en, this message translates to:
  /// **'Exercise settings'**
  String get openExerciseSettings;

  /// No description provided for @suppOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'Order supplements'**
  String get suppOrderTitle;

  /// No description provided for @suppOrderHint.
  ///
  /// In en, this message translates to:
  /// **'Drag them into the order you take them.'**
  String get suppOrderHint;

  /// No description provided for @suppOrderByTime.
  ///
  /// In en, this message translates to:
  /// **'Sort by time'**
  String get suppOrderByTime;

  /// No description provided for @suppHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Taken every day since {date}?'**
  String suppHistoryTitle(String date);

  /// No description provided for @suppHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Ticks the 1 day it was due, so your stats start with your history.} other{Ticks the {count} days it was due, so your stats start with your history.}} You can untick any day later.'**
  String suppHistoryBody(int count);

  /// No description provided for @suppHistoryYes.
  ///
  /// In en, this message translates to:
  /// **'Tick them'**
  String get suppHistoryYes;

  /// No description provided for @suppHistoryNo.
  ///
  /// In en, this message translates to:
  /// **'Start empty'**
  String get suppHistoryNo;

  /// No description provided for @suppHistoryDone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day ticked} other{{count} days ticked}}'**
  String suppHistoryDone(int count);

  /// No description provided for @hcSection.
  ///
  /// In en, this message translates to:
  /// **'Health Connect'**
  String get hcSection;

  /// No description provided for @hcFoodWrite.
  ///
  /// In en, this message translates to:
  /// **'Save your meals'**
  String get hcFoodWrite;

  /// No description provided for @hcFoodWriteHint.
  ///
  /// In en, this message translates to:
  /// **'Each food you log goes to Health Connect with its calories and nutrients, so other apps count it too. Also sends the last 30 days.'**
  String get hcFoodWriteHint;

  /// No description provided for @monthlyAvgTitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly average'**
  String get monthlyAvgTitle;

  /// No description provided for @yearlyAvgTitle.
  ///
  /// In en, this message translates to:
  /// **'Yearly average'**
  String get yearlyAvgTitle;

  /// No description provided for @weightDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this weigh-in?'**
  String get weightDeleteTitle;

  /// No description provided for @filterPinHint.
  ///
  /// In en, this message translates to:
  /// **'Hold a filter to pin it to the bar'**
  String get filterPinHint;

  /// No description provided for @filterUnpinned.
  ///
  /// In en, this message translates to:
  /// **'Unpinned from the bar'**
  String get filterUnpinned;

  /// No description provided for @voicePointStart.
  ///
  /// In en, this message translates to:
  /// **'When you start, it tells you the first set. If you don\'t rest, it tells you the next one right away.'**
  String get voicePointStart;

  /// No description provided for @dayStartSetting.
  ///
  /// In en, this message translates to:
  /// **'Day starts'**
  String get dayStartSetting;

  /// No description provided for @dayStartMidnight.
  ///
  /// In en, this message translates to:
  /// **'Midnight'**
  String get dayStartMidnight;

  /// No description provided for @dayStartHint.
  ///
  /// In en, this message translates to:
  /// **'Anything you log before this time (workouts, meals, water) counts for the day before. Handy if you go to bed late.'**
  String get dayStartHint;

  /// No description provided for @voiceLangLabel.
  ///
  /// In en, this message translates to:
  /// **'Voice language'**
  String get voiceLangLabel;

  /// No description provided for @voiceLangSame.
  ///
  /// In en, this message translates to:
  /// **'Same as the app'**
  String get voiceLangSame;

  /// No description provided for @voiceLangHint.
  ///
  /// In en, this message translates to:
  /// **'It can differ from the app\'s'**
  String get voiceLangHint;

  /// No description provided for @platesFrom.
  ///
  /// In en, this message translates to:
  /// **'Plates at {gym}'**
  String platesFrom(String gym);

  /// No description provided for @platesStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard plates'**
  String get platesStandard;

  /// No description provided for @platesSetYours.
  ///
  /// In en, this message translates to:
  /// **'Set yours'**
  String get platesSetYours;

  /// No description provided for @progScheme.
  ///
  /// In en, this message translates to:
  /// **'Set scheme'**
  String get progScheme;

  /// No description provided for @progSchemeStraight.
  ///
  /// In en, this message translates to:
  /// **'Straight'**
  String get progSchemeStraight;

  /// No description provided for @progSchemeTop.
  ///
  /// In en, this message translates to:
  /// **'Top set'**
  String get progSchemeTop;

  /// No description provided for @progSchemePyramid.
  ///
  /// In en, this message translates to:
  /// **'Pyramid'**
  String get progSchemePyramid;

  /// No description provided for @progSchemeTopHint.
  ///
  /// In en, this message translates to:
  /// **'One heavy set, then lighter ones. The heavy one decides when to go up.'**
  String get progSchemeTopHint;

  /// No description provided for @progSchemePyramidHint.
  ///
  /// In en, this message translates to:
  /// **'Each set lighter with 2 more reps. The first one decides when to go up.'**
  String get progSchemePyramidHint;

  /// No description provided for @progSchemeDrop.
  ///
  /// In en, this message translates to:
  /// **'Lighter sets'**
  String get progSchemeDrop;

  /// No description provided for @progSchemeNext.
  ///
  /// In en, this message translates to:
  /// **'Next time'**
  String get progSchemeNext;

  /// No description provided for @shareInstagramStory.
  ///
  /// In en, this message translates to:
  /// **'Share to your Instagram story'**
  String get shareInstagramStory;

  /// No description provided for @progWave.
  ///
  /// In en, this message translates to:
  /// **'5/3/1'**
  String get progWave;

  /// No description provided for @progWaveHint.
  ///
  /// In en, this message translates to:
  /// **'4 weeks: 5s, 3s, 5/3/1 and a light one, on a training max. Hit the last set and it goes up.'**
  String get progWaveHint;

  /// No description provided for @progWaveTm.
  ///
  /// In en, this message translates to:
  /// **'Training max'**
  String get progWaveTm;

  /// No description provided for @progWaveStep.
  ///
  /// In en, this message translates to:
  /// **'Up each cycle'**
  String get progWaveStep;

  /// No description provided for @progWaveExtra.
  ///
  /// In en, this message translates to:
  /// **'Light extra sets'**
  String get progWaveExtra;

  /// No description provided for @progWaveFail.
  ///
  /// In en, this message translates to:
  /// **'Missed it? Lower by'**
  String get progWaveFail;

  /// No description provided for @progWaveWeek.
  ///
  /// In en, this message translates to:
  /// **'Week {n} of 4'**
  String progWaveWeek(int n);

  /// No description provided for @progWaveNoTm.
  ///
  /// In en, this message translates to:
  /// **'Set your training max to start: about 90 % of your best single.'**
  String get progWaveNoTm;

  /// No description provided for @nextWave.
  ///
  /// In en, this message translates to:
  /// **'week {n} of 4 · last set, all you can'**
  String nextWave(int n);

  /// No description provided for @nextWaveLight.
  ///
  /// In en, this message translates to:
  /// **'light week: the cycle closes here'**
  String get nextWaveLight;

  /// No description provided for @repOfN.
  ///
  /// In en, this message translates to:
  /// **'Rep {n} of {total}'**
  String repOfN(int n, int total);

  /// No description provided for @repHold.
  ///
  /// In en, this message translates to:
  /// **'Hold each rep'**
  String get repHold;

  /// No description provided for @repHoldHint.
  ///
  /// In en, this message translates to:
  /// **'For rehab and control'**
  String get repHoldHint;

  /// No description provided for @repHoldOn.
  ///
  /// In en, this message translates to:
  /// **'Counts every hold for you'**
  String get repHoldOn;

  /// No description provided for @startRepHold.
  ///
  /// In en, this message translates to:
  /// **'Start · {reps} × {s} s'**
  String startRepHold(int reps, int s);

  /// No description provided for @rampUsed.
  ///
  /// In en, this message translates to:
  /// **'Your automatic warm-ups use it'**
  String get rampUsed;

  /// No description provided for @rampAdd.
  ///
  /// In en, this message translates to:
  /// **'Add step'**
  String get rampAdd;

  /// No description provided for @rampStep.
  ///
  /// In en, this message translates to:
  /// **'Warm-up step {n}'**
  String rampStep(int n);

  /// No description provided for @rampPct.
  ///
  /// In en, this message translates to:
  /// **'Of your working weight'**
  String get rampPct;

  /// No description provided for @rampReps.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get rampReps;

  /// No description provided for @rampRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove step'**
  String get rampRemove;

  /// No description provided for @rampReset.
  ///
  /// In en, this message translates to:
  /// **'Back to the usual ramp'**
  String get rampReset;

  /// No description provided for @detailTargetPectoralisMajor.
  ///
  /// In en, this message translates to:
  /// **'Pectoralis major'**
  String get detailTargetPectoralisMajor;

  /// No description provided for @detailTargetPectoralisMajorClavicular.
  ///
  /// In en, this message translates to:
  /// **'Pectoralis major (clavicular part)'**
  String get detailTargetPectoralisMajorClavicular;

  /// No description provided for @detailTargetPectoralisMajorSternocostal.
  ///
  /// In en, this message translates to:
  /// **'Pectoralis major (sternocostal part)'**
  String get detailTargetPectoralisMajorSternocostal;

  /// No description provided for @detailTargetPectoralisMajorAbdominal.
  ///
  /// In en, this message translates to:
  /// **'Pectoralis major (abdominal part)'**
  String get detailTargetPectoralisMajorAbdominal;

  /// No description provided for @detailTargetPectoralisMinor.
  ///
  /// In en, this message translates to:
  /// **'Pectoralis minor'**
  String get detailTargetPectoralisMinor;

  /// No description provided for @detailTargetDeltoidAnterior.
  ///
  /// In en, this message translates to:
  /// **'Front of the shoulder (anterior deltoid)'**
  String get detailTargetDeltoidAnterior;

  /// No description provided for @detailTargetDeltoidLateral.
  ///
  /// In en, this message translates to:
  /// **'Side of the shoulder (lateral deltoid)'**
  String get detailTargetDeltoidLateral;

  /// No description provided for @detailTargetDeltoidPosterior.
  ///
  /// In en, this message translates to:
  /// **'Back of the shoulder (posterior deltoid)'**
  String get detailTargetDeltoidPosterior;

  /// No description provided for @detailTargetTrapeziusUpper.
  ///
  /// In en, this message translates to:
  /// **'Upper trapezius'**
  String get detailTargetTrapeziusUpper;

  /// No description provided for @detailTargetTrapeziusMiddle.
  ///
  /// In en, this message translates to:
  /// **'Middle trapezius'**
  String get detailTargetTrapeziusMiddle;

  /// No description provided for @detailTargetTrapeziusLower.
  ///
  /// In en, this message translates to:
  /// **'Lower trapezius'**
  String get detailTargetTrapeziusLower;

  /// No description provided for @detailTargetSerratusAnterior.
  ///
  /// In en, this message translates to:
  /// **'Serratus anterior'**
  String get detailTargetSerratusAnterior;

  /// No description provided for @detailTargetRhomboids.
  ///
  /// In en, this message translates to:
  /// **'Rhomboids'**
  String get detailTargetRhomboids;

  /// No description provided for @detailTargetRhomboidMajor.
  ///
  /// In en, this message translates to:
  /// **'Rhomboid major'**
  String get detailTargetRhomboidMajor;

  /// No description provided for @detailTargetRhomboidMinor.
  ///
  /// In en, this message translates to:
  /// **'Rhomboid minor'**
  String get detailTargetRhomboidMinor;

  /// No description provided for @detailTargetLevatorScapulae.
  ///
  /// In en, this message translates to:
  /// **'Levator scapulae'**
  String get detailTargetLevatorScapulae;

  /// No description provided for @detailTargetLatissimusDorsi.
  ///
  /// In en, this message translates to:
  /// **'Latissimus dorsi'**
  String get detailTargetLatissimusDorsi;

  /// No description provided for @detailTargetTeresMajor.
  ///
  /// In en, this message translates to:
  /// **'Teres major'**
  String get detailTargetTeresMajor;

  /// No description provided for @detailTargetSupraspinatus.
  ///
  /// In en, this message translates to:
  /// **'Supraspinatus'**
  String get detailTargetSupraspinatus;

  /// No description provided for @detailTargetInfraspinatus.
  ///
  /// In en, this message translates to:
  /// **'Infraspinatus'**
  String get detailTargetInfraspinatus;

  /// No description provided for @detailTargetTeresMinor.
  ///
  /// In en, this message translates to:
  /// **'Teres minor'**
  String get detailTargetTeresMinor;

  /// No description provided for @detailTargetSubscapularis.
  ///
  /// In en, this message translates to:
  /// **'Subscapularis'**
  String get detailTargetSubscapularis;

  /// No description provided for @detailTargetBicepsBrachii.
  ///
  /// In en, this message translates to:
  /// **'Front of the arm (biceps)'**
  String get detailTargetBicepsBrachii;

  /// No description provided for @detailTargetBicepsBrachiiLong.
  ///
  /// In en, this message translates to:
  /// **'Front of the arm (biceps, long head)'**
  String get detailTargetBicepsBrachiiLong;

  /// No description provided for @detailTargetBicepsBrachiiShort.
  ///
  /// In en, this message translates to:
  /// **'Front of the arm (biceps, short head)'**
  String get detailTargetBicepsBrachiiShort;

  /// No description provided for @detailTargetBrachialis.
  ///
  /// In en, this message translates to:
  /// **'Brachialis'**
  String get detailTargetBrachialis;

  /// No description provided for @detailTargetBrachioradialis.
  ///
  /// In en, this message translates to:
  /// **'Brachioradialis'**
  String get detailTargetBrachioradialis;

  /// No description provided for @detailTargetTricepsBrachii.
  ///
  /// In en, this message translates to:
  /// **'Back of the arm (triceps)'**
  String get detailTargetTricepsBrachii;

  /// No description provided for @detailTargetTricepsBrachiiLong.
  ///
  /// In en, this message translates to:
  /// **'Back of the arm (triceps, long head)'**
  String get detailTargetTricepsBrachiiLong;

  /// No description provided for @detailTargetTricepsBrachiiLateral.
  ///
  /// In en, this message translates to:
  /// **'Back of the arm (triceps, outer head)'**
  String get detailTargetTricepsBrachiiLateral;

  /// No description provided for @detailTargetTricepsBrachiiMedial.
  ///
  /// In en, this message translates to:
  /// **'Back of the arm (triceps, inner head)'**
  String get detailTargetTricepsBrachiiMedial;

  /// No description provided for @detailTargetAnconeus.
  ///
  /// In en, this message translates to:
  /// **'Anconeus'**
  String get detailTargetAnconeus;

  /// No description provided for @detailTargetForearmPronators.
  ///
  /// In en, this message translates to:
  /// **'Forearm pronators'**
  String get detailTargetForearmPronators;

  /// No description provided for @detailTargetPronatorTeres.
  ///
  /// In en, this message translates to:
  /// **'Pronator teres'**
  String get detailTargetPronatorTeres;

  /// No description provided for @detailTargetPronatorQuadratus.
  ///
  /// In en, this message translates to:
  /// **'Pronator quadratus'**
  String get detailTargetPronatorQuadratus;

  /// No description provided for @detailTargetForearmSupinators.
  ///
  /// In en, this message translates to:
  /// **'Forearm supinators'**
  String get detailTargetForearmSupinators;

  /// No description provided for @detailTargetSupinator.
  ///
  /// In en, this message translates to:
  /// **'Supinator'**
  String get detailTargetSupinator;

  /// No description provided for @detailTargetWristFlexors.
  ///
  /// In en, this message translates to:
  /// **'Wrist flexors'**
  String get detailTargetWristFlexors;

  /// No description provided for @detailTargetFlexorCarpiRadialis.
  ///
  /// In en, this message translates to:
  /// **'Flexor carpi radialis'**
  String get detailTargetFlexorCarpiRadialis;

  /// No description provided for @detailTargetFlexorCarpiUlnaris.
  ///
  /// In en, this message translates to:
  /// **'Flexor carpi ulnaris'**
  String get detailTargetFlexorCarpiUlnaris;

  /// No description provided for @detailTargetPalmarisLongus.
  ///
  /// In en, this message translates to:
  /// **'Palmaris longus'**
  String get detailTargetPalmarisLongus;

  /// No description provided for @detailTargetWristExtensors.
  ///
  /// In en, this message translates to:
  /// **'Wrist extensors'**
  String get detailTargetWristExtensors;

  /// No description provided for @detailTargetExtensorCarpiRadialisLongus.
  ///
  /// In en, this message translates to:
  /// **'Extensor carpi radialis longus'**
  String get detailTargetExtensorCarpiRadialisLongus;

  /// No description provided for @detailTargetExtensorCarpiRadialisBrevis.
  ///
  /// In en, this message translates to:
  /// **'Extensor carpi radialis brevis'**
  String get detailTargetExtensorCarpiRadialisBrevis;

  /// No description provided for @detailTargetExtensorCarpiUlnaris.
  ///
  /// In en, this message translates to:
  /// **'Extensor carpi ulnaris'**
  String get detailTargetExtensorCarpiUlnaris;

  /// No description provided for @detailTargetExtrinsicFingerFlexors.
  ///
  /// In en, this message translates to:
  /// **'Extrinsic finger flexors'**
  String get detailTargetExtrinsicFingerFlexors;

  /// No description provided for @detailTargetFlexorDigitorumSuperficialis.
  ///
  /// In en, this message translates to:
  /// **'Flexor digitorum superficialis'**
  String get detailTargetFlexorDigitorumSuperficialis;

  /// No description provided for @detailTargetFlexorDigitorumProfundus.
  ///
  /// In en, this message translates to:
  /// **'Flexor digitorum profundus'**
  String get detailTargetFlexorDigitorumProfundus;

  /// No description provided for @detailTargetFlexorPollicisLongus.
  ///
  /// In en, this message translates to:
  /// **'Flexor pollicis longus'**
  String get detailTargetFlexorPollicisLongus;

  /// No description provided for @detailTargetExtrinsicFingerExtensors.
  ///
  /// In en, this message translates to:
  /// **'Extrinsic finger extensors'**
  String get detailTargetExtrinsicFingerExtensors;

  /// No description provided for @detailTargetExtensorDigitorum.
  ///
  /// In en, this message translates to:
  /// **'Extensor digitorum'**
  String get detailTargetExtensorDigitorum;

  /// No description provided for @detailTargetExtensorIndicis.
  ///
  /// In en, this message translates to:
  /// **'Extensor indicis'**
  String get detailTargetExtensorIndicis;

  /// No description provided for @detailTargetExtensorDigitiMinimi.
  ///
  /// In en, this message translates to:
  /// **'Extensor digiti minimi'**
  String get detailTargetExtensorDigitiMinimi;

  /// No description provided for @detailTargetExtensorPollicisLongus.
  ///
  /// In en, this message translates to:
  /// **'Extensor pollicis longus'**
  String get detailTargetExtensorPollicisLongus;

  /// No description provided for @detailTargetExtensorPollicisBrevis.
  ///
  /// In en, this message translates to:
  /// **'Extensor pollicis brevis'**
  String get detailTargetExtensorPollicisBrevis;

  /// No description provided for @detailTargetThenarMuscles.
  ///
  /// In en, this message translates to:
  /// **'Thenar muscles'**
  String get detailTargetThenarMuscles;

  /// No description provided for @detailTargetHypothenarMuscles.
  ///
  /// In en, this message translates to:
  /// **'Hypothenar muscles'**
  String get detailTargetHypothenarMuscles;

  /// No description provided for @detailTargetHandInterossei.
  ///
  /// In en, this message translates to:
  /// **'Hand interossei'**
  String get detailTargetHandInterossei;

  /// No description provided for @detailTargetHandLumbricals.
  ///
  /// In en, this message translates to:
  /// **'Hand lumbricals'**
  String get detailTargetHandLumbricals;

  /// No description provided for @detailTargetAdductorPollicis.
  ///
  /// In en, this message translates to:
  /// **'Adductor pollicis'**
  String get detailTargetAdductorPollicis;

  /// No description provided for @detailTargetRectusAbdominis.
  ///
  /// In en, this message translates to:
  /// **'Rectus abdominis'**
  String get detailTargetRectusAbdominis;

  /// No description provided for @detailTargetAbdominalObliques.
  ///
  /// In en, this message translates to:
  /// **'Abdominal obliques'**
  String get detailTargetAbdominalObliques;

  /// No description provided for @detailTargetExternalOblique.
  ///
  /// In en, this message translates to:
  /// **'External oblique'**
  String get detailTargetExternalOblique;

  /// No description provided for @detailTargetInternalOblique.
  ///
  /// In en, this message translates to:
  /// **'Internal oblique'**
  String get detailTargetInternalOblique;

  /// No description provided for @detailTargetTransversusAbdominis.
  ///
  /// In en, this message translates to:
  /// **'Transversus abdominis'**
  String get detailTargetTransversusAbdominis;

  /// No description provided for @detailTargetErectorSpinae.
  ///
  /// In en, this message translates to:
  /// **'Erector spinae'**
  String get detailTargetErectorSpinae;

  /// No description provided for @detailTargetIliocostalis.
  ///
  /// In en, this message translates to:
  /// **'Iliocostalis (erector spinae column)'**
  String get detailTargetIliocostalis;

  /// No description provided for @detailTargetLongissimus.
  ///
  /// In en, this message translates to:
  /// **'Longissimus (erector spinae column)'**
  String get detailTargetLongissimus;

  /// No description provided for @detailTargetSpinalis.
  ///
  /// In en, this message translates to:
  /// **'Spinalis (erector spinae column)'**
  String get detailTargetSpinalis;

  /// No description provided for @detailTargetLumbarMultifidus.
  ///
  /// In en, this message translates to:
  /// **'Lumbar multifidus'**
  String get detailTargetLumbarMultifidus;

  /// No description provided for @detailTargetSemispinalisThoracis.
  ///
  /// In en, this message translates to:
  /// **'Semispinalis thoracis'**
  String get detailTargetSemispinalisThoracis;

  /// No description provided for @detailTargetQuadratusLumborum.
  ///
  /// In en, this message translates to:
  /// **'Quadratus lumborum'**
  String get detailTargetQuadratusLumborum;

  /// No description provided for @detailTargetQuadriceps.
  ///
  /// In en, this message translates to:
  /// **'Quadriceps'**
  String get detailTargetQuadriceps;

  /// No description provided for @detailTargetVasti.
  ///
  /// In en, this message translates to:
  /// **'Vasti'**
  String get detailTargetVasti;

  /// No description provided for @detailTargetRectusFemoris.
  ///
  /// In en, this message translates to:
  /// **'Rectus femoris'**
  String get detailTargetRectusFemoris;

  /// No description provided for @detailTargetVastusLateralis.
  ///
  /// In en, this message translates to:
  /// **'Vastus lateralis'**
  String get detailTargetVastusLateralis;

  /// No description provided for @detailTargetVastusMedialis.
  ///
  /// In en, this message translates to:
  /// **'Vastus medialis'**
  String get detailTargetVastusMedialis;

  /// No description provided for @detailTargetVastusIntermedius.
  ///
  /// In en, this message translates to:
  /// **'Vastus intermedius'**
  String get detailTargetVastusIntermedius;

  /// No description provided for @detailTargetHipExtendingHamstrings.
  ///
  /// In en, this message translates to:
  /// **'Hip-extending hamstrings'**
  String get detailTargetHipExtendingHamstrings;

  /// No description provided for @detailTargetKneeFlexingHamstrings.
  ///
  /// In en, this message translates to:
  /// **'Knee-flexing hamstrings'**
  String get detailTargetKneeFlexingHamstrings;

  /// No description provided for @detailTargetBicepsFemorisLong.
  ///
  /// In en, this message translates to:
  /// **'Biceps femoris (long head)'**
  String get detailTargetBicepsFemorisLong;

  /// No description provided for @detailTargetBicepsFemorisShort.
  ///
  /// In en, this message translates to:
  /// **'Biceps femoris (short head)'**
  String get detailTargetBicepsFemorisShort;

  /// No description provided for @detailTargetSemitendinosus.
  ///
  /// In en, this message translates to:
  /// **'Semitendinosus'**
  String get detailTargetSemitendinosus;

  /// No description provided for @detailTargetSemimembranosus.
  ///
  /// In en, this message translates to:
  /// **'Semimembranosus'**
  String get detailTargetSemimembranosus;

  /// No description provided for @detailTargetGluteusMaximus.
  ///
  /// In en, this message translates to:
  /// **'Gluteus maximus'**
  String get detailTargetGluteusMaximus;

  /// No description provided for @detailTargetGluteusMedius.
  ///
  /// In en, this message translates to:
  /// **'Gluteus medius'**
  String get detailTargetGluteusMedius;

  /// No description provided for @detailTargetGluteusMinimus.
  ///
  /// In en, this message translates to:
  /// **'Gluteus minimus'**
  String get detailTargetGluteusMinimus;

  /// No description provided for @detailTargetGlutealAbductors.
  ///
  /// In en, this message translates to:
  /// **'Gluteal abductors'**
  String get detailTargetGlutealAbductors;

  /// No description provided for @detailTargetTricepsSurae.
  ///
  /// In en, this message translates to:
  /// **'Triceps surae'**
  String get detailTargetTricepsSurae;

  /// No description provided for @detailTargetGastrocnemiusMedial.
  ///
  /// In en, this message translates to:
  /// **'Gastrocnemius (medial head)'**
  String get detailTargetGastrocnemiusMedial;

  /// No description provided for @detailTargetGastrocnemiusLateral.
  ///
  /// In en, this message translates to:
  /// **'Gastrocnemius (lateral head)'**
  String get detailTargetGastrocnemiusLateral;

  /// No description provided for @detailTargetSoleus.
  ///
  /// In en, this message translates to:
  /// **'Soleus'**
  String get detailTargetSoleus;

  /// No description provided for @detailRegionChest.
  ///
  /// In en, this message translates to:
  /// **'Chest'**
  String get detailRegionChest;

  /// No description provided for @detailRegionShoulders.
  ///
  /// In en, this message translates to:
  /// **'Shoulders and upper back'**
  String get detailRegionShoulders;

  /// No description provided for @detailRegionArms.
  ///
  /// In en, this message translates to:
  /// **'Arms and hands'**
  String get detailRegionArms;

  /// No description provided for @detailRegionTrunk.
  ///
  /// In en, this message translates to:
  /// **'Trunk and spine'**
  String get detailRegionTrunk;

  /// No description provided for @detailRegionLegs.
  ///
  /// In en, this message translates to:
  /// **'Glutes and legs'**
  String get detailRegionLegs;

  /// No description provided for @detailTargets.
  ///
  /// In en, this message translates to:
  /// **'Muscles in detail'**
  String get detailTargets;

  /// No description provided for @detailSets.
  ///
  /// In en, this message translates to:
  /// **'Muscles in detail'**
  String get detailSets;

  /// No description provided for @detailEmptySelection.
  ///
  /// In en, this message translates to:
  /// **'None yet'**
  String get detailEmptySelection;

  /// No description provided for @detailSearchTargets.
  ///
  /// In en, this message translates to:
  /// **'Search muscles'**
  String get detailSearchTargets;

  /// No description provided for @detailClear.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get detailClear;

  /// No description provided for @detailReset.
  ///
  /// In en, this message translates to:
  /// **'Restore default'**
  String get detailReset;

  /// No description provided for @detailCreate.
  ///
  /// In en, this message translates to:
  /// **'Your own label'**
  String get detailCreate;

  /// No description provided for @detailLabelName.
  ///
  /// In en, this message translates to:
  /// **'New label'**
  String get detailLabelName;

  /// No description provided for @detailDuplicateLabel.
  ///
  /// In en, this message translates to:
  /// **'That name is already in use'**
  String get detailDuplicateLabel;

  /// No description provided for @detailUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Removed label'**
  String get detailUnavailable;

  /// No description provided for @detailExplain.
  ///
  /// In en, this message translates to:
  /// **'A set counts for every muscle it works.'**
  String get detailExplain;

  /// No description provided for @detailAnatomy.
  ///
  /// In en, this message translates to:
  /// **'Muscles'**
  String get detailAnatomy;

  /// No description provided for @detailGroups.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get detailGroups;

  /// No description provided for @detailCustom.
  ///
  /// In en, this message translates to:
  /// **'Your labels'**
  String get detailCustom;

  /// No description provided for @detailNoSets.
  ///
  /// In en, this message translates to:
  /// **'No sets in this period yet'**
  String get detailNoSets;

  /// No description provided for @detailNoAssigned.
  ///
  /// In en, this message translates to:
  /// **'Edit your exercises to sort these sets'**
  String get detailNoAssigned;

  /// No description provided for @detailShowZero.
  ///
  /// In en, this message translates to:
  /// **'Show untrained ones'**
  String get detailShowZero;

  /// No description provided for @detailZero.
  ///
  /// In en, this message translates to:
  /// **'No sets'**
  String get detailZero;

  /// No description provided for @detailTargetNeckFlexors.
  ///
  /// In en, this message translates to:
  /// **'Neck flexors'**
  String get detailTargetNeckFlexors;

  /// No description provided for @detailTargetNeckExtensors.
  ///
  /// In en, this message translates to:
  /// **'Neck extensors'**
  String get detailTargetNeckExtensors;

  /// No description provided for @detailTargetNeckLateralFlexors.
  ///
  /// In en, this message translates to:
  /// **'Neck lateral flexors'**
  String get detailTargetNeckLateralFlexors;

  /// No description provided for @detailTargetSternocleidomastoid.
  ///
  /// In en, this message translates to:
  /// **'Sternocleidomastoid'**
  String get detailTargetSternocleidomastoid;

  /// No description provided for @detailTargetScaleneAnterior.
  ///
  /// In en, this message translates to:
  /// **'Anterior scalene'**
  String get detailTargetScaleneAnterior;

  /// No description provided for @detailTargetScaleneMiddle.
  ///
  /// In en, this message translates to:
  /// **'Middle scalene'**
  String get detailTargetScaleneMiddle;

  /// No description provided for @detailTargetScalenePosterior.
  ///
  /// In en, this message translates to:
  /// **'Posterior scalene'**
  String get detailTargetScalenePosterior;

  /// No description provided for @detailTargetLongusColli.
  ///
  /// In en, this message translates to:
  /// **'Longus colli'**
  String get detailTargetLongusColli;

  /// No description provided for @detailTargetLongusCapitis.
  ///
  /// In en, this message translates to:
  /// **'Longus capitis'**
  String get detailTargetLongusCapitis;

  /// No description provided for @detailTargetSpleniusCapitis.
  ///
  /// In en, this message translates to:
  /// **'Splenius capitis'**
  String get detailTargetSpleniusCapitis;

  /// No description provided for @detailTargetSpleniusCervicis.
  ///
  /// In en, this message translates to:
  /// **'Splenius cervicis'**
  String get detailTargetSpleniusCervicis;

  /// No description provided for @detailTargetSemispinalisCapitis.
  ///
  /// In en, this message translates to:
  /// **'Semispinalis capitis'**
  String get detailTargetSemispinalisCapitis;

  /// No description provided for @detailTargetSemispinalisCervicis.
  ///
  /// In en, this message translates to:
  /// **'Semispinalis cervicis'**
  String get detailTargetSemispinalisCervicis;

  /// No description provided for @detailTargetCervicalMultifidus.
  ///
  /// In en, this message translates to:
  /// **'Cervical multifidus'**
  String get detailTargetCervicalMultifidus;

  /// No description provided for @detailTargetHipAdductors.
  ///
  /// In en, this message translates to:
  /// **'Hip adductors'**
  String get detailTargetHipAdductors;

  /// No description provided for @detailTargetAdductorMagnus.
  ///
  /// In en, this message translates to:
  /// **'Adductor magnus'**
  String get detailTargetAdductorMagnus;

  /// No description provided for @detailTargetAdductorMagnusAdductor.
  ///
  /// In en, this message translates to:
  /// **'Adductor magnus (adductor part)'**
  String get detailTargetAdductorMagnusAdductor;

  /// No description provided for @detailTargetAdductorMagnusIschiocondylar.
  ///
  /// In en, this message translates to:
  /// **'Adductor magnus (ischiocondylar part)'**
  String get detailTargetAdductorMagnusIschiocondylar;

  /// No description provided for @detailTargetAdductorLongus.
  ///
  /// In en, this message translates to:
  /// **'Adductor longus'**
  String get detailTargetAdductorLongus;

  /// No description provided for @detailTargetAdductorBrevis.
  ///
  /// In en, this message translates to:
  /// **'Adductor brevis'**
  String get detailTargetAdductorBrevis;

  /// No description provided for @detailTargetGracilis.
  ///
  /// In en, this message translates to:
  /// **'Gracilis'**
  String get detailTargetGracilis;

  /// No description provided for @detailTargetPectineus.
  ///
  /// In en, this message translates to:
  /// **'Pectineus'**
  String get detailTargetPectineus;

  /// No description provided for @detailTargetHipFlexors.
  ///
  /// In en, this message translates to:
  /// **'Hip flexors'**
  String get detailTargetHipFlexors;

  /// No description provided for @detailTargetIliopsoas.
  ///
  /// In en, this message translates to:
  /// **'Iliopsoas'**
  String get detailTargetIliopsoas;

  /// No description provided for @detailTargetIliacus.
  ///
  /// In en, this message translates to:
  /// **'Iliacus'**
  String get detailTargetIliacus;

  /// No description provided for @detailTargetPsoasMajor.
  ///
  /// In en, this message translates to:
  /// **'Psoas major'**
  String get detailTargetPsoasMajor;

  /// No description provided for @detailTargetSartorius.
  ///
  /// In en, this message translates to:
  /// **'Sartorius'**
  String get detailTargetSartorius;

  /// No description provided for @detailTargetTensorFasciaeLatae.
  ///
  /// In en, this message translates to:
  /// **'Tensor fasciae latae'**
  String get detailTargetTensorFasciaeLatae;

  /// No description provided for @detailTargetDeepHipRotators.
  ///
  /// In en, this message translates to:
  /// **'Deep hip rotators'**
  String get detailTargetDeepHipRotators;

  /// No description provided for @detailTargetPiriformis.
  ///
  /// In en, this message translates to:
  /// **'Piriformis'**
  String get detailTargetPiriformis;

  /// No description provided for @detailTargetObturatorInternus.
  ///
  /// In en, this message translates to:
  /// **'Obturator internus'**
  String get detailTargetObturatorInternus;

  /// No description provided for @detailTargetObturatorExternus.
  ///
  /// In en, this message translates to:
  /// **'Obturator externus'**
  String get detailTargetObturatorExternus;

  /// No description provided for @detailTargetGemellusSuperior.
  ///
  /// In en, this message translates to:
  /// **'Superior gemellus'**
  String get detailTargetGemellusSuperior;

  /// No description provided for @detailTargetGemellusInferior.
  ///
  /// In en, this message translates to:
  /// **'Inferior gemellus'**
  String get detailTargetGemellusInferior;

  /// No description provided for @detailTargetQuadratusFemoris.
  ///
  /// In en, this message translates to:
  /// **'Quadratus femoris'**
  String get detailTargetQuadratusFemoris;

  /// No description provided for @detailTargetAnkleDorsiflexors.
  ///
  /// In en, this message translates to:
  /// **'Ankle dorsiflexors'**
  String get detailTargetAnkleDorsiflexors;

  /// No description provided for @detailTargetLateralFibularis.
  ///
  /// In en, this message translates to:
  /// **'Lateral fibularis muscles'**
  String get detailTargetLateralFibularis;

  /// No description provided for @detailTargetTibialisAnterior.
  ///
  /// In en, this message translates to:
  /// **'Tibialis anterior'**
  String get detailTargetTibialisAnterior;

  /// No description provided for @detailTargetTibialisPosterior.
  ///
  /// In en, this message translates to:
  /// **'Tibialis posterior'**
  String get detailTargetTibialisPosterior;

  /// No description provided for @detailTargetFibularisLongus.
  ///
  /// In en, this message translates to:
  /// **'Fibularis longus'**
  String get detailTargetFibularisLongus;

  /// No description provided for @detailTargetFibularisBrevis.
  ///
  /// In en, this message translates to:
  /// **'Fibularis brevis'**
  String get detailTargetFibularisBrevis;

  /// No description provided for @detailTargetFibularisTertius.
  ///
  /// In en, this message translates to:
  /// **'Fibularis tertius'**
  String get detailTargetFibularisTertius;

  /// No description provided for @detailTargetExtrinsicToeFlexors.
  ///
  /// In en, this message translates to:
  /// **'Extrinsic toe flexors'**
  String get detailTargetExtrinsicToeFlexors;

  /// No description provided for @detailTargetExtrinsicToeExtensors.
  ///
  /// In en, this message translates to:
  /// **'Extrinsic toe extensors'**
  String get detailTargetExtrinsicToeExtensors;

  /// No description provided for @detailTargetFlexorHallucisLongus.
  ///
  /// In en, this message translates to:
  /// **'Flexor hallucis longus'**
  String get detailTargetFlexorHallucisLongus;

  /// No description provided for @detailTargetFlexorDigitorumLongus.
  ///
  /// In en, this message translates to:
  /// **'Flexor digitorum longus'**
  String get detailTargetFlexorDigitorumLongus;

  /// No description provided for @detailTargetExtensorHallucisLongus.
  ///
  /// In en, this message translates to:
  /// **'Extensor hallucis longus'**
  String get detailTargetExtensorHallucisLongus;

  /// No description provided for @detailTargetExtensorDigitorumLongus.
  ///
  /// In en, this message translates to:
  /// **'Extensor digitorum longus'**
  String get detailTargetExtensorDigitorumLongus;

  /// No description provided for @detailTargetIntrinsicFootMuscles.
  ///
  /// In en, this message translates to:
  /// **'Intrinsic foot muscles'**
  String get detailTargetIntrinsicFootMuscles;

  /// No description provided for @detailTargetAbductorHallucis.
  ///
  /// In en, this message translates to:
  /// **'Abductor hallucis'**
  String get detailTargetAbductorHallucis;

  /// No description provided for @detailTargetFlexorHallucisBrevis.
  ///
  /// In en, this message translates to:
  /// **'Flexor hallucis brevis'**
  String get detailTargetFlexorHallucisBrevis;

  /// No description provided for @detailTargetAdductorHallucis.
  ///
  /// In en, this message translates to:
  /// **'Adductor hallucis'**
  String get detailTargetAdductorHallucis;

  /// No description provided for @detailTargetAbductorDigitiMinimiFoot.
  ///
  /// In en, this message translates to:
  /// **'Abductor digiti minimi (foot)'**
  String get detailTargetAbductorDigitiMinimiFoot;

  /// No description provided for @detailTargetFlexorDigitiMinimiBrevisFoot.
  ///
  /// In en, this message translates to:
  /// **'Flexor digiti minimi brevis (foot)'**
  String get detailTargetFlexorDigitiMinimiBrevisFoot;

  /// No description provided for @detailTargetFlexorDigitorumBrevis.
  ///
  /// In en, this message translates to:
  /// **'Flexor digitorum brevis'**
  String get detailTargetFlexorDigitorumBrevis;

  /// No description provided for @detailTargetQuadratusPlantae.
  ///
  /// In en, this message translates to:
  /// **'Quadratus plantae'**
  String get detailTargetQuadratusPlantae;

  /// No description provided for @detailTargetFootLumbricals.
  ///
  /// In en, this message translates to:
  /// **'Foot lumbricals'**
  String get detailTargetFootLumbricals;

  /// No description provided for @detailTargetPlantarInterossei.
  ///
  /// In en, this message translates to:
  /// **'Plantar interossei'**
  String get detailTargetPlantarInterossei;

  /// No description provided for @detailTargetDorsalFootInterossei.
  ///
  /// In en, this message translates to:
  /// **'Dorsal foot interossei'**
  String get detailTargetDorsalFootInterossei;

  /// No description provided for @detailTargetExtensorDigitorumBrevis.
  ///
  /// In en, this message translates to:
  /// **'Extensor digitorum brevis'**
  String get detailTargetExtensorDigitorumBrevis;

  /// No description provided for @detailTargetExtensorHallucisBrevis.
  ///
  /// In en, this message translates to:
  /// **'Extensor hallucis brevis'**
  String get detailTargetExtensorHallucisBrevis;

  /// No description provided for @detailRegionNeck.
  ///
  /// In en, this message translates to:
  /// **'Neck'**
  String get detailRegionNeck;

  /// No description provided for @detailRegionHip.
  ///
  /// In en, this message translates to:
  /// **'Hip'**
  String get detailRegionHip;

  /// No description provided for @detailRegionFoot.
  ///
  /// In en, this message translates to:
  /// **'Lower leg and foot'**
  String get detailRegionFoot;

  /// No description provided for @detailNoMatches.
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get detailNoMatches;

  /// No description provided for @detailSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get detailSelected;

  /// No description provided for @detailTargetGastrocnemius.
  ///
  /// In en, this message translates to:
  /// **'Gastrocnemius'**
  String get detailTargetGastrocnemius;

  /// No description provided for @detailManageLabel.
  ///
  /// In en, this message translates to:
  /// **'Rename or delete'**
  String get detailManageLabel;

  /// No description provided for @detailDeleteLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete label?'**
  String get detailDeleteLabel;

  /// No description provided for @detailDeleteLabelBody.
  ///
  /// In en, this message translates to:
  /// **'{name} is removed from every exercise that uses it. Your workouts stay as they are.'**
  String detailDeleteLabelBody(String name);

  /// No description provided for @detailCustomName.
  ///
  /// In en, this message translates to:
  /// **'{name} (yours)'**
  String detailCustomName(String name);

  /// No description provided for @detailDuplicateName.
  ///
  /// In en, this message translates to:
  /// **'{name} ({index})'**
  String detailDuplicateName(String name, String index);

  /// No description provided for @detailLabelHint.
  ///
  /// In en, this message translates to:
  /// **'Grip, mobility…'**
  String get detailLabelHint;

  /// No description provided for @detailCreateNamed.
  ///
  /// In en, this message translates to:
  /// **'Add “{name}”'**
  String detailCreateNamed(String name);

  /// No description provided for @detailUnclassifiedSets.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 set has no detail yet.} other{{count} sets have no detail yet.}}'**
  String detailUnclassifiedSets(int count);

  /// No description provided for @runTitle.
  ///
  /// In en, this message translates to:
  /// **'Run & sports'**
  String get runTitle;

  /// No description provided for @runHomeStart.
  ///
  /// In en, this message translates to:
  /// **'Run, walk, hike or ride with GPS'**
  String get runHomeStart;

  /// No description provided for @runHomeWeek.
  ///
  /// In en, this message translates to:
  /// **'{distance} in the last 7 days'**
  String runHomeWeek(String distance);

  /// No description provided for @runStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get runStart;

  /// No description provided for @apTitle.
  ///
  /// In en, this message translates to:
  /// **'Automatic pause'**
  String get apTitle;

  /// No description provided for @cycTitle.
  ///
  /// In en, this message translates to:
  /// **'Cycle'**
  String get cycTitle;

  /// No description provided for @cycIntro.
  ///
  /// In en, this message translates to:
  /// **'Log your period and see where you are in your cycle.'**
  String get cycIntro;

  /// No description provided for @cycSetupLife.
  ///
  /// In en, this message translates to:
  /// **'Which fits you best?'**
  String get cycSetupLife;

  /// No description provided for @cycLifeNatural.
  ///
  /// In en, this message translates to:
  /// **'Natural cycle'**
  String get cycLifeNatural;

  /// No description provided for @cycLifeNaturalHint.
  ///
  /// In en, this message translates to:
  /// **'No hormonal birth control'**
  String get cycLifeNaturalHint;

  /// No description provided for @cycLifeIrregular.
  ///
  /// In en, this message translates to:
  /// **'Irregular cycle'**
  String get cycLifeIrregular;

  /// No description provided for @cycLifeIrregularHint.
  ///
  /// In en, this message translates to:
  /// **'The length changes a lot'**
  String get cycLifeIrregularHint;

  /// No description provided for @cycLifeCopper.
  ///
  /// In en, this message translates to:
  /// **'Copper coil'**
  String get cycLifeCopper;

  /// No description provided for @cycLifeCopperHint.
  ///
  /// In en, this message translates to:
  /// **'Your own cycle goes on'**
  String get cycLifeCopperHint;

  /// No description provided for @cycLifeHormonal.
  ///
  /// In en, this message translates to:
  /// **'Hormonal birth control'**
  String get cycLifeHormonal;

  /// No description provided for @cycLifeHormonalHint.
  ///
  /// In en, this message translates to:
  /// **'Pill, ring, patch, hormonal coil, implant or injection'**
  String get cycLifeHormonalHint;

  /// No description provided for @cycLifePregnant.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy'**
  String get cycLifePregnant;

  /// No description provided for @cycLifePregnantHint.
  ///
  /// In en, this message translates to:
  /// **'Or a birth not long ago'**
  String get cycLifePregnantHint;

  /// No description provided for @cycLifeMenopause.
  ///
  /// In en, this message translates to:
  /// **'Around menopause'**
  String get cycLifeMenopause;

  /// No description provided for @cycLifeMenopauseHint.
  ///
  /// In en, this message translates to:
  /// **'Periods change or have stopped'**
  String get cycLifeMenopauseHint;

  /// No description provided for @cycSetupLast.
  ///
  /// In en, this message translates to:
  /// **'First day of your last period'**
  String get cycSetupLast;

  /// No description provided for @cycSetupLastBleed.
  ///
  /// In en, this message translates to:
  /// **'First day of your last bleeding'**
  String get cycSetupLastBleed;

  /// No description provided for @cycDontKnow.
  ///
  /// In en, this message translates to:
  /// **'I don\'t know'**
  String get cycDontKnow;

  /// No description provided for @cycPickDay.
  ///
  /// In en, this message translates to:
  /// **'Pick a day'**
  String get cycPickDay;

  /// No description provided for @cycUsualCycle.
  ///
  /// In en, this message translates to:
  /// **'Usual cycle, from start to start'**
  String get cycUsualCycle;

  /// No description provided for @cycUsualPeriod.
  ///
  /// In en, this message translates to:
  /// **'Usual period'**
  String get cycUsualPeriod;

  /// No description provided for @cycDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 day} other{{n} days}}'**
  String cycDays(int n);

  /// No description provided for @cycSwitchOn.
  ///
  /// In en, this message translates to:
  /// **'Switch on'**
  String get cycSwitchOn;

  /// No description provided for @cycPrivacy.
  ///
  /// In en, this message translates to:
  /// **'What you log here stays on your phone and is part of your backups.'**
  String get cycPrivacy;

  /// No description provided for @cycNotPlan.
  ///
  /// In en, this message translates to:
  /// **'Estimates only. They cannot be used to avoid or plan a pregnancy.'**
  String get cycNotPlan;

  /// No description provided for @cycStarted.
  ///
  /// In en, this message translates to:
  /// **'Period started'**
  String get cycStarted;

  /// No description provided for @cycEnded.
  ///
  /// In en, this message translates to:
  /// **'Period ended'**
  String get cycEnded;

  /// No description provided for @cycBleedStarted.
  ///
  /// In en, this message translates to:
  /// **'Bleeding started'**
  String get cycBleedStarted;

  /// No description provided for @cycBleedEnded.
  ///
  /// In en, this message translates to:
  /// **'Bleeding ended'**
  String get cycBleedEnded;

  /// No description provided for @cycOtherDay.
  ///
  /// In en, this message translates to:
  /// **'Another day'**
  String get cycOtherDay;

  /// No description provided for @cycDay.
  ///
  /// In en, this message translates to:
  /// **'Day {n}'**
  String cycDay(int n);

  /// No description provided for @cycBleedDay.
  ///
  /// In en, this message translates to:
  /// **'Bleeding, day {n}'**
  String cycBleedDay(int n);

  /// No description provided for @cycNoBleed.
  ///
  /// In en, this message translates to:
  /// **'No bleeding today'**
  String get cycNoBleed;

  /// No description provided for @cycRingLabel.
  ///
  /// In en, this message translates to:
  /// **'Cycle day {n}'**
  String cycRingLabel(int n);

  /// No description provided for @cycPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get cycPeriod;

  /// No description provided for @cycFollicular.
  ///
  /// In en, this message translates to:
  /// **'Follicular'**
  String get cycFollicular;

  /// No description provided for @cycOvulation.
  ///
  /// In en, this message translates to:
  /// **'Ovulation'**
  String get cycOvulation;

  /// No description provided for @cycLuteal.
  ///
  /// In en, this message translates to:
  /// **'Luteal'**
  String get cycLuteal;

  /// No description provided for @cycEstimated.
  ///
  /// In en, this message translates to:
  /// **'estimated'**
  String get cycEstimated;

  /// No description provided for @cycPeriodLine.
  ///
  /// In en, this message translates to:
  /// **'The first days of a new cycle. The lining of the womb leaves the body.'**
  String get cycPeriodLine;

  /// No description provided for @cycFollicularLine.
  ///
  /// In en, this message translates to:
  /// **'The days after your period. An egg is getting ready.'**
  String get cycFollicularLine;

  /// No description provided for @cycOvulationLine.
  ///
  /// In en, this message translates to:
  /// **'An egg may be released around now. Dates alone cannot tell the exact day.'**
  String get cycOvulationLine;

  /// No description provided for @cycLutealLine.
  ///
  /// In en, this message translates to:
  /// **'The days between ovulation and your next period.'**
  String get cycLutealLine;

  /// No description provided for @cycPmsLine.
  ///
  /// In en, this message translates to:
  /// **'The last days before a period (PMS days). Some people feel tired, low or bloated now, others notice nothing.'**
  String get cycPmsLine;

  /// No description provided for @cycNext.
  ///
  /// In en, this message translates to:
  /// **'Next period'**
  String get cycNext;

  /// No description provided for @cycOvulationRow.
  ///
  /// In en, this message translates to:
  /// **'Ovulation'**
  String get cycOvulationRow;

  /// No description provided for @cycExpected.
  ///
  /// In en, this message translates to:
  /// **'expected {range}'**
  String cycExpected(String range);

  /// No description provided for @cycOvulationRange.
  ///
  /// In en, this message translates to:
  /// **'estimated {range}'**
  String cycOvulationRange(String range);

  /// No description provided for @cycRange.
  ///
  /// In en, this message translates to:
  /// **'{from} to {to}'**
  String cycRange(String from, String to);

  /// No description provided for @cycLate.
  ///
  /// In en, this message translates to:
  /// **'Later than expected. The estimate was {range}. Cycles change from time to time.'**
  String cycLate(String range);

  /// No description provided for @cycBasis.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Based on your last cycle. It gets better with each period.} other{Based on your last {n} cycles.}}'**
  String cycBasis(int n);

  /// No description provided for @cycBasisSetup.
  ///
  /// In en, this message translates to:
  /// **'Based on the length you entered. It gets better with each period.'**
  String get cycBasisSetup;

  /// No description provided for @cycFew.
  ///
  /// In en, this message translates to:
  /// **'Not enough to say yet. After your next period the app can estimate a date.'**
  String get cycFew;

  /// No description provided for @cycFewIrregular.
  ///
  /// In en, this message translates to:
  /// **'Not enough to say yet. With an irregular cycle the app needs three full cycles.'**
  String get cycFewIrregular;

  /// No description provided for @cycNoStart.
  ///
  /// In en, this message translates to:
  /// **'Log the first day of your period and the count starts.'**
  String get cycNoStart;

  /// No description provided for @cycUneven.
  ///
  /// In en, this message translates to:
  /// **'Your cycles vary a lot, so the app gives no date.'**
  String get cycUneven;

  /// No description provided for @cycOld.
  ///
  /// In en, this message translates to:
  /// **'Your last logged period started on {date}. Log the next one and the count starts again.'**
  String cycOld(String date);

  /// No description provided for @cycWhyHormonal.
  ///
  /// In en, this message translates to:
  /// **'Hormonal birth control changes the natural cycle, so the app does not estimate phases or dates. You can log bleeding and how you feel.'**
  String get cycWhyHormonal;

  /// No description provided for @cycWhyPregnant.
  ///
  /// In en, this message translates to:
  /// **'In pregnancy and the time after a birth there are no regular phases, so the app does not estimate any. You can log bleeding and how you feel.'**
  String get cycWhyPregnant;

  /// No description provided for @cycWhyMenopause.
  ///
  /// In en, this message translates to:
  /// **'Around menopause the cycle changes from month to month, so the app does not estimate phases or dates. You can log bleeding and how you feel.'**
  String get cycWhyMenopause;

  /// No description provided for @cycEndAsk.
  ///
  /// In en, this message translates to:
  /// **'Has your period ended?'**
  String get cycEndAsk;

  /// No description provided for @cycEndAskBody.
  ///
  /// In en, this message translates to:
  /// **'Easy to forget. It started on {date}.'**
  String cycEndAskBody(String date);

  /// No description provided for @cycEndYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, about {date}'**
  String cycEndYes(String date);

  /// No description provided for @cycEndStill.
  ///
  /// In en, this message translates to:
  /// **'Still going'**
  String get cycEndStill;

  /// No description provided for @cycToday.
  ///
  /// In en, this message translates to:
  /// **'How is today?'**
  String get cycToday;

  /// No description provided for @cycFlow.
  ///
  /// In en, this message translates to:
  /// **'Flow'**
  String get cycFlow;

  /// No description provided for @cycSpotting.
  ///
  /// In en, this message translates to:
  /// **'Spotting'**
  String get cycSpotting;

  /// No description provided for @cycLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get cycLight;

  /// No description provided for @cycMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get cycMedium;

  /// No description provided for @cycHeavy.
  ///
  /// In en, this message translates to:
  /// **'Heavy'**
  String get cycHeavy;

  /// No description provided for @cycSoaking.
  ///
  /// In en, this message translates to:
  /// **'I change pad or tampon every 1 to 2 hours'**
  String get cycSoaking;

  /// No description provided for @cycFlowAsk.
  ///
  /// In en, this message translates to:
  /// **'Is this your period? Then tap Period started.'**
  String get cycFlowAsk;

  /// No description provided for @cycSigns.
  ///
  /// In en, this message translates to:
  /// **'How you feel'**
  String get cycSigns;

  /// No description provided for @cycCramps.
  ///
  /// In en, this message translates to:
  /// **'Cramps'**
  String get cycCramps;

  /// No description provided for @cycHeadache.
  ///
  /// In en, this message translates to:
  /// **'Headache'**
  String get cycHeadache;

  /// No description provided for @cycBloating.
  ///
  /// In en, this message translates to:
  /// **'Bloating'**
  String get cycBloating;

  /// No description provided for @cycBreasts.
  ///
  /// In en, this message translates to:
  /// **'Tender breasts'**
  String get cycBreasts;

  /// No description provided for @cycBackPain.
  ///
  /// In en, this message translates to:
  /// **'Back pain'**
  String get cycBackPain;

  /// No description provided for @cycTired.
  ///
  /// In en, this message translates to:
  /// **'Tired'**
  String get cycTired;

  /// No description provided for @cycLowMood.
  ///
  /// In en, this message translates to:
  /// **'Low mood'**
  String get cycLowMood;

  /// No description provided for @cycIrritable.
  ///
  /// In en, this message translates to:
  /// **'Irritable'**
  String get cycIrritable;

  /// No description provided for @cycCravings.
  ///
  /// In en, this message translates to:
  /// **'Cravings'**
  String get cycCravings;

  /// No description provided for @cycAcne.
  ///
  /// In en, this message translates to:
  /// **'Acne'**
  String get cycAcne;

  /// No description provided for @cycPoorSleep.
  ///
  /// In en, this message translates to:
  /// **'Poor sleep'**
  String get cycPoorSleep;

  /// No description provided for @cycGoodEnergy.
  ///
  /// In en, this message translates to:
  /// **'Good energy'**
  String get cycGoodEnergy;

  /// No description provided for @cycStrongPain.
  ///
  /// In en, this message translates to:
  /// **'Pain keeps me from normal things'**
  String get cycStrongPain;

  /// No description provided for @cycEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy is fine today'**
  String get cycEasy;

  /// No description provided for @cycEasyBody.
  ///
  /// In en, this message translates to:
  /// **'Lighter weights or fewer sets count too, and gentle movement can ease period pain. If you feel like training as planned, do it.'**
  String get cycEasyBody;

  /// No description provided for @cycEasyMove.
  ///
  /// In en, this message translates to:
  /// **'Mobility'**
  String get cycEasyMove;

  /// No description provided for @cycEasyWalk.
  ///
  /// In en, this message translates to:
  /// **'Walk'**
  String get cycEasyWalk;

  /// No description provided for @cycLogged.
  ///
  /// In en, this message translates to:
  /// **'Logged'**
  String get cycLogged;

  /// No description provided for @cycOpenDay.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to add or change it.'**
  String get cycOpenDay;

  /// No description provided for @cycClearDay.
  ///
  /// In en, this message translates to:
  /// **'Clear this day'**
  String get cycClearDay;

  /// No description provided for @cycJoined.
  ///
  /// In en, this message translates to:
  /// **'Counted as the same period'**
  String get cycJoined;

  /// No description provided for @cycMoved.
  ///
  /// In en, this message translates to:
  /// **'Start moved to {date}'**
  String cycMoved(String date);

  /// No description provided for @cycClose.
  ///
  /// In en, this message translates to:
  /// **'That is close to the last one. Undo if it was a slip.'**
  String get cycClose;

  /// No description provided for @cycPatterns.
  ///
  /// In en, this message translates to:
  /// **'Your patterns'**
  String get cycPatterns;

  /// No description provided for @cycPatWait.
  ///
  /// In en, this message translates to:
  /// **'After 3 full cycles you see here how sleep, mood, energy and training go with your cycle. {n} of 3 so far.'**
  String cycPatWait(int n);

  /// No description provided for @cycPatNone.
  ///
  /// In en, this message translates to:
  /// **'Not enough sleep, mood or workouts logged in these cycles yet.'**
  String get cycPatNone;

  /// No description provided for @cycPatSame.
  ///
  /// In en, this message translates to:
  /// **'About the same in every phase'**
  String get cycPatSame;

  /// No description provided for @cycPatMostly.
  ///
  /// In en, this message translates to:
  /// **'Mostly in'**
  String get cycPatMostly;

  /// No description provided for @cycPatAny.
  ///
  /// In en, this message translates to:
  /// **'In no phase more than in others'**
  String get cycPatAny;

  /// No description provided for @cycPatFoot.
  ///
  /// In en, this message translates to:
  /// **'From your last {n} cycles. This is your log, not a rule.'**
  String cycPatFoot(int n);

  /// No description provided for @cycPatWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts a week'**
  String get cycPatWorkouts;

  /// No description provided for @cycPatEnergy.
  ///
  /// In en, this message translates to:
  /// **'Energy before workouts'**
  String get cycPatEnergy;

  /// No description provided for @cycOutOf5.
  ///
  /// In en, this message translates to:
  /// **'{n} of 5'**
  String cycOutOf5(String n);

  /// No description provided for @cycPhases.
  ///
  /// In en, this message translates to:
  /// **'What the phases mean'**
  String get cycPhases;

  /// No description provided for @cycPmsTitle.
  ///
  /// In en, this message translates to:
  /// **'PMS days'**
  String get cycPmsTitle;

  /// No description provided for @cycPeriodLong.
  ///
  /// In en, this message translates to:
  /// **'Day 1 is the first day of bleeding. A period often lasts 2 to 7 days. Doctors count it as the first part of the follicular phase.'**
  String get cycPeriodLong;

  /// No description provided for @cycFollicularLong.
  ///
  /// In en, this message translates to:
  /// **'From the end of the period to ovulation. This part changes most from cycle to cycle, so it is why some cycles are long and others short.'**
  String get cycFollicularLong;

  /// No description provided for @cycOvulationLong.
  ///
  /// In en, this message translates to:
  /// **'An egg leaves the ovary, for most people 10 to 16 days before the next period. The app counts back from the expected period. The more your cycles vary, the wider the range, and the real day can still be outside of it.'**
  String get cycOvulationLong;

  /// No description provided for @cycLutealLong.
  ///
  /// In en, this message translates to:
  /// **'From ovulation to the next period, about two weeks. The last week of it is marked as PMS days, but signs can start earlier.'**
  String get cycLutealLong;

  /// No description provided for @cycTrainTitle.
  ///
  /// In en, this message translates to:
  /// **'Phases and training'**
  String get cycTrainTitle;

  /// No description provided for @cycTrainLong.
  ///
  /// In en, this message translates to:
  /// **'Studies on training by phase are weak and do not agree. How you feel today is the better guide, so the app never changes a plan or a calorie goal because of a phase.'**
  String get cycTrainLong;

  /// No description provided for @cycDoctor.
  ///
  /// In en, this message translates to:
  /// **'Worth asking a doctor'**
  String get cycDoctor;

  /// No description provided for @cycDoctorFoot.
  ///
  /// In en, this message translates to:
  /// **'Not a diagnosis. It follows general advice for patients.'**
  String get cycDoctorFoot;

  /// No description provided for @cycAlertPregnant.
  ///
  /// In en, this message translates to:
  /// **'Bleeding in pregnancy needs advice right away: call your maternity unit, midwife or doctor. If it is heavy, or you have strong pain or feel faint, call the emergency number. After a birth, some weeks of bleeding are normal, but tell them if it gets heavier.'**
  String get cycAlertPregnant;

  /// No description provided for @cycAlertMenopause.
  ///
  /// In en, this message translates to:
  /// **'You logged bleeding after a year or more without it. It is not usually serious, but a doctor should always check it, even if it happened once.'**
  String get cycAlertMenopause;

  /// No description provided for @cycAlertPain.
  ///
  /// In en, this message translates to:
  /// **'You logged pain that keeps you from normal things. You do not have to put up with that, a doctor can help. If it is severe and painkillers do not help, ask for help the same day.'**
  String get cycAlertPain;

  /// No description provided for @cycAlertHeavy.
  ///
  /// In en, this message translates to:
  /// **'You logged very heavy bleeding. Please tell a doctor. Heavy periods can lower your iron, and a blood test shows it.'**
  String get cycAlertHeavy;

  /// No description provided for @cycAlertLong.
  ///
  /// In en, this message translates to:
  /// **'You logged bleeding for longer than 7 days. Please tell a doctor about it.'**
  String get cycAlertLong;

  /// No description provided for @cycAlertNone.
  ///
  /// In en, this message translates to:
  /// **'Your last logged period started 3 months ago or more. If that is right and you do not know why, see a doctor. Pregnancy, stress, losing weight, or a lot of training with too little food can be reasons.'**
  String get cycAlertNone;

  /// No description provided for @cycAlertBetween.
  ///
  /// In en, this message translates to:
  /// **'You logged bleeding between periods. It is not usually serious, but a doctor should always check it. If you missed a period and your tummy hurts too, ask for help the same day.'**
  String get cycAlertBetween;

  /// No description provided for @cycAlertShort.
  ///
  /// In en, this message translates to:
  /// **'Several of your cycles were shorter than 21 days. A doctor can find out why.'**
  String get cycAlertShort;

  /// No description provided for @cycAlertOften.
  ///
  /// In en, this message translates to:
  /// **'Several of your cycles were longer than {n} days. A doctor can find out why.'**
  String cycAlertOften(int n);

  /// No description provided for @cycSettings.
  ///
  /// In en, this message translates to:
  /// **'Cycle settings'**
  String get cycSettings;

  /// No description provided for @cycSetDetails.
  ///
  /// In en, this message translates to:
  /// **'Details on Home'**
  String get cycSetDetails;

  /// No description provided for @cycSetDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'When off, Home shows only the word Cycle'**
  String get cycSetDetailsHint;

  /// No description provided for @cycSetRemind.
  ///
  /// In en, this message translates to:
  /// **'Reminder a day before the expected period'**
  String get cycSetRemind;

  /// No description provided for @cycSetRemindHint.
  ///
  /// In en, this message translates to:
  /// **'It says only: StrideLift: a note for you'**
  String get cycSetRemindHint;

  /// No description provided for @cycSwitchOff.
  ///
  /// In en, this message translates to:
  /// **'Switch off and keep the data'**
  String get cycSwitchOff;

  /// No description provided for @cycDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete all cycle data'**
  String get cycDelete;

  /// No description provided for @cycDeleteAsk.
  ///
  /// In en, this message translates to:
  /// **'Delete all cycle data?'**
  String get cycDeleteAsk;

  /// No description provided for @cycDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This removes every period, symptom and note you logged here. Older backups still contain them.'**
  String get cycDeleteBody;

  /// No description provided for @cycNotif.
  ///
  /// In en, this message translates to:
  /// **'StrideLift: a note for you'**
  String get cycNotif;

  /// No description provided for @cycNotifChannel.
  ///
  /// In en, this message translates to:
  /// **'Notes for you'**
  String get cycNotifChannel;

  /// No description provided for @cycNotifChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'Reminders you switched on yourself'**
  String get cycNotifChannelWhy;

  /// No description provided for @cycSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Period, phases and how you feel. For anyone who wants it'**
  String get cycSettingHint;

  /// No description provided for @cycOffer.
  ///
  /// In en, this message translates to:
  /// **'Want to log your period and see your cycle phases?'**
  String get cycOffer;

  /// No description provided for @cycWeight.
  ///
  /// In en, this message translates to:
  /// **'Water can add a little weight around a period. It usually goes again.'**
  String get cycWeight;

  /// No description provided for @cycHomeHint.
  ///
  /// In en, this message translates to:
  /// **'Log how you feel'**
  String get cycHomeHint;

  /// No description provided for @apHint.
  ///
  /// In en, this message translates to:
  /// **'Stops the clock when you stand still. Off during timed interval steps.'**
  String get apHint;

  /// No description provided for @apPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused by itself. Move to go on.'**
  String get apPaused;

  /// No description provided for @apGoOn.
  ///
  /// In en, this message translates to:
  /// **'Go on'**
  String get apGoOn;

  /// No description provided for @apFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get apFinish;

  /// No description provided for @apSaidPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get apSaidPaused;

  /// No description provided for @apSaidGoing.
  ///
  /// In en, this message translates to:
  /// **'Going on'**
  String get apSaidGoing;

  /// No description provided for @apFirst.
  ///
  /// In en, this message translates to:
  /// **'You stood still, so the clock stopped. It starts again when you move.'**
  String get apFirst;

  /// No description provided for @apChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get apChange;

  /// No description provided for @apGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get apGotIt;

  /// No description provided for @apOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get apOff;

  /// No description provided for @apFor.
  ///
  /// In en, this message translates to:
  /// **'On for {list}'**
  String apFor(String list);

  /// No description provided for @apStillTitle.
  ///
  /// In en, this message translates to:
  /// **'Still running?'**
  String get apStillTitle;

  /// No description provided for @apStillBody.
  ///
  /// In en, this message translates to:
  /// **'You have been standing still for 30 minutes.'**
  String get apStillBody;

  /// No description provided for @apChannel.
  ///
  /// In en, this message translates to:
  /// **'Automatic pause'**
  String get apChannel;

  /// No description provided for @apChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'Shows when a walk or run has paused by itself'**
  String get apChannelWhy;

  /// No description provided for @apMovingTotal.
  ///
  /// In en, this message translates to:
  /// **'Moving {moving}, total {total}'**
  String apMovingTotal(String moving, String total);

  /// No description provided for @runPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get runPause;

  /// No description provided for @runResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get runResume;

  /// No description provided for @runFinish.
  ///
  /// In en, this message translates to:
  /// **'Hold to finish'**
  String get runFinish;

  /// No description provided for @runDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get runDiscard;

  /// No description provided for @runDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard this activity?'**
  String get runDiscardTitle;

  /// No description provided for @runDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'The route and time recorded so far will be deleted.'**
  String get runDiscardBody;

  /// No description provided for @runRun.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get runRun;

  /// No description provided for @runWalk.
  ///
  /// In en, this message translates to:
  /// **'Walk'**
  String get runWalk;

  /// No description provided for @runHike.
  ///
  /// In en, this message translates to:
  /// **'Hike'**
  String get runHike;

  /// No description provided for @runRide.
  ///
  /// In en, this message translates to:
  /// **'Ride'**
  String get runRide;

  /// No description provided for @runDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get runDistance;

  /// No description provided for @runTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get runTime;

  /// No description provided for @runPaceNow.
  ///
  /// In en, this message translates to:
  /// **'Pace now'**
  String get runPaceNow;

  /// No description provided for @runPaceAvg.
  ///
  /// In en, this message translates to:
  /// **'Average pace'**
  String get runPaceAvg;

  /// No description provided for @runSpeedNow.
  ///
  /// In en, this message translates to:
  /// **'Speed now'**
  String get runSpeedNow;

  /// No description provided for @runSpeedAvg.
  ///
  /// In en, this message translates to:
  /// **'Average speed'**
  String get runSpeedAvg;

  /// No description provided for @runSplit.
  ///
  /// In en, this message translates to:
  /// **'Last km'**
  String get runSplit;

  /// No description provided for @runSearching.
  ///
  /// In en, this message translates to:
  /// **'Looking for GPS'**
  String get runSearching;

  /// No description provided for @runGpsGood.
  ///
  /// In en, this message translates to:
  /// **'GPS ready'**
  String get runGpsGood;

  /// No description provided for @runGpsWeak.
  ///
  /// In en, this message translates to:
  /// **'Weak GPS signal'**
  String get runGpsWeak;

  /// No description provided for @runPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get runPaused;

  /// No description provided for @runRecording.
  ///
  /// In en, this message translates to:
  /// **'Recording'**
  String get runRecording;

  /// No description provided for @runRecovered.
  ///
  /// In en, this message translates to:
  /// **'We saved your activity. Resume it or finish it now.'**
  String get runRecovered;

  /// No description provided for @runDenied.
  ///
  /// In en, this message translates to:
  /// **'Allow location access to record your route.'**
  String get runDenied;

  /// No description provided for @runBlocked.
  ///
  /// In en, this message translates to:
  /// **'Location is blocked. Turn it on in the app\'s settings.'**
  String get runBlocked;

  /// No description provided for @runServiceOff.
  ///
  /// In en, this message translates to:
  /// **'Turn on your phone\'s location to start.'**
  String get runServiceOff;

  /// No description provided for @runOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get runOpenSettings;

  /// No description provided for @runTooShort.
  ///
  /// In en, this message translates to:
  /// **'Too short to save'**
  String get runTooShort;

  /// No description provided for @runIntro.
  ///
  /// In en, this message translates to:
  /// **'Your route is recorded even with the screen off. It is stored on your phone.'**
  String get runIntro;

  /// No description provided for @runNotifText.
  ///
  /// In en, this message translates to:
  /// **'Recording your route'**
  String get runNotifText;

  /// No description provided for @runLogSport.
  ///
  /// In en, this message translates to:
  /// **'Log another sport'**
  String get runLogSport;

  /// No description provided for @runLogHint.
  ///
  /// In en, this message translates to:
  /// **'For anything you did without GPS'**
  String get runLogHint;

  /// No description provided for @runLogDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get runLogDuration;

  /// No description provided for @runLogDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance (optional)'**
  String get runLogDistance;

  /// No description provided for @runLogWhen.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get runLogWhen;

  /// No description provided for @runLogSave.
  ///
  /// In en, this message translates to:
  /// **'Save activity'**
  String get runLogSave;

  /// No description provided for @runLogged.
  ///
  /// In en, this message translates to:
  /// **'Activity saved'**
  String get runLogged;

  /// No description provided for @rpTitle.
  ///
  /// In en, this message translates to:
  /// **'Running plan'**
  String get rpTitle;

  /// No description provided for @rpHint.
  ///
  /// In en, this message translates to:
  /// **'From your first run to a marathon'**
  String get rpHint;

  /// No description provided for @rpAsk.
  ///
  /// In en, this message translates to:
  /// **'What are you running for?'**
  String get rpAsk;

  /// No description provided for @rpGoal5k.
  ///
  /// In en, this message translates to:
  /// **'Run 5 km without stopping'**
  String get rpGoal5k;

  /// No description provided for @rpGoal5kHint.
  ///
  /// In en, this message translates to:
  /// **'For beginners. 9 weeks, 3 runs a week, walking breaks that slowly disappear.'**
  String get rpGoal5kHint;

  /// No description provided for @rpGoalWeeks.
  ///
  /// In en, this message translates to:
  /// **'{weeks} weeks, 3 to 5 runs a week'**
  String rpGoalWeeks(int weeks);

  /// No description provided for @rpHalf.
  ///
  /// In en, this message translates to:
  /// **'Half marathon'**
  String get rpHalf;

  /// No description provided for @rpMarathon.
  ///
  /// In en, this message translates to:
  /// **'Marathon'**
  String get rpMarathon;

  /// No description provided for @rpPerWeek.
  ///
  /// In en, this message translates to:
  /// **'Runs a week'**
  String get rpPerWeek;

  /// No description provided for @rpRaceDate.
  ///
  /// In en, this message translates to:
  /// **'Race date'**
  String get rpRaceDate;

  /// No description provided for @rpRaceNone.
  ///
  /// In en, this message translates to:
  /// **'No date yet'**
  String get rpRaceNone;

  /// No description provided for @rpDays.
  ///
  /// In en, this message translates to:
  /// **'Your days'**
  String get rpDays;

  /// No description provided for @rpDaysHint.
  ///
  /// In en, this message translates to:
  /// **'Pick the days that suit you. A rest day between a faster run and a long run helps.'**
  String get rpDaysHint;

  /// No description provided for @rpBaseAsk.
  ///
  /// In en, this message translates to:
  /// **'Have you run {distance} or more in one go in the last month?'**
  String rpBaseAsk(String distance);

  /// No description provided for @rpYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get rpYes;

  /// No description provided for @rpNotYet.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get rpNotYet;

  /// No description provided for @rpBaseMissing.
  ///
  /// In en, this message translates to:
  /// **'Then build up first. {goal} is a good next step, and you can come back to this one after.'**
  String rpBaseMissing(String goal);

  /// No description provided for @rpChooseGoal.
  ///
  /// In en, this message translates to:
  /// **'Choose: {goal}'**
  String rpChooseGoal(String goal);

  /// No description provided for @rpStartsOn.
  ///
  /// In en, this message translates to:
  /// **'There is plenty of time. The plan starts on {date}. Until then, keep running easy.'**
  String rpStartsOn(String date);

  /// No description provided for @rpStartsLate.
  ///
  /// In en, this message translates to:
  /// **'Your race is {weeks} weeks away, so you join the plan at week {week}.'**
  String rpStartsLate(int weeks, int week);

  /// No description provided for @rpBigStep.
  ///
  /// In en, this message translates to:
  /// **'Your first long run would be about {minutes} min, a big step from your longest run lately. A shorter goal or a later race is safer.'**
  String rpBigStep(int minutes);

  /// No description provided for @rpTooShort.
  ///
  /// In en, this message translates to:
  /// **'{weeks, plural, =1{One week} other{{weeks} weeks}} is too short to get ready safely. A full plan fits a race from {date}, or pick a shorter goal.'**
  String rpTooShort(int weeks, String date);

  /// No description provided for @rpPreview.
  ///
  /// In en, this message translates to:
  /// **'First week: {runs} runs, the longest {first} min. At the peak, the long run is {peak} min.'**
  String rpPreview(int runs, int first, int peak);

  /// No description provided for @rpPreview5k.
  ///
  /// In en, this message translates to:
  /// **'You start with 1 minute of running and 90 seconds of walking, 8 times. In week 9 you run 30 minutes in one go, which is close to 5 km for many people.'**
  String get rpPreview5k;

  /// No description provided for @rpStart.
  ///
  /// In en, this message translates to:
  /// **'Start this plan'**
  String get rpStart;

  /// No description provided for @rpStartAnyway.
  ///
  /// In en, this message translates to:
  /// **'Start anyway'**
  String get rpStartAnyway;

  /// No description provided for @rpCalm.
  ///
  /// In en, this message translates to:
  /// **'New to exercise, pregnant, or living with a heart condition? Check with your doctor before you start.'**
  String get rpCalm;

  /// No description provided for @rpWeekOf.
  ///
  /// In en, this message translates to:
  /// **'Week {week} of {weeks}'**
  String rpWeekOf(int week, int weeks);

  /// No description provided for @rpNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Starts {date}'**
  String rpNotStarted(String date);

  /// No description provided for @rpFinished.
  ///
  /// In en, this message translates to:
  /// **'You finished the plan'**
  String get rpFinished;

  /// No description provided for @rpFinishedBody.
  ///
  /// In en, this message translates to:
  /// **'Take a few easy days, then choose what comes next.'**
  String get rpFinishedBody;

  /// No description provided for @rpToday.
  ///
  /// In en, this message translates to:
  /// **'Today: {run}'**
  String rpToday(String run);

  /// No description provided for @rpNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {day}, {run}'**
  String rpNext(String day, String run);

  /// No description provided for @rpNoneToday.
  ///
  /// In en, this message translates to:
  /// **'No run today'**
  String get rpNoneToday;

  /// No description provided for @rpRanToday.
  ///
  /// In en, this message translates to:
  /// **'You ran today'**
  String get rpRanToday;

  /// No description provided for @rpThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get rpThisWeek;

  /// No description provided for @rpDoneOf.
  ///
  /// In en, this message translates to:
  /// **'{done} of {runs} runs'**
  String rpDoneOf(int done, int runs);

  /// No description provided for @rpMinutesOf.
  ///
  /// In en, this message translates to:
  /// **'{done} of {planned} min'**
  String rpMinutesOf(int done, int planned);

  /// No description provided for @rpAllWeeks.
  ///
  /// In en, this message translates to:
  /// **'Week by week'**
  String get rpAllWeeks;

  /// No description provided for @rpPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get rpPlanned;

  /// No description provided for @rpDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get rpDone;

  /// No description provided for @rpStepDone.
  ///
  /// In en, this message translates to:
  /// **'Week {week} done'**
  String rpStepDone(int week);

  /// No description provided for @rpStepDoneBody.
  ///
  /// In en, this message translates to:
  /// **'Three runs. If they felt fine, move on. If not, one more week like this is a good choice too.'**
  String get rpStepDoneBody;

  /// No description provided for @rpStepNext.
  ///
  /// In en, this message translates to:
  /// **'Go to week {week}'**
  String rpStepNext(int week);

  /// No description provided for @rpStepRepeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat this week'**
  String get rpStepRepeat;

  /// No description provided for @rpStepLast.
  ///
  /// In en, this message translates to:
  /// **'You can run 30 minutes without stopping'**
  String get rpStepLast;

  /// No description provided for @rpStepLastBody.
  ///
  /// In en, this message translates to:
  /// **'That is a real milestone. Keep running three times a week and add a few minutes until you reach 5 km, or start the 10 km plan.'**
  String get rpStepLastBody;

  /// No description provided for @rpSwitchTitle.
  ///
  /// In en, this message translates to:
  /// **'Go to week {week}?'**
  String rpSwitchTitle(int week);

  /// No description provided for @rpSwitchBody.
  ///
  /// In en, this message translates to:
  /// **'The runs of the week you are in start counting again.'**
  String get rpSwitchBody;

  /// No description provided for @rpSwitch.
  ///
  /// In en, this message translates to:
  /// **'Go'**
  String get rpSwitch;

  /// No description provided for @rpChangeDays.
  ///
  /// In en, this message translates to:
  /// **'Change days'**
  String get rpChangeDays;

  /// No description provided for @rpChange.
  ///
  /// In en, this message translates to:
  /// **'Choose another plan'**
  String get rpChange;

  /// No description provided for @rpEnd.
  ///
  /// In en, this message translates to:
  /// **'End this plan'**
  String get rpEnd;

  /// No description provided for @rpEndBody.
  ///
  /// In en, this message translates to:
  /// **'Your runs stay. Only the planned ones go away.'**
  String get rpEndBody;

  /// No description provided for @rpSick.
  ///
  /// In en, this message translates to:
  /// **'Mark a sick day in the calendar and the plan makes room for it.'**
  String get rpSick;

  /// No description provided for @rpKindEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy run'**
  String get rpKindEasy;

  /// No description provided for @rpKindLong.
  ///
  /// In en, this message translates to:
  /// **'Long run'**
  String get rpKindLong;

  /// No description provided for @rpKindFast.
  ///
  /// In en, this message translates to:
  /// **'Faster run'**
  String get rpKindFast;

  /// No description provided for @rpKindSteady.
  ///
  /// In en, this message translates to:
  /// **'Steady run'**
  String get rpKindSteady;

  /// No description provided for @rpKindRecovery.
  ///
  /// In en, this message translates to:
  /// **'Slow recovery run'**
  String get rpKindRecovery;

  /// No description provided for @rpKindRace.
  ///
  /// In en, this message translates to:
  /// **'Race day'**
  String get rpKindRace;

  /// No description provided for @rpKindWalkRun.
  ///
  /// In en, this message translates to:
  /// **'Run and walk'**
  String get rpKindWalkRun;

  /// No description provided for @rpKindRun.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get rpKindRun;

  /// No description provided for @rpEasyHint.
  ///
  /// In en, this message translates to:
  /// **'Slow enough to chat the whole way.'**
  String get rpEasyHint;

  /// No description provided for @rpFastSteps.
  ///
  /// In en, this message translates to:
  /// **'{reps} x {push} fast, {easy} easy between'**
  String rpFastSteps(int reps, String push, String easy);

  /// No description provided for @rpSteadySteps.
  ///
  /// In en, this message translates to:
  /// **'{reps} x {push} brisk but under control'**
  String rpSteadySteps(int reps, String push);

  /// No description provided for @rpWalkSteps.
  ///
  /// In en, this message translates to:
  /// **'{reps} x {push} running, {easy} walking between'**
  String rpWalkSteps(int reps, String push, String easy);

  /// No description provided for @rpRunSteps.
  ///
  /// In en, this message translates to:
  /// **'{time} running, with a walk before and after'**
  String rpRunSteps(String time);

  /// No description provided for @rpRunMinutes.
  ///
  /// In en, this message translates to:
  /// **'{run}, {minutes} min'**
  String rpRunMinutes(String run, int minutes);

  /// No description provided for @rpTodayPlan.
  ///
  /// In en, this message translates to:
  /// **'Today\'s planned run'**
  String get rpTodayPlan;

  /// No description provided for @rpRunRep.
  ///
  /// In en, this message translates to:
  /// **'Run {rep} of {reps}'**
  String rpRunRep(int rep, int reps);

  /// No description provided for @rpRun.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get rpRun;

  /// No description provided for @rpWalk.
  ///
  /// In en, this message translates to:
  /// **'Walk'**
  String get rpWalk;

  /// No description provided for @rpRunDone.
  ///
  /// In en, this message translates to:
  /// **'That was today\'s run'**
  String get rpRunDone;

  /// No description provided for @rpRunDoneSpoken.
  ///
  /// In en, this message translates to:
  /// **'That was today\'s run. Well done.'**
  String get rpRunDoneSpoken;

  /// No description provided for @rpSpokenStep.
  ///
  /// In en, this message translates to:
  /// **'{step}. {size}.'**
  String rpSpokenStep(String step, String size);

  /// No description provided for @rpCap.
  ///
  /// In en, this message translates to:
  /// **'Your longest run lately is {longest}. Today, stay under {cap}.'**
  String rpCap(String longest, String cap);

  /// No description provided for @rpCapPassed.
  ///
  /// In en, this message translates to:
  /// **'You are past {cap}. That is a good place to stop today.'**
  String rpCapPassed(String cap);

  /// No description provided for @rpJumped.
  ///
  /// In en, this message translates to:
  /// **'Your last run was longer than usual. Take it easy.'**
  String get rpJumped;

  /// No description provided for @grTitle.
  ///
  /// In en, this message translates to:
  /// **'Goal race'**
  String get grTitle;

  /// No description provided for @grAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a goal race'**
  String get grAdd;

  /// No description provided for @grAddHint.
  ///
  /// In en, this message translates to:
  /// **'A date to look forward to'**
  String get grAddHint;

  /// No description provided for @grName.
  ///
  /// In en, this message translates to:
  /// **'Name, for example City 10K'**
  String get grName;

  /// No description provided for @grDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get grDistance;

  /// No description provided for @grOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get grOther;

  /// No description provided for @grDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get grDate;

  /// No description provided for @grGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal time'**
  String get grGoal;

  /// No description provided for @grGoalNone.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get grGoalNone;

  /// No description provided for @grGoalHint.
  ///
  /// In en, this message translates to:
  /// **'Hours and minutes, like 1:55. For under an hour, 0:52.'**
  String get grGoalHint;

  /// No description provided for @grGoalLine.
  ///
  /// In en, this message translates to:
  /// **'Goal {time}'**
  String grGoalLine(String time);

  /// No description provided for @grIn.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Tomorrow} other{In {days} days}}'**
  String grIn(int days);

  /// No description provided for @grToday.
  ///
  /// In en, this message translates to:
  /// **'You have done the work. Enjoy it.'**
  String get grToday;

  /// No description provided for @grTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'{race} is today'**
  String grTodayTitle(String race);

  /// No description provided for @grHide.
  ///
  /// In en, this message translates to:
  /// **'Hide this card'**
  String get grHide;

  /// No description provided for @grDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete this race'**
  String get grDelete;

  /// No description provided for @grResult.
  ///
  /// In en, this message translates to:
  /// **'{time} for {distance}'**
  String grResult(String time, String distance);

  /// No description provided for @grPast.
  ///
  /// In en, this message translates to:
  /// **'Past races'**
  String get grPast;

  /// No description provided for @grNoResult.
  ///
  /// In en, this message translates to:
  /// **'No run saved that day'**
  String get grNoResult;

  /// No description provided for @grWas.
  ///
  /// In en, this message translates to:
  /// **'Goal race: {race}'**
  String grWas(String race);

  /// No description provided for @rfHard.
  ///
  /// In en, this message translates to:
  /// **'How hard was it?'**
  String get rfHard;

  /// No description provided for @rfHardHint.
  ///
  /// In en, this message translates to:
  /// **'It makes your training load more accurate.'**
  String get rfHardHint;

  /// No description provided for @rfLaps.
  ///
  /// In en, this message translates to:
  /// **'Interval results'**
  String get rfLaps;

  /// No description provided for @rfLapsAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get rfLapsAverage;

  /// No description provided for @rfLapsAverageWalk.
  ///
  /// In en, this message translates to:
  /// **'Average run'**
  String get rfLapsAverageWalk;

  /// No description provided for @beTitle.
  ///
  /// In en, this message translates to:
  /// **'Fastest times'**
  String get beTitle;

  /// No description provided for @beHint.
  ///
  /// In en, this message translates to:
  /// **'The fastest stretch inside any run, with stops counted.'**
  String get beHint;

  /// No description provided for @beAbout.
  ///
  /// In en, this message translates to:
  /// **'about {time}'**
  String beAbout(String time);

  /// No description provided for @beAboutNote.
  ///
  /// In en, this message translates to:
  /// **'Times marked about come from older or imported runs with fewer points.'**
  String get beAboutNote;

  /// No description provided for @beCheck.
  ///
  /// In en, this message translates to:
  /// **'To check'**
  String get beCheck;

  /// No description provided for @beCheckBody.
  ///
  /// In en, this message translates to:
  /// **'{time} for {distance} is much faster than before. GPS can jump. Is it right?'**
  String beCheckBody(String time, String distance);

  /// No description provided for @beKeep.
  ///
  /// In en, this message translates to:
  /// **'Looks right'**
  String get beKeep;

  /// No description provided for @beLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave it out'**
  String get beLeave;

  /// No description provided for @beLeftOut.
  ///
  /// In en, this message translates to:
  /// **'{distance} is left out of your fastest times.'**
  String beLeftOut(String distance);

  /// No description provided for @beBack.
  ///
  /// In en, this message translates to:
  /// **'Count it again'**
  String get beBack;

  /// No description provided for @tpTitle.
  ///
  /// In en, this message translates to:
  /// **'Your training paces'**
  String get tpTitle;

  /// No description provided for @tpFrom.
  ///
  /// In en, this message translates to:
  /// **'From {distance} in {time} on {date}. These are estimates.'**
  String tpFrom(String distance, String time, String date);

  /// No description provided for @tpEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get tpEasy;

  /// No description provided for @tpEasyHint.
  ///
  /// In en, this message translates to:
  /// **'Most of your running'**
  String get tpEasyHint;

  /// No description provided for @tpThreshold.
  ///
  /// In en, this message translates to:
  /// **'Comfortably hard'**
  String get tpThreshold;

  /// No description provided for @tpThresholdHint.
  ///
  /// In en, this message translates to:
  /// **'Blocks of 8 to 10 min'**
  String get tpThresholdHint;

  /// No description provided for @tpInterval.
  ///
  /// In en, this message translates to:
  /// **'Fast repeats'**
  String get tpInterval;

  /// No description provided for @tpIntervalHint.
  ///
  /// In en, this message translates to:
  /// **'3 to 5 min at a time'**
  String get tpIntervalHint;

  /// No description provided for @tpRaces.
  ///
  /// In en, this message translates to:
  /// **'Likely race times'**
  String get tpRaces;

  /// No description provided for @tpRacesHint.
  ///
  /// In en, this message translates to:
  /// **'An estimate, if you train for the distance.'**
  String get tpRacesHint;

  /// No description provided for @tpRange.
  ///
  /// In en, this message translates to:
  /// **'{low} to {high}'**
  String tpRange(String low, String high);

  /// No description provided for @shTitle.
  ///
  /// In en, this message translates to:
  /// **'Shoes'**
  String get shTitle;

  /// No description provided for @shHint.
  ///
  /// In en, this message translates to:
  /// **'See how far each pair has gone'**
  String get shHint;

  /// No description provided for @shAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a pair'**
  String get shAdd;

  /// No description provided for @shName.
  ///
  /// In en, this message translates to:
  /// **'Name, for example blue trainers'**
  String get shName;

  /// No description provided for @shFor.
  ///
  /// In en, this message translates to:
  /// **'Use for'**
  String get shFor;

  /// No description provided for @shMain.
  ///
  /// In en, this message translates to:
  /// **'Pick this pair by itself'**
  String get shMain;

  /// No description provided for @shRemind.
  ///
  /// In en, this message translates to:
  /// **'Tell me at a distance'**
  String get shRemind;

  /// No description provided for @shRetire.
  ///
  /// In en, this message translates to:
  /// **'Retire this pair'**
  String get shRetire;

  /// No description provided for @shRetireHint.
  ///
  /// In en, this message translates to:
  /// **'Its runs and distance stay'**
  String get shRetireHint;

  /// No description provided for @shUnretire.
  ///
  /// In en, this message translates to:
  /// **'Use this pair again'**
  String get shUnretire;

  /// No description provided for @shRetired.
  ///
  /// In en, this message translates to:
  /// **'Retired'**
  String get shRetired;

  /// No description provided for @shDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete this pair'**
  String get shDelete;

  /// No description provided for @shWorn.
  ///
  /// In en, this message translates to:
  /// **'{name} has done {distance}. You asked to be told.'**
  String shWorn(String name, String distance);

  /// No description provided for @shNone.
  ///
  /// In en, this message translates to:
  /// **'No shoes'**
  String get shNone;

  /// No description provided for @shWhich.
  ///
  /// In en, this message translates to:
  /// **'Which shoes?'**
  String get shWhich;

  /// No description provided for @shWorks.
  ///
  /// In en, this message translates to:
  /// **'{name}, {distance}'**
  String shWorks(String name, String distance);

  /// No description provided for @runPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get runPhoto;

  /// No description provided for @runPhotoTake.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get runPhotoTake;

  /// No description provided for @runPhotoCount.
  ///
  /// In en, this message translates to:
  /// **'Take a photo. {n} taken so far'**
  String runPhotoCount(int n);

  /// No description provided for @runPhotoFailed.
  ///
  /// In en, this message translates to:
  /// **'The photo was not saved. Your run is still recording.'**
  String get runPhotoFailed;

  /// No description provided for @runDiscardPhotos.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{You took 1 photo on this run. What should happen to it?} other{You took {n} photos on this run. What should happen to them?}}'**
  String runDiscardPhotos(int n);

  /// No description provided for @runKeepPhotos.
  ///
  /// In en, this message translates to:
  /// **'Discard run, keep photos'**
  String get runKeepPhotos;

  /// No description provided for @runDeletePhotos.
  ///
  /// In en, this message translates to:
  /// **'Discard run and delete photos'**
  String get runDeletePhotos;

  /// No description provided for @photosAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get photosAll;

  /// No description provided for @photosRuns.
  ///
  /// In en, this message translates to:
  /// **'Runs'**
  String get photosRuns;

  /// No description provided for @stickerSessionPhoto.
  ///
  /// In en, this message translates to:
  /// **'Use photo {n} as background'**
  String stickerSessionPhoto(int n);

  /// No description provided for @runKmSpoken.
  ///
  /// In en, this message translates to:
  /// **'{km, plural, =1{1 kilometre} other{{km} kilometres}}. Last one in {time}.'**
  String runKmSpoken(int km, String time);

  /// No description provided for @wellTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep & mood'**
  String get wellTitle;

  /// No description provided for @wellMoodAsk.
  ///
  /// In en, this message translates to:
  /// **'How do you feel today?'**
  String get wellMoodAsk;

  /// No description provided for @wellMood1.
  ///
  /// In en, this message translates to:
  /// **'Awful'**
  String get wellMood1;

  /// No description provided for @wellMood2.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get wellMood2;

  /// No description provided for @wellMood3.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get wellMood3;

  /// No description provided for @wellMood4.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get wellMood4;

  /// No description provided for @wellMood5.
  ///
  /// In en, this message translates to:
  /// **'Great'**
  String get wellMood5;

  /// No description provided for @wellSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get wellSleep;

  /// No description provided for @wellMood.
  ///
  /// In en, this message translates to:
  /// **'Mood'**
  String get wellMood;

  /// No description provided for @goalsFromToday.
  ///
  /// In en, this message translates to:
  /// **'From today. Earlier days keep their goal.'**
  String get goalsFromToday;

  /// No description provided for @insTitle.
  ///
  /// In en, this message translates to:
  /// **'What we noticed'**
  String get insTitle;

  /// No description provided for @insAll.
  ///
  /// In en, this message translates to:
  /// **'See all {n}'**
  String insAll(int n);

  /// No description provided for @insDismiss.
  ///
  /// In en, this message translates to:
  /// **'Hide for 2 weeks'**
  String get insDismiss;

  /// No description provided for @insHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden for 2 weeks'**
  String get insHidden;

  /// No description provided for @insEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing to point out right now.'**
  String get insEmpty;

  /// No description provided for @insBestTitle.
  ///
  /// In en, this message translates to:
  /// **'New best: {name}'**
  String insBestTitle(String name);

  /// No description provided for @insBestBody.
  ///
  /// In en, this message translates to:
  /// **'{now} estimated max, up from {before}.'**
  String insBestBody(String now, String before);

  /// No description provided for @insBestNext.
  ///
  /// In en, this message translates to:
  /// **'Nice work. Keep the same plan next week.'**
  String get insBestNext;

  /// No description provided for @insTrainTitle.
  ///
  /// In en, this message translates to:
  /// **'You eat less on training days'**
  String get insTrainTitle;

  /// No description provided for @insTrainBody.
  ///
  /// In en, this message translates to:
  /// **'{on} on training days, {off} on other days.'**
  String insTrainBody(String on, String off);

  /// No description provided for @insTrainNext.
  ///
  /// In en, this message translates to:
  /// **'Try adding a snack before or after you train.'**
  String get insTrainNext;

  /// No description provided for @insProteinTitle.
  ///
  /// In en, this message translates to:
  /// **'Protein is below your goal'**
  String get insProteinTitle;

  /// No description provided for @insProteinBody.
  ///
  /// In en, this message translates to:
  /// **'About {got} g a day, goal {goal} g. Gap {gap} g.'**
  String insProteinBody(int got, int goal, int gap);

  /// No description provided for @insFoodAnything.
  ///
  /// In en, this message translates to:
  /// **'Try adding two eggs or a bowl of curd.'**
  String get insFoodAnything;

  /// No description provided for @insFoodVegetarian.
  ///
  /// In en, this message translates to:
  /// **'Try adding a bowl of curd or 100 g of paneer.'**
  String get insFoodVegetarian;

  /// No description provided for @insFoodEggs.
  ///
  /// In en, this message translates to:
  /// **'Try adding two boiled eggs.'**
  String get insFoodEggs;

  /// No description provided for @insFoodVegan.
  ///
  /// In en, this message translates to:
  /// **'Try adding a bowl of dal or 100 g of tofu.'**
  String get insFoodVegan;

  /// No description provided for @insFoodJain.
  ///
  /// In en, this message translates to:
  /// **'Try adding a bowl of curd or moong dal.'**
  String get insFoodJain;

  /// No description provided for @insStallTitle.
  ///
  /// In en, this message translates to:
  /// **'{name} has been steady'**
  String insStallTitle(String name);

  /// No description provided for @insStallBody.
  ///
  /// In en, this message translates to:
  /// **'No new best in {n} sessions. Best {best}.'**
  String insStallBody(int n, String best);

  /// No description provided for @insStallNext.
  ///
  /// In en, this message translates to:
  /// **'Take 10% off the weight and build back up.'**
  String get insStallNext;

  /// No description provided for @insVolumeTitle.
  ///
  /// In en, this message translates to:
  /// **'Fewer sets lately'**
  String get insVolumeTitle;

  /// No description provided for @insVolumeBody.
  ///
  /// In en, this message translates to:
  /// **'Sets per week: {list}.'**
  String insVolumeBody(String list);

  /// No description provided for @insVolumeNext.
  ///
  /// In en, this message translates to:
  /// **'Pick one short workout this week.'**
  String get insVolumeNext;

  /// No description provided for @insWeekendTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekends look different'**
  String get insWeekendTitle;

  /// No description provided for @insWeekendBody.
  ///
  /// In en, this message translates to:
  /// **'{end} on weekend days, {week} on weekdays.'**
  String insWeekendBody(String end, String week);

  /// No description provided for @insWeekendNext.
  ///
  /// In en, this message translates to:
  /// **'Plan one weekend meal ahead if you like.'**
  String get insWeekendNext;

  /// No description provided for @insLogTitle.
  ///
  /// In en, this message translates to:
  /// **'A few days are missing'**
  String get insLogTitle;

  /// No description provided for @insLogBody.
  ///
  /// In en, this message translates to:
  /// **'You logged food on {n} of the last 14 days.'**
  String insLogBody(int n);

  /// No description provided for @insLogNext.
  ///
  /// In en, this message translates to:
  /// **'One quick entry today is enough.'**
  String get insLogNext;

  /// No description provided for @remMinutes.
  ///
  /// In en, this message translates to:
  /// **'{m}m'**
  String remMinutes(int m);

  /// No description provided for @waterRemRow.
  ///
  /// In en, this message translates to:
  /// **'Remind me to drink'**
  String get waterRemRow;

  /// No description provided for @waterRemWhy.
  ///
  /// In en, this message translates to:
  /// **'About 2 hours after your last glass, 8 am to 10 pm.'**
  String get waterRemWhy;

  /// No description provided for @waterRemQuiet.
  ///
  /// In en, this message translates to:
  /// **'Quiet while you are fasting.'**
  String get waterRemQuiet;

  /// No description provided for @waterRemTitle.
  ///
  /// In en, this message translates to:
  /// **'Time for some water'**
  String get waterRemTitle;

  /// No description provided for @waterRemAmount.
  ///
  /// In en, this message translates to:
  /// **'{a} of {b} ml.'**
  String waterRemAmount(String a, String b);

  /// No description provided for @waterRemAmountOz.
  ///
  /// In en, this message translates to:
  /// **'{a} of {b} fl oz.'**
  String waterRemAmountOz(String a, String b);

  /// No description provided for @waterRemBody.
  ///
  /// In en, this message translates to:
  /// **'{amount} Last glass {ago} ago'**
  String waterRemBody(String amount, String ago);

  /// No description provided for @waterRemLater.
  ///
  /// In en, this message translates to:
  /// **'In 1 hour'**
  String get waterRemLater;

  /// No description provided for @waterRemChannel.
  ///
  /// In en, this message translates to:
  /// **'Water reminder'**
  String get waterRemChannel;

  /// No description provided for @waterRemChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'A quiet nudge to drink water'**
  String get waterRemChannelWhy;

  /// No description provided for @waterUndoLast.
  ///
  /// In en, this message translates to:
  /// **'Undo last glass'**
  String get waterUndoLast;

  /// No description provided for @bedRemRow.
  ///
  /// In en, this message translates to:
  /// **'Bedtime reminder'**
  String get bedRemRow;

  /// No description provided for @bedRemWhy.
  ///
  /// In en, this message translates to:
  /// **'Suggested {time}, from your usual wake time and sleep goal.'**
  String bedRemWhy(String time);

  /// No description provided for @bedRemAt.
  ///
  /// In en, this message translates to:
  /// **'Remind me at'**
  String get bedRemAt;

  /// No description provided for @bedRemSuggested.
  ///
  /// In en, this message translates to:
  /// **'Use suggested'**
  String get bedRemSuggested;

  /// No description provided for @bedRemTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to wind down'**
  String get bedRemTitle;

  /// No description provided for @bedRemBody.
  ///
  /// In en, this message translates to:
  /// **'Sleep now to wake around {time}'**
  String bedRemBody(String time);

  /// No description provided for @bedRemLater.
  ///
  /// In en, this message translates to:
  /// **'In 15 min'**
  String get bedRemLater;

  /// No description provided for @bedRemChannel.
  ///
  /// In en, this message translates to:
  /// **'Bedtime reminder'**
  String get bedRemChannel;

  /// No description provided for @bedRemChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'A nudge when it is time for bed'**
  String get bedRemChannelWhy;

  /// No description provided for @glanceAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get glanceAverage;

  /// No description provided for @glanceMissed.
  ///
  /// In en, this message translates to:
  /// **'Sleep missed this week'**
  String get glanceMissed;

  /// No description provided for @glanceBedtime.
  ///
  /// In en, this message translates to:
  /// **'Usual bedtime'**
  String get glanceBedtime;

  /// No description provided for @glanceRegular.
  ///
  /// In en, this message translates to:
  /// **'How regular'**
  String get glanceRegular;

  /// No description provided for @glanceVery.
  ///
  /// In en, this message translates to:
  /// **'Very regular'**
  String get glanceVery;

  /// No description provided for @glanceFairly.
  ///
  /// In en, this message translates to:
  /// **'Fairly regular'**
  String get glanceFairly;

  /// No description provided for @glanceVaries.
  ///
  /// In en, this message translates to:
  /// **'Varies'**
  String get glanceVaries;

  /// No description provided for @glanceHow.
  ///
  /// In en, this message translates to:
  /// **'How this is worked out'**
  String get glanceHow;

  /// No description provided for @glanceHowBody.
  ///
  /// In en, this message translates to:
  /// **'Average and missed sleep use the last 7 days that have sleep. Missed is what was under your goal, added up. Usual bedtime is the average time you went to bed, so nights around midnight count correctly. How regular looks at the night furthest from it: within 30 minutes is very regular, within 75 is fairly regular. Bedtime and regularity need 3 nights.'**
  String get glanceHowBody;

  /// No description provided for @sleepTagWoke.
  ///
  /// In en, this message translates to:
  /// **'Woke up often'**
  String get sleepTagWoke;

  /// No description provided for @sleepTagNightmares.
  ///
  /// In en, this message translates to:
  /// **'Nightmares'**
  String get sleepTagNightmares;

  /// No description provided for @sleepTagSnoring.
  ///
  /// In en, this message translates to:
  /// **'Snoring'**
  String get sleepTagSnoring;

  /// No description provided for @sleepTagScreen.
  ///
  /// In en, this message translates to:
  /// **'Late screen'**
  String get sleepTagScreen;

  /// No description provided for @sleepTagMeal.
  ///
  /// In en, this message translates to:
  /// **'Late meal'**
  String get sleepTagMeal;

  /// No description provided for @sleepTagAlcohol.
  ///
  /// In en, this message translates to:
  /// **'Alcohol'**
  String get sleepTagAlcohol;

  /// No description provided for @sleepTagAdd.
  ///
  /// In en, this message translates to:
  /// **'Add your own'**
  String get sleepTagAdd;

  /// No description provided for @shopTitle.
  ///
  /// In en, this message translates to:
  /// **'Shopping list'**
  String get shopTitle;

  /// No description provided for @shopFromPlan.
  ///
  /// In en, this message translates to:
  /// **'From your plan'**
  String get shopFromPlan;

  /// No description provided for @shopMine.
  ///
  /// In en, this message translates to:
  /// **'My list'**
  String get shopMine;

  /// No description provided for @shopPlanEmpty.
  ///
  /// In en, this message translates to:
  /// **'Set a meal plan for a day of the week and its food shows here.'**
  String get shopPlanEmpty;

  /// No description provided for @shopMineEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add one item, or paste many lines.'**
  String get shopMineEmpty;

  /// No description provided for @shopAddHint.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get shopAddHint;

  /// No description provided for @shopAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get shopAdd;

  /// No description provided for @shopClear.
  ///
  /// In en, this message translates to:
  /// **'Clear ticked'**
  String get shopClear;

  /// No description provided for @shopCleared.
  ///
  /// In en, this message translates to:
  /// **'Ticked items cleared'**
  String get shopCleared;

  /// No description provided for @shopShare.
  ///
  /// In en, this message translates to:
  /// **'Share list'**
  String get shopShare;

  /// No description provided for @shopOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get shopOther;

  /// No description provided for @shopTimes.
  ///
  /// In en, this message translates to:
  /// **'x{n}'**
  String shopTimes(String n);

  /// No description provided for @wrongUnit.
  ///
  /// In en, this message translates to:
  /// **'Did you mean {value}?'**
  String wrongUnit(String value);

  /// No description provided for @wrongUnitYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, {value}'**
  String wrongUnitYes(String value);

  /// No description provided for @wrongUnitNo.
  ///
  /// In en, this message translates to:
  /// **'No, {value}'**
  String wrongUnitNo(String value);

  /// No description provided for @wrongJump.
  ///
  /// In en, this message translates to:
  /// **'{now} is far from your last weigh-in of {last}.'**
  String wrongJump(String now, String last);

  /// No description provided for @wrongJumpTitle.
  ///
  /// In en, this message translates to:
  /// **'Check this weight'**
  String get wrongJumpTitle;

  /// No description provided for @wrongFix.
  ///
  /// In en, this message translates to:
  /// **'Fix it'**
  String get wrongFix;

  /// No description provided for @wrongKeep.
  ///
  /// In en, this message translates to:
  /// **'It is right'**
  String get wrongKeep;

  /// No description provided for @memoTitle.
  ///
  /// In en, this message translates to:
  /// **'Photo, note and time'**
  String get memoTitle;

  /// No description provided for @memoCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get memoCamera;

  /// No description provided for @memoGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get memoGallery;

  /// No description provided for @memoNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Note about this meal'**
  String get memoNoteHint;

  /// No description provided for @memoTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get memoTime;

  /// No description provided for @memoNoTime.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get memoNoTime;

  /// No description provided for @memoRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get memoRemovePhoto;

  /// No description provided for @memoDelete.
  ///
  /// In en, this message translates to:
  /// **'Remove all'**
  String get memoDelete;

  /// No description provided for @memoLogged.
  ///
  /// In en, this message translates to:
  /// **'Logged'**
  String get memoLogged;

  /// No description provided for @memoRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed'**
  String get memoRemoved;

  /// No description provided for @memoPhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Meal photo'**
  String get memoPhotoLabel;

  /// No description provided for @wellLogSleep.
  ///
  /// In en, this message translates to:
  /// **'Log last night'**
  String get wellLogSleep;

  /// No description provided for @wellEditSleep.
  ///
  /// In en, this message translates to:
  /// **'Edit sleep'**
  String get wellEditSleep;

  /// No description provided for @wellBed.
  ///
  /// In en, this message translates to:
  /// **'Fell asleep'**
  String get wellBed;

  /// No description provided for @wellWake.
  ///
  /// In en, this message translates to:
  /// **'Woke up'**
  String get wellWake;

  /// No description provided for @wellQuality.
  ///
  /// In en, this message translates to:
  /// **'How well did you sleep?'**
  String get wellQuality;

  /// No description provided for @finishHeadlineFirst.
  ///
  /// In en, this message translates to:
  /// **'Your first workout is done'**
  String get finishHeadlineFirst;

  /// No description provided for @sameAsLast.
  ///
  /// In en, this message translates to:
  /// **'Same as last time'**
  String get sameAsLast;

  /// No description provided for @sportPickFirst.
  ///
  /// In en, this message translates to:
  /// **'Choose a sport first.'**
  String get sportPickFirst;

  /// No description provided for @lengthHours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get lengthHours;

  /// No description provided for @lengthMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get lengthMinutes;

  /// No description provided for @lengthSeconds.
  ///
  /// In en, this message translates to:
  /// **'Seconds'**
  String get lengthSeconds;

  /// No description provided for @toolNeedsFacts.
  ///
  /// In en, this message translates to:
  /// **'Fill in what is not set to see your result.'**
  String get toolNeedsFacts;

  /// No description provided for @noWeeklyGoal.
  ///
  /// In en, this message translates to:
  /// **'No weekly goal yet'**
  String get noWeeklyGoal;

  /// No description provided for @setGoalShort.
  ///
  /// In en, this message translates to:
  /// **'Set goal'**
  String get setGoalShort;

  /// No description provided for @notSetYet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSetYet;

  /// No description provided for @weightCheckTitle.
  ///
  /// In en, this message translates to:
  /// **'Please check that number'**
  String get weightCheckTitle;

  /// No description provided for @weightRange.
  ///
  /// In en, this message translates to:
  /// **'Body weight must be between {low} and {high}.'**
  String weightRange(String low, String high);

  /// No description provided for @rpDoneOn.
  ///
  /// In en, this message translates to:
  /// **'Done on {day}'**
  String rpDoneOn(String day);

  /// No description provided for @sleepRatedBad.
  ///
  /// In en, this message translates to:
  /// **'Bad'**
  String get sleepRatedBad;

  /// No description provided for @coachBadNight.
  ///
  /// In en, this message translates to:
  /// **'Rough night'**
  String get coachBadNight;

  /// No description provided for @coachSleptFor.
  ///
  /// In en, this message translates to:
  /// **'{time} of sleep'**
  String coachSleptFor(String time);

  /// No description provided for @coachSleptBroken.
  ///
  /// In en, this message translates to:
  /// **'{time} of sleep, not a calm night'**
  String coachSleptBroken(String time);

  /// No description provided for @factBadNight.
  ///
  /// In en, this message translates to:
  /// **'You rated last night\'s sleep {rating}.'**
  String factBadNight(String rating);

  /// No description provided for @wellNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get wellNote;

  /// No description provided for @wellNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Anything worth remembering'**
  String get wellNoteHint;

  /// No description provided for @wellSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get wellSave;

  /// No description provided for @wellDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get wellDelete;

  /// No description provided for @wellGoal.
  ///
  /// In en, this message translates to:
  /// **'Sleep goal'**
  String get wellGoal;

  /// No description provided for @callTeleManas.
  ///
  /// In en, this message translates to:
  /// **'In India: call Tele-MANAS 14416, free, day and night'**
  String get callTeleManas;

  /// No description provided for @callQuitline.
  ///
  /// In en, this message translates to:
  /// **'In India: tobacco quitline 1800 11 2356, free'**
  String get callQuitline;

  /// No description provided for @callDeaddiction.
  ///
  /// In en, this message translates to:
  /// **'In India: de-addiction helpline 14446, free'**
  String get callDeaddiction;

  /// No description provided for @callHint.
  ///
  /// In en, this message translates to:
  /// **'Opens your phone app. You decide if you call.'**
  String get callHint;

  /// No description provided for @callFailed.
  ///
  /// In en, this message translates to:
  /// **'The number is {number}'**
  String callFailed(String number);

  /// No description provided for @moodRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove this mood'**
  String get moodRemove;

  /// No description provided for @moodRemoved.
  ///
  /// In en, this message translates to:
  /// **'Mood removed'**
  String get moodRemoved;

  /// No description provided for @sleepRemoved.
  ///
  /// In en, this message translates to:
  /// **'Night removed'**
  String get sleepRemoved;

  /// No description provided for @lifeKnowTitle.
  ///
  /// In en, this message translates to:
  /// **'Good to know'**
  String get lifeKnowTitle;

  /// No description provided for @lifeKnowAlcohol.
  ///
  /// In en, this message translates to:
  /// **'Alcohol is one of the common causes of trouble sleeping. Source: NHS'**
  String get lifeKnowAlcohol;

  /// No description provided for @lifeKnowCigarettes.
  ///
  /// In en, this message translates to:
  /// **'Counselling and medicine can more than double the chance of stopping smoking. Source: WHO'**
  String get lifeKnowCigarettes;

  /// No description provided for @lifeKnowWeed.
  ///
  /// In en, this message translates to:
  /// **'Weed slows reactions and affects the skills you need to drive safely. Source: WHO'**
  String get lifeKnowWeed;

  /// No description provided for @lifeTitle.
  ///
  /// In en, this message translates to:
  /// **'Lifestyle'**
  String get lifeTitle;

  /// No description provided for @lifeIntro.
  ///
  /// In en, this message translates to:
  /// **'Switch on only what you want to note. You can log a day with one tap.'**
  String get lifeIntro;

  /// No description provided for @lifePrivate.
  ///
  /// In en, this message translates to:
  /// **'Saved with your other data on this phone and in your backups. Never put in reports, shared pictures, reminders or AI texts.'**
  String get lifePrivate;

  /// No description provided for @lifeAgeTitle.
  ///
  /// In en, this message translates to:
  /// **'Add your age first'**
  String get lifeAgeTitle;

  /// No description provided for @lifeAgeBody.
  ///
  /// In en, this message translates to:
  /// **'This page is for people aged 18 or over.'**
  String get lifeAgeBody;

  /// No description provided for @lifeAgeAdd.
  ///
  /// In en, this message translates to:
  /// **'Add my age'**
  String get lifeAgeAdd;

  /// No description provided for @lifeAlcohol.
  ///
  /// In en, this message translates to:
  /// **'Alcohol'**
  String get lifeAlcohol;

  /// No description provided for @lifeCigarettes.
  ///
  /// In en, this message translates to:
  /// **'Cigarettes'**
  String get lifeCigarettes;

  /// No description provided for @lifeWeed.
  ///
  /// In en, this message translates to:
  /// **'Weed'**
  String get lifeWeed;

  /// No description provided for @lifeMasturbation.
  ///
  /// In en, this message translates to:
  /// **'Masturbation'**
  String get lifeMasturbation;

  /// No description provided for @lifeYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get lifeYes;

  /// No description provided for @lifeNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get lifeNo;

  /// No description provided for @lifeRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove answer'**
  String get lifeRemove;

  /// No description provided for @lifeHowManyDrinks.
  ///
  /// In en, this message translates to:
  /// **'Drinks, if you want'**
  String get lifeHowManyDrinks;

  /// No description provided for @lifeHowMany.
  ///
  /// In en, this message translates to:
  /// **'How many, if you want'**
  String get lifeHowMany;

  /// No description provided for @lifeHowOften.
  ///
  /// In en, this message translates to:
  /// **'Times, if you want'**
  String get lifeHowOften;

  /// No description provided for @lifeAddDrink.
  ///
  /// In en, this message translates to:
  /// **'Tap to add. 1 drink here is about 10 g of pure alcohol.'**
  String get lifeAddDrink;

  /// No description provided for @lifeSmallPeg.
  ///
  /// In en, this message translates to:
  /// **'Small peg, 30 ml'**
  String get lifeSmallPeg;

  /// No description provided for @lifeLargePeg.
  ///
  /// In en, this message translates to:
  /// **'Large peg, 60 ml'**
  String get lifeLargePeg;

  /// No description provided for @lifeBeerCan.
  ///
  /// In en, this message translates to:
  /// **'Beer, 330 ml'**
  String get lifeBeerCan;

  /// No description provided for @lifeBeerBottle.
  ///
  /// In en, this message translates to:
  /// **'Beer, 650 ml'**
  String get lifeBeerBottle;

  /// No description provided for @lifeWine.
  ///
  /// In en, this message translates to:
  /// **'Wine, 150 ml'**
  String get lifeWine;

  /// No description provided for @lifeFromSleep.
  ///
  /// In en, this message translates to:
  /// **'Taken from your sleep note.'**
  String get lifeFromSleep;

  /// No description provided for @lifeWeekLine.
  ///
  /// In en, this message translates to:
  /// **'This week: {parts}'**
  String lifeWeekLine(String parts);

  /// No description provided for @lifeAtLeast.
  ///
  /// In en, this message translates to:
  /// **'at least {what}'**
  String lifeAtLeast(String what);

  /// No description provided for @lifeDrinks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 drink} other{{text} drinks}}'**
  String lifeDrinks(num count, String text);

  /// No description provided for @lifeCigs.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 cigarette} other{{count} cigarettes}}'**
  String lifeCigs(int count);

  /// No description provided for @lifeTimes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 time} other{{count} times}}'**
  String lifeTimes(int count);

  /// No description provided for @lifeFreeDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day without} other{{count} days without}}'**
  String lifeFreeDays(int count);

  /// No description provided for @lifeOpenDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day not answered} other{{count} days not answered}}'**
  String lifeOpenDays(int count);

  /// No description provided for @lifeLast14.
  ///
  /// In en, this message translates to:
  /// **'Last 14 days: {yes} yes, {no} no, {open} not answered'**
  String lifeLast14(int yes, int no, int open);

  /// No description provided for @lifeLegendYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get lifeLegendYes;

  /// No description provided for @lifeLegendNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get lifeLegendNo;

  /// No description provided for @lifeLegendOpen.
  ///
  /// In en, this message translates to:
  /// **'Not answered'**
  String get lifeLegendOpen;

  /// No description provided for @lifeAimSet.
  ///
  /// In en, this message translates to:
  /// **'Set my own aim'**
  String get lifeAimSet;

  /// No description provided for @lifeAimTitle.
  ///
  /// In en, this message translates to:
  /// **'My aim: {what}'**
  String lifeAimTitle(String what);

  /// No description provided for @lifeAimHint.
  ///
  /// In en, this message translates to:
  /// **'Only if you want one. You can change it any time.'**
  String get lifeAimHint;

  /// No description provided for @lifeAimNone.
  ///
  /// In en, this message translates to:
  /// **'No aim'**
  String get lifeAimNone;

  /// No description provided for @lifeAimMost.
  ///
  /// In en, this message translates to:
  /// **'At most, each week'**
  String get lifeAimMost;

  /// No description provided for @lifeAimFree.
  ///
  /// In en, this message translates to:
  /// **'Days without, each week'**
  String get lifeAimFree;

  /// No description provided for @lifeAimMostOf.
  ///
  /// In en, this message translates to:
  /// **'at most {what} a week'**
  String lifeAimMostOf(String what);

  /// No description provided for @lifeAimFreeOf.
  ///
  /// In en, this message translates to:
  /// **'{what} a week'**
  String lifeAimFreeOf(String what);

  /// No description provided for @lifeAimDoctor.
  ///
  /// In en, this message translates to:
  /// **'If you drink a lot every day, or shake, sweat or feel sick without alcohol, do not stop suddenly. See a doctor first.'**
  String get lifeAimDoctor;

  /// No description provided for @lifeSaysTitle.
  ///
  /// In en, this message translates to:
  /// **'What your notes say'**
  String get lifeSaysTitle;

  /// No description provided for @lifeSaysWait.
  ///
  /// In en, this message translates to:
  /// **'Your own comparison shows up here after 8 days with a yes and 8 days with a no, when you also log sleep or mood.'**
  String get lifeSaysWait;

  /// No description provided for @lifeSaysFoot.
  ///
  /// In en, this message translates to:
  /// **'Only your own notes. Something else can be the reason.'**
  String get lifeSaysFoot;

  /// No description provided for @lifeAfterAlcohol.
  ///
  /// In en, this message translates to:
  /// **'After evenings with alcohol'**
  String get lifeAfterAlcohol;

  /// No description provided for @lifeAfterCigarettes.
  ///
  /// In en, this message translates to:
  /// **'After days with cigarettes'**
  String get lifeAfterCigarettes;

  /// No description provided for @lifeAfterWeed.
  ///
  /// In en, this message translates to:
  /// **'After days with weed'**
  String get lifeAfterWeed;

  /// No description provided for @lifeSleptLess.
  ///
  /// In en, this message translates to:
  /// **'{after} you slept {time} less.'**
  String lifeSleptLess(String after, String time);

  /// No description provided for @lifeSleptMore.
  ///
  /// In en, this message translates to:
  /// **'{after} you slept {time} more.'**
  String lifeSleptMore(String after, String time);

  /// No description provided for @lifeSleptSame.
  ///
  /// In en, this message translates to:
  /// **'{after} you slept about the same.'**
  String lifeSleptSame(String after);

  /// No description provided for @lifeSleptUnclear.
  ///
  /// In en, this message translates to:
  /// **'{after} your sleep went up and down too much to say.'**
  String lifeSleptUnclear(String after);

  /// No description provided for @lifeMoodLower.
  ///
  /// In en, this message translates to:
  /// **'{after} your mood was lower the next day.'**
  String lifeMoodLower(String after);

  /// No description provided for @lifeMoodHigher.
  ///
  /// In en, this message translates to:
  /// **'{after} your mood was better the next day.'**
  String lifeMoodHigher(String after);

  /// No description provided for @lifeMoodSame.
  ///
  /// In en, this message translates to:
  /// **'{after} your mood was about the same the next day.'**
  String lifeMoodSame(String after);

  /// No description provided for @lifeMoodUnclear.
  ///
  /// In en, this message translates to:
  /// **'{after} your mood went up and down too much to say.'**
  String lifeMoodUnclear(String after);

  /// No description provided for @lifeNumbers.
  ///
  /// In en, this message translates to:
  /// **'{on} after {onDays} days with a yes, {off} after {offDays} days with a no.'**
  String lifeNumbers(String on, int onDays, String off, int offDays);

  /// No description provided for @lifeMinutes.
  ///
  /// In en, this message translates to:
  /// **'{m} minutes'**
  String lifeMinutes(int m);

  /// No description provided for @lifeHelpLink.
  ///
  /// In en, this message translates to:
  /// **'Talk to someone about this'**
  String get lifeHelpLink;

  /// No description provided for @lifeHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'You do not have to do this alone'**
  String get lifeHelpTitle;

  /// No description provided for @lifeHelpBody.
  ///
  /// In en, this message translates to:
  /// **'If you want to cut down or stop, a doctor can help you. Someone you trust can help too.'**
  String get lifeHelpBody;

  /// No description provided for @lifeChoose.
  ///
  /// In en, this message translates to:
  /// **'What I note'**
  String get lifeChoose;

  /// No description provided for @lifeChooseHint.
  ///
  /// In en, this message translates to:
  /// **'Switching one off keeps its notes.'**
  String get lifeChooseHint;

  /// No description provided for @lifeOnHome.
  ///
  /// In en, this message translates to:
  /// **'Show on Home'**
  String get lifeOnHome;

  /// No description provided for @lifeOnHomeHint.
  ///
  /// In en, this message translates to:
  /// **'Home only says Lifestyle, nothing else.'**
  String get lifeOnHomeHint;

  /// No description provided for @lifeDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete all lifestyle notes'**
  String get lifeDelete;

  /// No description provided for @lifeDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all lifestyle notes?'**
  String get lifeDeleteTitle;

  /// No description provided for @lifeDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Every answer, amount and aim goes, and the page switches off. Backups you made before still have them.'**
  String get lifeDeleteBody;

  /// No description provided for @lifeDeleted.
  ///
  /// In en, this message translates to:
  /// **'Lifestyle notes deleted'**
  String get lifeDeleted;

  /// No description provided for @lifeHomeDone.
  ///
  /// In en, this message translates to:
  /// **'Lifestyle, today answered'**
  String get lifeHomeDone;

  /// No description provided for @helpLifeQ.
  ///
  /// In en, this message translates to:
  /// **'Where can I note alcohol or smoking?'**
  String get helpLifeQ;

  /// No description provided for @helpLifeA.
  ///
  /// In en, this message translates to:
  /// **'Open {page} under {more} on Home and switch on what you want. It is off until then. On Home you only see the word {page}, never what you noted.'**
  String helpLifeA(String page, String more);

  /// No description provided for @wellNoSleep.
  ///
  /// In en, this message translates to:
  /// **'No sleep logged yet'**
  String get wellNoSleep;

  /// No description provided for @wellAverage.
  ///
  /// In en, this message translates to:
  /// **'7-day average'**
  String get wellAverage;

  /// No description provided for @wellLast14.
  ///
  /// In en, this message translates to:
  /// **'Last 14 days'**
  String get wellLast14;

  /// No description provided for @wellRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get wellRecent;

  /// No description provided for @wellHours.
  ///
  /// In en, this message translates to:
  /// **'{h}h {m}m'**
  String wellHours(int h, int m);

  /// No description provided for @wellSleepBad.
  ///
  /// In en, this message translates to:
  /// **'Wake-up time must be after you fell asleep'**
  String get wellSleepBad;

  /// No description provided for @moodTagEnergised.
  ///
  /// In en, this message translates to:
  /// **'Energised'**
  String get moodTagEnergised;

  /// No description provided for @moodTagCalm.
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get moodTagCalm;

  /// No description provided for @moodTagFocused.
  ///
  /// In en, this message translates to:
  /// **'Focused'**
  String get moodTagFocused;

  /// No description provided for @moodTagStressed.
  ///
  /// In en, this message translates to:
  /// **'Stressed'**
  String get moodTagStressed;

  /// No description provided for @moodTagTired.
  ///
  /// In en, this message translates to:
  /// **'Tired'**
  String get moodTagTired;

  /// No description provided for @moodTagSore.
  ///
  /// In en, this message translates to:
  /// **'Sore'**
  String get moodTagSore;

  /// No description provided for @moodTagAnxious.
  ///
  /// In en, this message translates to:
  /// **'Anxious'**
  String get moodTagAnxious;

  /// No description provided for @moodTagUnwell.
  ///
  /// In en, this message translates to:
  /// **'Unwell'**
  String get moodTagUnwell;

  /// No description provided for @moodAsk1.
  ///
  /// In en, this message translates to:
  /// **'What is weighing on you?'**
  String get moodAsk1;

  /// No description provided for @moodAsk2.
  ///
  /// In en, this message translates to:
  /// **'What pulled you down today?'**
  String get moodAsk2;

  /// No description provided for @moodAsk3.
  ///
  /// In en, this message translates to:
  /// **'What was in your day?'**
  String get moodAsk3;

  /// No description provided for @moodAsk4.
  ///
  /// In en, this message translates to:
  /// **'What went well today?'**
  String get moodAsk4;

  /// No description provided for @moodAsk5.
  ///
  /// In en, this message translates to:
  /// **'What made it great?'**
  String get moodAsk5;

  /// No description provided for @sleepAsk0.
  ///
  /// In en, this message translates to:
  /// **'Anything about the night?'**
  String get sleepAsk0;

  /// No description provided for @sleepAsk1.
  ///
  /// In en, this message translates to:
  /// **'What kept you awake?'**
  String get sleepAsk1;

  /// No description provided for @sleepAsk2.
  ///
  /// In en, this message translates to:
  /// **'What got in the way?'**
  String get sleepAsk2;

  /// No description provided for @sleepAsk3.
  ///
  /// In en, this message translates to:
  /// **'What was your night like?'**
  String get sleepAsk3;

  /// No description provided for @sleepAsk4.
  ///
  /// In en, this message translates to:
  /// **'What went well?'**
  String get sleepAsk4;

  /// No description provided for @sleepAsk5.
  ///
  /// In en, this message translates to:
  /// **'What helped you sleep so well?'**
  String get sleepAsk5;

  /// No description provided for @dayAskPick.
  ///
  /// In en, this message translates to:
  /// **'Pick any that fit, or none.'**
  String get dayAskPick;

  /// No description provided for @moodTagSad.
  ///
  /// In en, this message translates to:
  /// **'Sad'**
  String get moodTagSad;

  /// No description provided for @moodTagLonely.
  ///
  /// In en, this message translates to:
  /// **'Lonely'**
  String get moodTagLonely;

  /// No description provided for @moodTagArgument.
  ///
  /// In en, this message translates to:
  /// **'Argument'**
  String get moodTagArgument;

  /// No description provided for @moodTagPain.
  ///
  /// In en, this message translates to:
  /// **'Pain'**
  String get moodTagPain;

  /// No description provided for @moodTagMoney.
  ///
  /// In en, this message translates to:
  /// **'Money worries'**
  String get moodTagMoney;

  /// No description provided for @moodTagBadSleep.
  ///
  /// In en, this message translates to:
  /// **'Slept badly'**
  String get moodTagBadSleep;

  /// No description provided for @moodTagWork.
  ///
  /// In en, this message translates to:
  /// **'Work or studies'**
  String get moodTagWork;

  /// No description provided for @moodTagGotDone.
  ///
  /// In en, this message translates to:
  /// **'Got things done'**
  String get moodTagGotDone;

  /// No description provided for @moodTagCompany.
  ///
  /// In en, this message translates to:
  /// **'Good company'**
  String get moodTagCompany;

  /// No description provided for @moodTagBusy.
  ///
  /// In en, this message translates to:
  /// **'Busy day'**
  String get moodTagBusy;

  /// No description provided for @moodTagBored.
  ///
  /// In en, this message translates to:
  /// **'Bored'**
  String get moodTagBored;

  /// No description provided for @moodTagWorkout.
  ///
  /// In en, this message translates to:
  /// **'Good workout'**
  String get moodTagWorkout;

  /// No description provided for @moodTagRested.
  ///
  /// In en, this message translates to:
  /// **'Slept well'**
  String get moodTagRested;

  /// No description provided for @moodTagOutside.
  ///
  /// In en, this message translates to:
  /// **'Time outside'**
  String get moodTagOutside;

  /// No description provided for @moodTagProud.
  ///
  /// In en, this message translates to:
  /// **'Proud'**
  String get moodTagProud;

  /// No description provided for @moodTagRelaxed.
  ///
  /// In en, this message translates to:
  /// **'Relaxed'**
  String get moodTagRelaxed;

  /// No description provided for @moodTagFun.
  ///
  /// In en, this message translates to:
  /// **'Had fun'**
  String get moodTagFun;

  /// No description provided for @moodTagThankful.
  ///
  /// In en, this message translates to:
  /// **'Thankful'**
  String get moodTagThankful;

  /// No description provided for @moodTagGoodNews.
  ///
  /// In en, this message translates to:
  /// **'Good news'**
  String get moodTagGoodNews;

  /// No description provided for @moodTagAngry.
  ///
  /// In en, this message translates to:
  /// **'Angry'**
  String get moodTagAngry;

  /// No description provided for @sleepTagSlow.
  ///
  /// In en, this message translates to:
  /// **'Took long to fall asleep'**
  String get sleepTagSlow;

  /// No description provided for @sleepTagStress.
  ///
  /// In en, this message translates to:
  /// **'Stress'**
  String get sleepTagStress;

  /// No description provided for @sleepTagHot.
  ///
  /// In en, this message translates to:
  /// **'Too hot'**
  String get sleepTagHot;

  /// No description provided for @sleepTagNoise.
  ///
  /// In en, this message translates to:
  /// **'Noise'**
  String get sleepTagNoise;

  /// No description provided for @sleepTagToilet.
  ///
  /// In en, this message translates to:
  /// **'Toilet'**
  String get sleepTagToilet;

  /// No description provided for @sleepTagMosquito.
  ///
  /// In en, this message translates to:
  /// **'Mosquitoes'**
  String get sleepTagMosquito;

  /// No description provided for @sleepTagLateCoffee.
  ///
  /// In en, this message translates to:
  /// **'Late tea or coffee'**
  String get sleepTagLateCoffee;

  /// No description provided for @sleepTagThrough.
  ///
  /// In en, this message translates to:
  /// **'Slept through'**
  String get sleepTagThrough;

  /// No description provided for @sleepTagRested.
  ///
  /// In en, this message translates to:
  /// **'Woke up rested'**
  String get sleepTagRested;

  /// No description provided for @sleepTagQuiet.
  ///
  /// In en, this message translates to:
  /// **'Quiet room'**
  String get sleepTagQuiet;

  /// No description provided for @sleepTagFast.
  ///
  /// In en, this message translates to:
  /// **'Fell asleep fast'**
  String get sleepTagFast;

  /// No description provided for @sleepTagCool.
  ///
  /// In en, this message translates to:
  /// **'Cool room'**
  String get sleepTagCool;

  /// No description provided for @sleepTagUsual.
  ///
  /// In en, this message translates to:
  /// **'Usual bedtime'**
  String get sleepTagUsual;

  /// No description provided for @sleepTagCalm.
  ///
  /// In en, this message translates to:
  /// **'Calm mind'**
  String get sleepTagCalm;

  /// No description provided for @sleepTagEarly.
  ///
  /// In en, this message translates to:
  /// **'Went to bed early'**
  String get sleepTagEarly;

  /// No description provided for @sleepTagActive.
  ///
  /// In en, this message translates to:
  /// **'Active day'**
  String get sleepTagActive;

  /// No description provided for @sleepTagUnwell.
  ///
  /// In en, this message translates to:
  /// **'Pain or unwell'**
  String get sleepTagUnwell;

  /// No description provided for @sleepTagChild.
  ///
  /// In en, this message translates to:
  /// **'Child was awake'**
  String get sleepTagChild;

  /// No description provided for @dayAskMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get dayAskMore;

  /// No description provided for @dayAskLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get dayAskLess;

  /// No description provided for @dayAskOwn.
  ///
  /// In en, this message translates to:
  /// **'Your own word'**
  String get dayAskOwn;

  /// No description provided for @dayAskDropped.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 answer did not fit the new face.} other{{count} answers did not fit the new face.}}'**
  String dayAskDropped(int count);

  /// No description provided for @moodKindLine.
  ///
  /// In en, this message translates to:
  /// **'Some days are heavy. Talking to someone you trust can help.'**
  String get moodKindLine;

  /// No description provided for @moodHeavyTitle.
  ///
  /// In en, this message translates to:
  /// **'It has been hard for a while'**
  String get moodHeavyTitle;

  /// No description provided for @moodHeavyBody.
  ///
  /// In en, this message translates to:
  /// **'You do not have to carry this alone. Please talk to someone you trust, or to a doctor.'**
  String get moodHeavyBody;

  /// No description provided for @moodHeavyClose.
  ///
  /// In en, this message translates to:
  /// **'Close this message'**
  String get moodHeavyClose;

  /// No description provided for @wellRecentMoods.
  ///
  /// In en, this message translates to:
  /// **'Recent moods'**
  String get wellRecentMoods;

  /// No description provided for @coachTitle.
  ///
  /// In en, this message translates to:
  /// **'Coach'**
  String get coachTitle;

  /// No description provided for @coachRest.
  ///
  /// In en, this message translates to:
  /// **'Take a recovery day'**
  String get coachRest;

  /// No description provided for @coachRestBody.
  ///
  /// In en, this message translates to:
  /// **'A walk, some stretching and an early night will help more than another hard session.'**
  String get coachRestBody;

  /// No description provided for @coachLight.
  ///
  /// In en, this message translates to:
  /// **'Train, but keep it light'**
  String get coachLight;

  /// No description provided for @coachLightBody.
  ///
  /// In en, this message translates to:
  /// **'Drop a set or two and stop well before failure.'**
  String get coachLightBody;

  /// No description provided for @coachReady.
  ///
  /// In en, this message translates to:
  /// **'You\'re good to go'**
  String get coachReady;

  /// No description provided for @coachReadyBody.
  ///
  /// In en, this message translates to:
  /// **'Best pick today: {focus}.'**
  String coachReadyBody(String focus);

  /// No description provided for @coachShortSleep.
  ///
  /// In en, this message translates to:
  /// **'Short sleep'**
  String get coachShortSleep;

  /// No description provided for @coachGoodSleep.
  ///
  /// In en, this message translates to:
  /// **'Slept well'**
  String get coachGoodSleep;

  /// No description provided for @coachLowMood.
  ///
  /// In en, this message translates to:
  /// **'Low mood'**
  String get coachLowMood;

  /// No description provided for @coachTiredMuscles.
  ///
  /// In en, this message translates to:
  /// **'Muscles still recovering'**
  String get coachTiredMuscles;

  /// No description provided for @coachFreshMuscles.
  ///
  /// In en, this message translates to:
  /// **'Muscles recovered'**
  String get coachFreshMuscles;

  /// No description provided for @coachLongStreak.
  ///
  /// In en, this message translates to:
  /// **'{days} training days in a row'**
  String coachLongStreak(int days);

  /// No description provided for @coachBigLegs.
  ///
  /// In en, this message translates to:
  /// **'Legs worked hard recently'**
  String get coachBigLegs;

  /// No description provided for @coachRunBuild.
  ///
  /// In en, this message translates to:
  /// **'Room for a run this week'**
  String get coachRunBuild;

  /// No description provided for @coachRunLimit.
  ///
  /// In en, this message translates to:
  /// **'Running more than usual'**
  String get coachRunLimit;

  /// No description provided for @driveTitle.
  ///
  /// In en, this message translates to:
  /// **'Google Drive backup'**
  String get driveTitle;

  /// No description provided for @driveHint.
  ///
  /// In en, this message translates to:
  /// **'Keeps a copy in your own Google Drive, in a private folder that only this app can open.'**
  String get driveHint;

  /// No description provided for @driveConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect Google Drive'**
  String get driveConnect;

  /// No description provided for @driveConnected.
  ///
  /// In en, this message translates to:
  /// **'Google Drive connected'**
  String get driveConnected;

  /// No description provided for @driveDaily.
  ///
  /// In en, this message translates to:
  /// **'Back up every day'**
  String get driveDaily;

  /// No description provided for @driveDailyHint.
  ///
  /// In en, this message translates to:
  /// **'Runs when you leave the app and something changed. The last 7 copies from this phone are kept.'**
  String get driveDailyHint;

  /// No description provided for @driveNow.
  ///
  /// In en, this message translates to:
  /// **'Back up now'**
  String get driveNow;

  /// No description provided for @driveNever.
  ///
  /// In en, this message translates to:
  /// **'No backup yet'**
  String get driveNever;

  /// No description provided for @driveLast.
  ///
  /// In en, this message translates to:
  /// **'Last backup {when}'**
  String driveLast(String when);

  /// No description provided for @driveSaved.
  ///
  /// In en, this message translates to:
  /// **'Backed up to Google Drive'**
  String get driveSaved;

  /// No description provided for @driveNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing to back up yet'**
  String get driveNothing;

  /// No description provided for @driveCopies.
  ///
  /// In en, this message translates to:
  /// **'Saved copies'**
  String get driveCopies;

  /// No description provided for @driveThisPhone.
  ///
  /// In en, this message translates to:
  /// **'This phone'**
  String get driveThisPhone;

  /// No description provided for @driveOtherPhone.
  ///
  /// In en, this message translates to:
  /// **'Another install'**
  String get driveOtherPhone;

  /// No description provided for @driveRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get driveRestore;

  /// No description provided for @driveRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore this backup?'**
  String get driveRestoreTitle;

  /// No description provided for @driveRestoreBody.
  ///
  /// In en, this message translates to:
  /// **'Everything in the app is replaced with the copy from {when}.'**
  String driveRestoreBody(String when);

  /// No description provided for @driveRestored.
  ///
  /// In en, this message translates to:
  /// **'Backup restored'**
  String get driveRestored;

  /// No description provided for @driveDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get driveDisconnect;

  /// No description provided for @driveDisconnectHint.
  ///
  /// In en, this message translates to:
  /// **'Stops backing up. Saved copies stay in your Drive.'**
  String get driveDisconnectHint;

  /// No description provided for @driveSignedOut.
  ///
  /// In en, this message translates to:
  /// **'Google Drive is not connected. Try connecting again.'**
  String get driveSignedOut;

  /// No description provided for @driveOffline.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach Google Drive. Check your internet connection.'**
  String get driveOffline;

  /// No description provided for @driveFull.
  ///
  /// In en, this message translates to:
  /// **'Your Google Drive is full. Free some space and try again.'**
  String get driveFull;

  /// No description provided for @driveBlocked.
  ///
  /// In en, this message translates to:
  /// **'Google refused access. Drive backup may not be set up for this version of the app.'**
  String get driveBlocked;

  /// No description provided for @driveFailed.
  ///
  /// In en, this message translates to:
  /// **'The backup didn\'t finish. Try again.'**
  String get driveFailed;

  /// No description provided for @onbRestoreDrive.
  ///
  /// In en, this message translates to:
  /// **'Restore from Google Drive'**
  String get onbRestoreDrive;

  /// No description provided for @basedOn.
  ///
  /// In en, this message translates to:
  /// **'Based on'**
  String get basedOn;

  /// No description provided for @basedOnLine.
  ///
  /// In en, this message translates to:
  /// **'GymMane by InlitX'**
  String get basedOnLine;

  /// No description provided for @licenceTitle.
  ///
  /// In en, this message translates to:
  /// **'Licence'**
  String get licenceTitle;

  /// No description provided for @licenceLine.
  ///
  /// In en, this message translates to:
  /// **'GNU GPL 3.0, no warranty'**
  String get licenceLine;

  /// No description provided for @supportNote.
  ///
  /// In en, this message translates to:
  /// **'StrideLift is free, with no ads and nothing locked. Bug reports and ideas are welcome on GitHub.'**
  String get supportNote;

  /// No description provided for @appIconBib.
  ///
  /// In en, this message translates to:
  /// **'Bib yellow'**
  String get appIconBib;

  /// No description provided for @coachHardWeek.
  ///
  /// In en, this message translates to:
  /// **'Hard week so far'**
  String get coachHardWeek;

  /// No description provided for @intTitle.
  ///
  /// In en, this message translates to:
  /// **'Guided intervals'**
  String get intTitle;

  /// No description provided for @intHint.
  ///
  /// In en, this message translates to:
  /// **'A voice tells you when to push and when to ease off, even with the screen off.'**
  String get intHint;

  /// No description provided for @intFree.
  ///
  /// In en, this message translates to:
  /// **'Free run, no intervals'**
  String get intFree;

  /// No description provided for @intWalkRun.
  ///
  /// In en, this message translates to:
  /// **'Run and walk'**
  String get intWalkRun;

  /// No description provided for @intSpeed.
  ///
  /// In en, this message translates to:
  /// **'Short repeats'**
  String get intSpeed;

  /// No description provided for @intLong.
  ///
  /// In en, this message translates to:
  /// **'Long repeats'**
  String get intLong;

  /// No description provided for @intTempo.
  ///
  /// In en, this message translates to:
  /// **'Tempo blocks'**
  String get intTempo;

  /// No description provided for @intSummary.
  ///
  /// In en, this message translates to:
  /// **'{reps} x {work}, {rest} easy'**
  String intSummary(int reps, String work, String rest);

  /// No description provided for @intReps.
  ///
  /// In en, this message translates to:
  /// **'Repeats'**
  String get intReps;

  /// No description provided for @intWork.
  ///
  /// In en, this message translates to:
  /// **'Push'**
  String get intWork;

  /// No description provided for @intEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get intEasy;

  /// No description provided for @intWarm.
  ///
  /// In en, this message translates to:
  /// **'Warm-up'**
  String get intWarm;

  /// No description provided for @intCool.
  ///
  /// In en, this message translates to:
  /// **'Cool-down'**
  String get intCool;

  /// No description provided for @intRep.
  ///
  /// In en, this message translates to:
  /// **'Push {rep} of {reps}'**
  String intRep(int rep, int reps);

  /// No description provided for @intNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {step}'**
  String intNext(String step);

  /// No description provided for @intSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip this step'**
  String get intSkip;

  /// No description provided for @intDone.
  ///
  /// In en, this message translates to:
  /// **'Intervals done'**
  String get intDone;

  /// No description provided for @intDoneSpoken.
  ///
  /// In en, this message translates to:
  /// **'Intervals done. Well done.'**
  String get intDoneSpoken;

  /// No description provided for @intWorkSpoken.
  ///
  /// In en, this message translates to:
  /// **'Push {rep} of {reps}. {size}.'**
  String intWorkSpoken(int rep, int reps, String size);

  /// No description provided for @intSecSpoken.
  ///
  /// In en, this message translates to:
  /// **'{n} seconds'**
  String intSecSpoken(int n);

  /// No description provided for @intMinSpoken.
  ///
  /// In en, this message translates to:
  /// **'{n} minutes'**
  String intMinSpoken(int n);

  /// No description provided for @intMetersSpoken.
  ///
  /// In en, this message translates to:
  /// **'{n} metres'**
  String intMetersSpoken(int n);

  /// No description provided for @intKmSpoken.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 kilometre} other{{n} kilometres}}'**
  String intKmSpoken(int n);

  /// No description provided for @formTitle.
  ///
  /// In en, this message translates to:
  /// **'Training load'**
  String get formTitle;

  /// No description provided for @formLearning.
  ///
  /// In en, this message translates to:
  /// **'Getting to know you'**
  String get formLearning;

  /// No description provided for @formLearningBody.
  ///
  /// In en, this message translates to:
  /// **'Log about three weeks of training and this will show whether you are building up or overdoing it.'**
  String get formLearningBody;

  /// No description provided for @formEasy.
  ///
  /// In en, this message translates to:
  /// **'Rested'**
  String get formEasy;

  /// No description provided for @formEasyBody.
  ///
  /// In en, this message translates to:
  /// **'You have done less than usual lately. A good time for a hard session or a race.'**
  String get formEasyBody;

  /// No description provided for @formSteady.
  ///
  /// In en, this message translates to:
  /// **'Building steadily'**
  String get formSteady;

  /// No description provided for @formSteadyBody.
  ///
  /// In en, this message translates to:
  /// **'Your recent training matches what your body is used to. Keep going.'**
  String get formSteadyBody;

  /// No description provided for @formHard.
  ///
  /// In en, this message translates to:
  /// **'Pushing hard'**
  String get formHard;

  /// No description provided for @formHardBody.
  ///
  /// In en, this message translates to:
  /// **'You are doing clearly more than usual. Fine for a short while, then plan easier days.'**
  String get formHardBody;

  /// No description provided for @formTooHard.
  ///
  /// In en, this message translates to:
  /// **'Too much, too soon'**
  String get formTooHard;

  /// No description provided for @formTooHardBody.
  ///
  /// In en, this message translates to:
  /// **'This week is far above what you are used to. Take easy days before the next hard one.'**
  String get formTooHardBody;

  /// No description provided for @formFitness.
  ///
  /// In en, this message translates to:
  /// **'Fitness'**
  String get formFitness;

  /// No description provided for @formFatigue.
  ///
  /// In en, this message translates to:
  /// **'Fatigue'**
  String get formFatigue;

  /// No description provided for @formWeeks.
  ///
  /// In en, this message translates to:
  /// **'Running by week'**
  String get formWeeks;

  /// No description provided for @formThisWeek.
  ///
  /// In en, this message translates to:
  /// **'{km} this week'**
  String formThisWeek(String km);

  /// No description provided for @formHow.
  ///
  /// In en, this message translates to:
  /// **'Each workout gets a load from its length and effort. An hour of lifting counts about 50, an hour of steady running about 100. Fitness is your average over about six weeks, fatigue over about one week. These are estimates, not medical advice.'**
  String get formHow;

  /// No description provided for @formBests.
  ///
  /// In en, this message translates to:
  /// **'Routes and fastest times'**
  String get formBests;

  /// No description provided for @catIndian.
  ///
  /// In en, this message translates to:
  /// **'Indian'**
  String get catIndian;

  /// No description provided for @portionBowl.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 katori} other{{count} katoris}}'**
  String portionBowl(int count);

  /// No description provided for @setPush.
  ///
  /// In en, this message translates to:
  /// **'Chest and arms'**
  String get setPush;

  /// No description provided for @setPull.
  ///
  /// In en, this message translates to:
  /// **'Back and arms'**
  String get setPull;

  /// No description provided for @setLegs.
  ///
  /// In en, this message translates to:
  /// **'Legs'**
  String get setLegs;

  /// No description provided for @setUpper.
  ///
  /// In en, this message translates to:
  /// **'Upper body'**
  String get setUpper;

  /// No description provided for @setLower.
  ///
  /// In en, this message translates to:
  /// **'Lower body'**
  String get setLower;

  /// No description provided for @setFull.
  ///
  /// In en, this message translates to:
  /// **'Full body'**
  String get setFull;

  /// No description provided for @setArms.
  ///
  /// In en, this message translates to:
  /// **'Arms'**
  String get setArms;

  /// No description provided for @setCore.
  ///
  /// In en, this message translates to:
  /// **'Core'**
  String get setCore;

  /// No description provided for @splitTitle.
  ///
  /// In en, this message translates to:
  /// **'My week'**
  String get splitTitle;

  /// No description provided for @splitHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to change it. You can always train something else on the day.'**
  String get splitHint;

  /// No description provided for @splitAuto.
  ///
  /// In en, this message translates to:
  /// **'Suggest for me'**
  String get splitAuto;

  /// No description provided for @splitAutoHint.
  ///
  /// In en, this message translates to:
  /// **'Chosen each day from what you trained and what has recovered'**
  String get splitAutoHint;

  /// No description provided for @splitTwo.
  ///
  /// In en, this message translates to:
  /// **'Two muscles a day'**
  String get splitTwo;

  /// No description provided for @splitPpl6.
  ///
  /// In en, this message translates to:
  /// **'Push, pull, legs twice'**
  String get splitPpl6;

  /// No description provided for @splitPpl3.
  ///
  /// In en, this message translates to:
  /// **'Push, pull, legs once'**
  String get splitPpl3;

  /// No description provided for @splitUl.
  ///
  /// In en, this message translates to:
  /// **'Upper and lower'**
  String get splitUl;

  /// No description provided for @splitOne.
  ///
  /// In en, this message translates to:
  /// **'One body part a day'**
  String get splitOne;

  /// No description provided for @splitFull.
  ///
  /// In en, this message translates to:
  /// **'Full body'**
  String get splitFull;

  /// No description provided for @splitMix.
  ///
  /// In en, this message translates to:
  /// **'Lifting, runs and badminton'**
  String get splitMix;

  /// No description provided for @splitCustom.
  ///
  /// In en, this message translates to:
  /// **'My own mix'**
  String get splitCustom;

  /// No description provided for @splitMore.
  ///
  /// In en, this message translates to:
  /// **'{names} +{count}'**
  String splitMore(String names, int count);

  /// No description provided for @splitDays.
  ///
  /// In en, this message translates to:
  /// **'Your week'**
  String get splitDays;

  /// No description provided for @splitDaysHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to change its muscles, cardio or sports.'**
  String get splitDaysHint;

  /// No description provided for @splitAutoDay.
  ///
  /// In en, this message translates to:
  /// **'Suggested on the day'**
  String get splitAutoDay;

  /// No description provided for @splitRoutineNote.
  ///
  /// In en, this message translates to:
  /// **'If a day has a routine, the routine is shown first.'**
  String get splitRoutineNote;

  /// No description provided for @splitRestHint.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned. Recovery counts too.'**
  String get splitRestHint;

  /// No description provided for @splitSportHint.
  ///
  /// In en, this message translates to:
  /// **'No lifting planned today.'**
  String get splitSportHint;

  /// No description provided for @splitStartSport.
  ///
  /// In en, this message translates to:
  /// **'Start {sport}'**
  String splitStartSport(String sport);

  /// No description provided for @splitReplaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace your own mix?'**
  String get splitReplaceTitle;

  /// No description provided for @splitReplaceBody.
  ///
  /// In en, this message translates to:
  /// **'The week you put together will be replaced by this one.'**
  String get splitReplaceBody;

  /// No description provided for @splitReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get splitReplace;

  /// No description provided for @pickTitle.
  ///
  /// In en, this message translates to:
  /// **'What are you training today?'**
  String get pickTitle;

  /// No description provided for @pickHint.
  ///
  /// In en, this message translates to:
  /// **'Choose as many as you like and mix freely.'**
  String get pickHint;

  /// No description provided for @pickQuick.
  ///
  /// In en, this message translates to:
  /// **'Quick picks'**
  String get pickQuick;

  /// No description provided for @pickMuscles.
  ///
  /// In en, this message translates to:
  /// **'Muscles'**
  String get pickMuscles;

  /// No description provided for @pickSports.
  ///
  /// In en, this message translates to:
  /// **'Cardio and sports'**
  String get pickSports;

  /// No description provided for @pickMoreSports.
  ///
  /// In en, this message translates to:
  /// **'More sports'**
  String get pickMoreSports;

  /// No description provided for @pickOwnExercises.
  ///
  /// In en, this message translates to:
  /// **'Pick exercises myself'**
  String get pickOwnExercises;

  /// No description provided for @pickOwnExercisesHint.
  ///
  /// In en, this message translates to:
  /// **'Build today\'s workout from the full list'**
  String get pickOwnExercisesHint;

  /// No description provided for @pickBack.
  ///
  /// In en, this message translates to:
  /// **'Go back to my plan'**
  String get pickBack;

  /// No description provided for @pickUse.
  ///
  /// In en, this message translates to:
  /// **'Use for today'**
  String get pickUse;

  /// No description provided for @pickRest.
  ///
  /// In en, this message translates to:
  /// **'Make it a rest day'**
  String get pickRest;

  /// No description provided for @pickSaveDay.
  ///
  /// In en, this message translates to:
  /// **'Save day'**
  String get pickSaveDay;

  /// No description provided for @pickChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get pickChange;

  /// No description provided for @pickedToday.
  ///
  /// In en, this message translates to:
  /// **'Your pick'**
  String get pickedToday;

  /// No description provided for @coachReadyRest.
  ///
  /// In en, this message translates to:
  /// **'You are recovered. Enjoy the rest day, or tap Change if you feel like training.'**
  String get coachReadyRest;

  /// No description provided for @targetGroup.
  ///
  /// In en, this message translates to:
  /// **'Targets'**
  String get targetGroup;

  /// No description provided for @targetMain.
  ///
  /// In en, this message translates to:
  /// **'Main muscle'**
  String get targetMain;

  /// No description provided for @targetHelpers.
  ///
  /// In en, this message translates to:
  /// **'Also working'**
  String get targetHelpers;

  /// No description provided for @areaName.
  ///
  /// In en, this message translates to:
  /// **'{id, select, chestMiddle{middle chest} chestUpper{upper chest} chestLower{lower chest} shoulderFront{front of the shoulder} shoulderSide{side of the shoulder} shoulderBack{back of the shoulder} backSides{sides of the back} backMiddle{middle of the back} backLower{lower back} backTop{top of the back} bicepsFront{front of the upper arm} bicepsSide{side of the upper arm} forearm{forearm} tricepsLong{inner back of the upper arm} tricepsOuter{outer back of the upper arm} tricepsInner{back of the arm, near the elbow} thighMid{middle of the front thigh} thighOut{outer side of the front thigh} thighIn{front thigh, above the knee} thighInner{inner thigh} backThighOut{outer back of the thigh} backThighIn{inner back of the thigh} glutes{glutes} hipSide{side of the hip} calfOut{outer calf} calfIn{inner calf} calfDeep{lower calf} absFront{front of the belly} absSide{sides of the belly} other{muscle}}'**
  String areaName(String id);

  /// No description provided for @areaReal.
  ///
  /// In en, this message translates to:
  /// **'{id, select, chestMiddle{Pectoralis major, sternocostal part} chestUpper{Pectoralis major, clavicular part} chestLower{Pectoralis major, abdominal part} shoulderFront{Anterior deltoid} shoulderSide{Lateral deltoid} shoulderBack{Posterior deltoid} backSides{Latissimus dorsi, teres major} backMiddle{Middle and lower trapezius, rhomboids} backLower{Erector spinae} backTop{Upper trapezius} bicepsFront{Biceps brachii} bicepsSide{Brachialis} forearm{Brachioradialis, wrist flexors and extensors} tricepsLong{Triceps brachii, long head} tricepsOuter{Triceps brachii, lateral head} tricepsInner{Triceps brachii, medial head} thighMid{Rectus femoris} thighOut{Vastus lateralis} thighIn{Vastus medialis} thighInner{Hip adductors} backThighOut{Biceps femoris} backThighIn{Semitendinosus, semimembranosus} glutes{Gluteus maximus} hipSide{Gluteus medius} calfOut{Gastrocnemius, lateral head} calfIn{Gastrocnemius, medial head} calfDeep{Soleus} absFront{Rectus abdominis} absSide{Abdominal obliques} other{}}'**
  String areaReal(String id);

  /// No description provided for @areaMost.
  ///
  /// In en, this message translates to:
  /// **'Works most'**
  String get areaMost;

  /// No description provided for @areaHelps.
  ///
  /// In en, this message translates to:
  /// **'Helps'**
  String get areaHelps;

  /// No description provided for @areaNone.
  ///
  /// In en, this message translates to:
  /// **'Little or no work'**
  String get areaNone;

  /// No description provided for @areaMostLine.
  ///
  /// In en, this message translates to:
  /// **'{name}, works most here'**
  String areaMostLine(String name);

  /// No description provided for @areaHelpsLine.
  ///
  /// In en, this message translates to:
  /// **'{name}, helps here'**
  String areaHelpsLine(String name);

  /// No description provided for @areaNoneLine.
  ///
  /// In en, this message translates to:
  /// **'{name}, little or no work here'**
  String areaNoneLine(String name);

  /// No description provided for @areaSetsLine.
  ///
  /// In en, this message translates to:
  /// **'{name}, {sets}'**
  String areaSetsLine(String name, String sets);

  /// No description provided for @areaSets.
  ///
  /// In en, this message translates to:
  /// **'{sets, select, 1{1 set} other{{sets} sets}}'**
  String areaSets(String sets);

  /// No description provided for @areaHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a part to see its name. Double tap to zoom.'**
  String get areaHint;

  /// No description provided for @areaTitle.
  ///
  /// In en, this message translates to:
  /// **'{muscle}, {n, plural, =1{1 part} other{{n} parts}}'**
  String areaTitle(String muscle, int n);

  /// No description provided for @areaUnder.
  ///
  /// In en, this message translates to:
  /// **'Underneath, not on the picture: {names}'**
  String areaUnder(String names);

  /// No description provided for @areaBorders.
  ///
  /// In en, this message translates to:
  /// **'The borders between the parts are simplified.'**
  String get areaBorders;

  /// No description provided for @areaOpen.
  ///
  /// In en, this message translates to:
  /// **'See the parts on the body'**
  String get areaOpen;

  /// No description provided for @figureShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get figureShow;

  /// No description provided for @figureMan.
  ///
  /// In en, this message translates to:
  /// **'Man'**
  String get figureMan;

  /// No description provided for @figureWoman.
  ///
  /// In en, this message translates to:
  /// **'Woman'**
  String get figureWoman;

  /// No description provided for @figureAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get figureAuto;

  /// No description provided for @figureSetting.
  ///
  /// In en, this message translates to:
  /// **'Body picture'**
  String get figureSetting;

  /// No description provided for @figureSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Automatic follows the sex in your profile. This changes only the picture.'**
  String get figureSettingHint;

  /// No description provided for @updateTitle.
  ///
  /// In en, this message translates to:
  /// **'App update'**
  String get updateTitle;

  /// No description provided for @updateCheck.
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get updateCheck;

  /// No description provided for @updateAuto.
  ///
  /// In en, this message translates to:
  /// **'Check once a day'**
  String get updateAuto;

  /// No description provided for @updateAutoHint.
  ///
  /// In en, this message translates to:
  /// **'Asks GitHub for the newest version. Nothing about you is sent.'**
  String get updateAutoHint;

  /// No description provided for @updateNotNow.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get updateNotNow;

  /// No description provided for @updateHide.
  ///
  /// In en, this message translates to:
  /// **'Hide this card'**
  String get updateHide;

  /// No description provided for @updateAutoOpen.
  ///
  /// In en, this message translates to:
  /// **'Check for new versions'**
  String get updateAutoOpen;

  /// No description provided for @updateFound.
  ///
  /// In en, this message translates to:
  /// **'Version {version} is ready'**
  String updateFound(String version);

  /// No description provided for @updateYouHave.
  ///
  /// In en, this message translates to:
  /// **'You have {version}'**
  String updateYouHave(String version);

  /// No description provided for @updateNew.
  ///
  /// In en, this message translates to:
  /// **'What\'s new'**
  String get updateNew;

  /// No description provided for @updateChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking for updates'**
  String get updateChecking;

  /// No description provided for @updateCurrent.
  ///
  /// In en, this message translates to:
  /// **'You have the newest version'**
  String get updateCurrent;

  /// No description provided for @updateNow.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateNow;

  /// No description provided for @updateLater.
  ///
  /// In en, this message translates to:
  /// **'Skip this version'**
  String get updateLater;

  /// No description provided for @updateInstall.
  ///
  /// In en, this message translates to:
  /// **'Install'**
  String get updateInstall;

  /// No description provided for @updateStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get updateStop;

  /// No description provided for @updateRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get updateRetry;

  /// No description provided for @updateDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading, {percent}%'**
  String updateDownloading(int percent);

  /// No description provided for @updateReady.
  ///
  /// In en, this message translates to:
  /// **'Downloaded. Tap to install.'**
  String get updateReady;

  /// No description provided for @updateTap.
  ///
  /// In en, this message translates to:
  /// **'Tap to see what\'s new and update.'**
  String get updateTap;

  /// No description provided for @updateSafe.
  ///
  /// In en, this message translates to:
  /// **'Your workouts and settings stay as they are.'**
  String get updateSafe;

  /// No description provided for @updateOffline.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach GitHub. Check your internet and try again.'**
  String get updateOffline;

  /// No description provided for @updateDamaged.
  ///
  /// In en, this message translates to:
  /// **'The download was not complete, so it was deleted. Try again.'**
  String get updateDamaged;

  /// No description provided for @updateNoFile.
  ///
  /// In en, this message translates to:
  /// **'The update couldn\'t be saved or opened. Check that your phone has free space.'**
  String get updateNoFile;

  /// No description provided for @updateBusy.
  ///
  /// In en, this message translates to:
  /// **'Finish your workout or run first, then tap Install.'**
  String get updateBusy;

  /// No description provided for @updateAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow StrideLift to install updates in the settings that just opened, then come back.'**
  String get updateAllow;

  /// No description provided for @zoomFront.
  ///
  /// In en, this message translates to:
  /// **'Front'**
  String get zoomFront;

  /// No description provided for @zoomBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get zoomBack;

  /// No description provided for @zoomHint.
  ///
  /// In en, this message translates to:
  /// **'Pinch to zoom, or double tap.'**
  String get zoomHint;

  /// No description provided for @zoomBody.
  ///
  /// In en, this message translates to:
  /// **'Show the body drawing larger'**
  String get zoomBody;

  /// No description provided for @zoomPicture.
  ///
  /// In en, this message translates to:
  /// **'Show the picture larger'**
  String get zoomPicture;

  /// No description provided for @favouriteAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get favouriteAdd;

  /// No description provided for @favouriteRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get favouriteRemove;

  /// No description provided for @heatTrained.
  ///
  /// In en, this message translates to:
  /// **'trained'**
  String get heatTrained;

  /// No description provided for @heatNothing.
  ///
  /// In en, this message translates to:
  /// **'nothing logged'**
  String get heatNothing;

  /// No description provided for @routesRecord.
  ///
  /// In en, this message translates to:
  /// **'Record a run'**
  String get routesRecord;

  /// No description provided for @routesStart.
  ///
  /// In en, this message translates to:
  /// **'Record a run, walk or ride with GPS, or import one from Strava, Garmin or Komoot. It shows up here with its route, splits and fastest times.'**
  String get routesStart;

  /// No description provided for @wellEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log a night or a mood and your last 14 days show up here.'**
  String get wellEmpty;

  /// No description provided for @runMileSpoken.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 mile} other{{n} miles}}. Last one in {time}.'**
  String runMileSpoken(int n, String time);

  /// No description provided for @runApproximate.
  ///
  /// In en, this message translates to:
  /// **'StrideLift only has your approximate location, which is too rough to measure a run. Turn on precise location in the app\'s settings.'**
  String get runApproximate;

  /// No description provided for @trainRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove {muscle}'**
  String trainRemove(String muscle);

  /// No description provided for @trainBody.
  ///
  /// In en, this message translates to:
  /// **'Body map. Tap a muscle to choose it.'**
  String get trainBody;

  /// No description provided for @waterAddLabel.
  ///
  /// In en, this message translates to:
  /// **'Add water'**
  String get waterAddLabel;

  /// No description provided for @shakeAddLabel.
  ///
  /// In en, this message translates to:
  /// **'Add a protein shake'**
  String get shakeAddLabel;

  /// No description provided for @changeCover.
  ///
  /// In en, this message translates to:
  /// **'Change the cover picture'**
  String get changeCover;

  /// No description provided for @addTitle.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addTitle;

  /// No description provided for @addFor.
  ///
  /// In en, this message translates to:
  /// **'Add for {day}'**
  String addFor(String day);

  /// No description provided for @addOtherDay.
  ///
  /// In en, this message translates to:
  /// **'Other day'**
  String get addOtherDay;

  /// No description provided for @addStart.
  ///
  /// In en, this message translates to:
  /// **'Start {name}'**
  String addStart(String name);

  /// No description provided for @addOtherWorkout.
  ///
  /// In en, this message translates to:
  /// **'Do a different workout'**
  String get addOtherWorkout;

  /// No description provided for @addAlreadyDone.
  ///
  /// In en, this message translates to:
  /// **'I already trained, just log it'**
  String get addAlreadyDone;

  /// No description provided for @logRunSport.
  ///
  /// In en, this message translates to:
  /// **'Run or sport'**
  String get logRunSport;

  /// No description provided for @logMoodPast.
  ///
  /// In en, this message translates to:
  /// **'How did you feel?'**
  String get logMoodPast;

  /// No description provided for @logMoodMore.
  ///
  /// In en, this message translates to:
  /// **'Sleep and mood history'**
  String get logMoodMore;

  /// No description provided for @navFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get navFood;

  /// No description provided for @socFriends.
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get socFriends;

  /// No description provided for @socJoinTitle.
  ///
  /// In en, this message translates to:
  /// **'Train with friends'**
  String get socJoinTitle;

  /// No description provided for @socJoinLead.
  ///
  /// In en, this message translates to:
  /// **'Compare weeks, cheer each other on and chat. It is optional. Only friends you accept and members of groups you join can see your numbers.'**
  String get socJoinLead;

  /// No description provided for @socSharedTitle.
  ///
  /// In en, this message translates to:
  /// **'Friends can see'**
  String get socSharedTitle;

  /// No description provided for @socSharedBody.
  ///
  /// In en, this message translates to:
  /// **'Your name and colour, when your numbers last changed, and the numbers you leave on here. Anyone who has your code can see your name.'**
  String get socSharedBody;

  /// No description provided for @socNeverTitle.
  ///
  /// In en, this message translates to:
  /// **'Never shared'**
  String get socNeverTitle;

  /// No description provided for @socNeverBody.
  ///
  /// In en, this message translates to:
  /// **'Weight, food, sleep, mood, location, routes, photos and your email.'**
  String get socNeverBody;

  /// No description provided for @socWhereBody.
  ///
  /// In en, this message translates to:
  /// **'Shared numbers and messages are stored online with Google Firebase. Google sign-in uses your email only to find your account again. The person who runs StrideLift could read messages, for example when something is reported.'**
  String get socWhereBody;

  /// No description provided for @socNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Your name for friends'**
  String get socNameLabel;

  /// No description provided for @socNameHint.
  ///
  /// In en, this message translates to:
  /// **'First name or nickname'**
  String get socNameHint;

  /// No description provided for @socColorLabel.
  ///
  /// In en, this message translates to:
  /// **'Your colour'**
  String get socColorLabel;

  /// No description provided for @socColorNumber.
  ///
  /// In en, this message translates to:
  /// **'Colour {n}'**
  String socColorNumber(int n);

  /// No description provided for @socAge.
  ///
  /// In en, this message translates to:
  /// **'I am 13 or older'**
  String get socAge;

  /// No description provided for @socAccept.
  ///
  /// In en, this message translates to:
  /// **'I accept the community rules'**
  String get socAccept;

  /// No description provided for @socRules.
  ///
  /// In en, this message translates to:
  /// **'Community rules'**
  String get socRules;

  /// No description provided for @socRule1.
  ///
  /// In en, this message translates to:
  /// **'Be kind. No insults, threats or hate.'**
  String get socRule1;

  /// No description provided for @socRule2.
  ///
  /// In en, this message translates to:
  /// **'No sexual content.'**
  String get socRule2;

  /// No description provided for @socRule3.
  ///
  /// In en, this message translates to:
  /// **'No spam, ads or selling.'**
  String get socRule3;

  /// No description provided for @socRule4.
  ///
  /// In en, this message translates to:
  /// **'Keep private details private, yours and those of others.'**
  String get socRule4;

  /// No description provided for @socRule5.
  ///
  /// In en, this message translates to:
  /// **'Report what breaks the rules. Accounts can be removed.'**
  String get socRule5;

  /// No description provided for @socContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get socContinue;

  /// No description provided for @socSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'Sign in again to see your friends.'**
  String get socSignInAgain;

  /// No description provided for @socSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get socSignIn;

  /// No description provided for @socGone.
  ///
  /// In en, this message translates to:
  /// **'This account was deleted. Nothing of it is left online.'**
  String get socGone;

  /// No description provided for @socLeavingBody.
  ///
  /// In en, this message translates to:
  /// **'Deleting your account did not finish. Try again when you are online.'**
  String get socLeavingBody;

  /// No description provided for @socTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get socTryAgain;

  /// No description provided for @socMetricWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get socMetricWorkouts;

  /// No description provided for @socMetricMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get socMetricMinutes;

  /// No description provided for @socMetricKm.
  ///
  /// In en, this message translates to:
  /// **'Km run'**
  String get socMetricKm;

  /// No description provided for @socMetricStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get socMetricStreak;

  /// No description provided for @socMetricMedals.
  ///
  /// In en, this message translates to:
  /// **'Medals'**
  String get socMetricMedals;

  /// No description provided for @socThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get socThisWeek;

  /// No description provided for @socWeekHint.
  ///
  /// In en, this message translates to:
  /// **'Monday to Sunday'**
  String get socWeekHint;

  /// No description provided for @socYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get socYou;

  /// No description provided for @socSomeone.
  ///
  /// In en, this message translates to:
  /// **'Someone'**
  String get socSomeone;

  /// No description provided for @socNotShared.
  ///
  /// In en, this message translates to:
  /// **'Not shared'**
  String get socNotShared;

  /// No description provided for @socEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Better together'**
  String get socEmptyTitle;

  /// No description provided for @socEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add a friend with their code, or send them yours.'**
  String get socEmptyBody;

  /// No description provided for @socAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a friend'**
  String get socAdd;

  /// No description provided for @socYourCode.
  ///
  /// In en, this message translates to:
  /// **'Your code'**
  String get socYourCode;

  /// No description provided for @socCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Give this code only to people you know. They still need your yes.'**
  String get socCodeHint;

  /// No description provided for @socCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get socCopy;

  /// No description provided for @socCopied.
  ///
  /// In en, this message translates to:
  /// **'Code copied'**
  String get socCopied;

  /// No description provided for @socShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get socShare;

  /// No description provided for @socInvite.
  ///
  /// In en, this message translates to:
  /// **'Train with me on StrideLift. Open Friends in the app, tap Add a friend and type my code {code}. Get the app: {url}'**
  String socInvite(String code, String url);

  /// No description provided for @socGroupInvite.
  ///
  /// In en, this message translates to:
  /// **'Join my group {group} on StrideLift. Open Friends in the app, tap Join with a code and type {code}. Get the app: {url}'**
  String socGroupInvite(String group, String code, String url);

  /// No description provided for @socTheirCode.
  ///
  /// In en, this message translates to:
  /// **'Code from a friend'**
  String get socTheirCode;

  /// No description provided for @socSendRequest.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get socSendRequest;

  /// No description provided for @socAsked.
  ///
  /// In en, this message translates to:
  /// **'Request sent. You are friends once they accept.'**
  String get socAsked;

  /// No description provided for @socNowFriends.
  ///
  /// In en, this message translates to:
  /// **'You and {name} are friends now.'**
  String socNowFriends(String name);

  /// No description provided for @socWantsIn.
  ///
  /// In en, this message translates to:
  /// **'wants to be friends'**
  String get socWantsIn;

  /// No description provided for @socAcceptYes.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get socAcceptYes;

  /// No description provided for @socDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get socDecline;

  /// No description provided for @socWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for an answer'**
  String get socWaiting;

  /// No description provided for @socTakeBack.
  ///
  /// In en, this message translates to:
  /// **'Take back request'**
  String get socTakeBack;

  /// No description provided for @socMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get socMessage;

  /// No description provided for @socMessagesNew.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 new message} other{{n} new messages}}'**
  String socMessagesNew(int n);

  /// No description provided for @socCheer.
  ///
  /// In en, this message translates to:
  /// **'Cheer'**
  String get socCheer;

  /// No description provided for @socCheerSent.
  ///
  /// In en, this message translates to:
  /// **'Cheer sent'**
  String get socCheerSent;

  /// No description provided for @socCheer1.
  ///
  /// In en, this message translates to:
  /// **'Great work this week'**
  String get socCheer1;

  /// No description provided for @socCheer2.
  ///
  /// In en, this message translates to:
  /// **'You are on a roll, keep going'**
  String get socCheer2;

  /// No description provided for @socCheer3.
  ///
  /// In en, this message translates to:
  /// **'Every bit counts. Well done'**
  String get socCheer3;

  /// No description provided for @socCheer4.
  ///
  /// In en, this message translates to:
  /// **'Shall we train together soon?'**
  String get socCheer4;

  /// No description provided for @socMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get socMore;

  /// No description provided for @socRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove friend'**
  String get socRemove;

  /// No description provided for @socRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}?'**
  String socRemoveTitle(String name);

  /// No description provided for @socRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'You stop seeing each other\'s numbers, and your chat is deleted for both of you. They are not told.'**
  String get socRemoveBody;

  /// No description provided for @socBlock.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get socBlock;

  /// No description provided for @socBlockTitle.
  ///
  /// In en, this message translates to:
  /// **'Block {name}?'**
  String socBlockTitle(String name);

  /// No description provided for @socBlockBody.
  ///
  /// In en, this message translates to:
  /// **'They cannot write to you or send requests, and your chat is deleted for both of you. In a shared group you will not see their messages, but they can still see your group numbers.'**
  String get socBlockBody;

  /// No description provided for @socBlockDone.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get socBlockDone;

  /// No description provided for @socUnblock.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get socUnblock;

  /// No description provided for @socBlockedPeople.
  ///
  /// In en, this message translates to:
  /// **'Blocked people'**
  String get socBlockedPeople;

  /// No description provided for @socReport.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get socReport;

  /// No description provided for @socReportTitle.
  ///
  /// In en, this message translates to:
  /// **'What is wrong?'**
  String get socReportTitle;

  /// No description provided for @socReportBody.
  ///
  /// In en, this message translates to:
  /// **'Your report and this message go to the person who runs StrideLift.'**
  String get socReportBody;

  /// No description provided for @socReportSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam or ads'**
  String get socReportSpam;

  /// No description provided for @socReportMean.
  ///
  /// In en, this message translates to:
  /// **'Insults or bullying'**
  String get socReportMean;

  /// No description provided for @socReportName.
  ///
  /// In en, this message translates to:
  /// **'Bad name or pretending to be someone'**
  String get socReportName;

  /// No description provided for @socReportUnsafe.
  ///
  /// In en, this message translates to:
  /// **'Someone may be in danger'**
  String get socReportUnsafe;

  /// No description provided for @socReportOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get socReportOther;

  /// No description provided for @socReportSent.
  ///
  /// In en, this message translates to:
  /// **'Report sent. You can also block them.'**
  String get socReportSent;

  /// No description provided for @socReportKnown.
  ///
  /// In en, this message translates to:
  /// **'You already reported this, or the account is gone.'**
  String get socReportKnown;

  /// No description provided for @socGroups.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get socGroups;

  /// No description provided for @socGroupNew.
  ///
  /// In en, this message translates to:
  /// **'New group'**
  String get socGroupNew;

  /// No description provided for @socGroupJoin.
  ///
  /// In en, this message translates to:
  /// **'Join with a code'**
  String get socGroupJoin;

  /// No description provided for @socGroupName.
  ///
  /// In en, this message translates to:
  /// **'Name of the group'**
  String get socGroupName;

  /// No description provided for @socGroupMembers.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 member} other{{n} members}}'**
  String socGroupMembers(int n);

  /// No description provided for @socGroupShareNote.
  ///
  /// In en, this message translates to:
  /// **'Anyone with the group code can join. Members see your name and the numbers you share.'**
  String get socGroupShareNote;

  /// No description provided for @socGroupCode.
  ///
  /// In en, this message translates to:
  /// **'Group code'**
  String get socGroupCode;

  /// No description provided for @socGroupRename.
  ///
  /// In en, this message translates to:
  /// **'Rename group'**
  String get socGroupRename;

  /// No description provided for @socGroupLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave group'**
  String get socGroupLeave;

  /// No description provided for @socGroupLeaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave {name}?'**
  String socGroupLeaveTitle(String name);

  /// No description provided for @socGroupLeaveBody.
  ///
  /// In en, this message translates to:
  /// **'Your messages in this group are deleted too.'**
  String get socGroupLeaveBody;

  /// No description provided for @socGroupLeaveOwner.
  ///
  /// In en, this message translates to:
  /// **'Your messages in this group are deleted too, and the longest member takes over.'**
  String get socGroupLeaveOwner;

  /// No description provided for @socGroupDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete group'**
  String get socGroupDelete;

  /// No description provided for @socGroupDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String socGroupDeleteTitle(String name);

  /// No description provided for @socGroupDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'The group and its chat are deleted for everyone.'**
  String get socGroupDeleteBody;

  /// No description provided for @socGroupKick.
  ///
  /// In en, this message translates to:
  /// **'Remove from group'**
  String get socGroupKick;

  /// No description provided for @socGroupKickBody.
  ///
  /// In en, this message translates to:
  /// **'Their messages here are deleted and the group gets a new code, so the old one stops working.'**
  String get socGroupKickBody;

  /// No description provided for @socGroupOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get socGroupOwner;

  /// No description provided for @socGroupChat.
  ///
  /// In en, this message translates to:
  /// **'Group chat'**
  String get socGroupChat;

  /// No description provided for @socChallenge.
  ///
  /// In en, this message translates to:
  /// **'Challenge'**
  String get socChallenge;

  /// No description provided for @socChallengeNew.
  ///
  /// In en, this message translates to:
  /// **'Start a challenge'**
  String get socChallengeNew;

  /// No description provided for @socChallengeEnd.
  ///
  /// In en, this message translates to:
  /// **'End challenge'**
  String get socChallengeEnd;

  /// No description provided for @socChallengeEndBody.
  ///
  /// In en, this message translates to:
  /// **'The scores of this challenge are cleared for everyone.'**
  String get socChallengeEndBody;

  /// No description provided for @socChallengeReplace.
  ///
  /// In en, this message translates to:
  /// **'Start a new one'**
  String get socChallengeReplace;

  /// No description provided for @socChallengeReach.
  ///
  /// In en, this message translates to:
  /// **'Reach {goal}'**
  String socChallengeReach(String goal);

  /// No description provided for @socChallengeMost.
  ///
  /// In en, this message translates to:
  /// **'Most: {metric}'**
  String socChallengeMost(String metric);

  /// No description provided for @socChallengeUntil.
  ///
  /// In en, this message translates to:
  /// **'Until {day}'**
  String socChallengeUntil(String day);

  /// No description provided for @socChallengeOver.
  ///
  /// In en, this message translates to:
  /// **'Ended {day}'**
  String socChallengeOver(String day);

  /// No description provided for @socChallengeKindReach.
  ///
  /// In en, this message translates to:
  /// **'Reach a target'**
  String get socChallengeKindReach;

  /// No description provided for @socChallengeKindMost.
  ///
  /// In en, this message translates to:
  /// **'Do the most'**
  String get socChallengeKindMost;

  /// No description provided for @socChallengeTarget.
  ///
  /// In en, this message translates to:
  /// **'Target for each person'**
  String get socChallengeTarget;

  /// No description provided for @socChallengeWeeks.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 week} other{{n} weeks}}'**
  String socChallengeWeeks(int n);

  /// No description provided for @socChallengeStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get socChallengeStart;

  /// No description provided for @socNumWorkouts.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 workout} other{{n} workouts}}'**
  String socNumWorkouts(int n);

  /// No description provided for @socNumMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String socNumMinutes(String n);

  /// No description provided for @socNumKm.
  ///
  /// In en, this message translates to:
  /// **'{n} km'**
  String socNumKm(String n);

  /// No description provided for @socNumDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 day} other{{n} days}}'**
  String socNumDays(int n);

  /// No description provided for @socChatHint.
  ///
  /// In en, this message translates to:
  /// **'Write a message'**
  String get socChatHint;

  /// No description provided for @socSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get socSend;

  /// No description provided for @socChatEmpty.
  ///
  /// In en, this message translates to:
  /// **'Say hello. A few kind words go a long way.'**
  String get socChatEmpty;

  /// No description provided for @socChatNote.
  ///
  /// In en, this message translates to:
  /// **'New messages arrive while the app is open.'**
  String get socChatNote;

  /// No description provided for @socChatEnded.
  ///
  /// In en, this message translates to:
  /// **'This chat has ended.'**
  String get socChatEnded;

  /// No description provided for @socChatEarlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier messages'**
  String get socChatEarlier;

  /// No description provided for @socChatFailed.
  ///
  /// In en, this message translates to:
  /// **'Not sent. Tap to try again.'**
  String get socChatFailed;

  /// No description provided for @socChatSending.
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get socChatSending;

  /// No description provided for @socChatDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete message'**
  String get socChatDelete;

  /// No description provided for @socChatCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy text'**
  String get socChatCopy;

  /// No description provided for @socFormer.
  ///
  /// In en, this message translates to:
  /// **'Former member'**
  String get socFormer;

  /// No description provided for @socSettings.
  ///
  /// In en, this message translates to:
  /// **'Friends settings'**
  String get socSettings;

  /// No description provided for @socShareWith.
  ///
  /// In en, this message translates to:
  /// **'Share with friends and groups'**
  String get socShareWith;

  /// No description provided for @socProfile.
  ///
  /// In en, this message translates to:
  /// **'Name and colour'**
  String get socProfile;

  /// No description provided for @socCodeNew.
  ///
  /// In en, this message translates to:
  /// **'Get a new code'**
  String get socCodeNew;

  /// No description provided for @socCodeNewBody.
  ///
  /// In en, this message translates to:
  /// **'The old code stops working. Your friends stay.'**
  String get socCodeNewBody;

  /// No description provided for @socSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get socSignOut;

  /// No description provided for @socSignOutBody.
  ///
  /// In en, this message translates to:
  /// **'Your friends stay. Sign in again to come back.'**
  String get socSignOutBody;

  /// No description provided for @socDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get socDelete;

  /// No description provided for @socDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your friends account?'**
  String get socDeleteTitle;

  /// No description provided for @socDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This removes your name, numbers, messages, friends and groups from the internet, for good. Reports you sent are kept. Your workouts stay on this phone.'**
  String get socDeleteBody;

  /// No description provided for @socDeleted.
  ///
  /// In en, this message translates to:
  /// **'Your account is deleted.'**
  String get socDeleted;

  /// No description provided for @socErrOffline.
  ///
  /// In en, this message translates to:
  /// **'No connection. Try again when you are online.'**
  String get socErrOffline;

  /// No description provided for @socErrBusy.
  ///
  /// In en, this message translates to:
  /// **'Friends is very busy today. Please try again later.'**
  String get socErrBusy;

  /// No description provided for @socErrSetup.
  ///
  /// In en, this message translates to:
  /// **'Friends is not set up correctly yet. Please tell the person who runs StrideLift.'**
  String get socErrSetup;

  /// No description provided for @socErrCode.
  ///
  /// In en, this message translates to:
  /// **'No one uses this code. Please check it.'**
  String get socErrCode;

  /// No description provided for @socErrOwnCode.
  ///
  /// In en, this message translates to:
  /// **'That is your own code.'**
  String get socErrOwnCode;

  /// No description provided for @socErrAlready.
  ///
  /// In en, this message translates to:
  /// **'You already have this one.'**
  String get socErrAlready;

  /// No description provided for @socErrFull.
  ///
  /// In en, this message translates to:
  /// **'This group is full or closed, or the code has changed.'**
  String get socErrFull;

  /// No description provided for @socErrMany.
  ///
  /// In en, this message translates to:
  /// **'You have reached the limit.'**
  String get socErrMany;

  /// No description provided for @socErrDenied.
  ///
  /// In en, this message translates to:
  /// **'That did not work. It may have changed in the meantime.'**
  String get socErrDenied;

  /// No description provided for @socErrAccount.
  ///
  /// In en, this message translates to:
  /// **'Please choose the Google account you joined with.'**
  String get socErrAccount;

  /// No description provided for @socErrFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get socErrFailed;

  /// No description provided for @homeMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get homeMore;

  /// No description provided for @homeCardLog.
  ///
  /// In en, this message translates to:
  /// **'Quick log'**
  String get homeCardLog;

  /// No description provided for @calShowMonth.
  ///
  /// In en, this message translates to:
  /// **'Show the whole month'**
  String get calShowMonth;

  /// No description provided for @calShowWeek.
  ///
  /// In en, this message translates to:
  /// **'Show one week'**
  String get calShowWeek;

  /// No description provided for @calPrevWeek.
  ///
  /// In en, this message translates to:
  /// **'Previous week'**
  String get calPrevWeek;

  /// No description provided for @calNextWeek.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get calNextWeek;

  /// No description provided for @calPlanned.
  ///
  /// In en, this message translates to:
  /// **'planned'**
  String get calPlanned;

  /// No description provided for @streakSetting.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get streakSetting;

  /// No description provided for @streakKindWeeks.
  ///
  /// In en, this message translates to:
  /// **'Weeks'**
  String get streakKindWeeks;

  /// No description provided for @streakKindDays.
  ///
  /// In en, this message translates to:
  /// **'Days in a row'**
  String get streakKindDays;

  /// No description provided for @streakKindGoal.
  ///
  /// In en, this message translates to:
  /// **'Days, by weekly goal'**
  String get streakKindGoal;

  /// No description provided for @streakKindHint.
  ///
  /// In en, this message translates to:
  /// **'Weeks forgive a missed day. Medals keep counting days as before.'**
  String get streakKindHint;

  /// No description provided for @restPassSetting.
  ///
  /// In en, this message translates to:
  /// **'Rest passes'**
  String get restPassSetting;

  /// No description provided for @restPassGentle.
  ///
  /// In en, this message translates to:
  /// **'Gentle'**
  String get restPassGentle;

  /// No description provided for @restPassGentleDetail.
  ///
  /// In en, this message translates to:
  /// **'Keep at most 1'**
  String get restPassGentleDetail;

  /// No description provided for @restPassGenerous.
  ///
  /// In en, this message translates to:
  /// **'Generous'**
  String get restPassGenerous;

  /// No description provided for @restPassGenerousDetail.
  ///
  /// In en, this message translates to:
  /// **'Keep at most 2'**
  String get restPassGenerousDetail;

  /// No description provided for @restPassNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get restPassNone;

  /// No description provided for @restPassNoneDetail.
  ///
  /// In en, this message translates to:
  /// **'A missed week ends the streak'**
  String get restPassNoneDetail;

  /// No description provided for @restPassHint.
  ///
  /// In en, this message translates to:
  /// **'Every 4th week you train earns a pass. It covers a week you miss. A change counts from this week.'**
  String get restPassHint;

  /// No description provided for @weekStreakN.
  ///
  /// In en, this message translates to:
  /// **'{n}-week streak'**
  String weekStreakN(int n);

  /// No description provided for @weeksUnit.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{week} other{weeks}}'**
  String weeksUnit(int n);

  /// No description provided for @weekStreakCaps.
  ///
  /// In en, this message translates to:
  /// **'WEEK STREAK'**
  String get weekStreakCaps;

  /// No description provided for @streakSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Your streak'**
  String get streakSheetTitle;

  /// No description provided for @streakCurrent.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get streakCurrent;

  /// No description provided for @streakBest.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get streakBest;

  /// No description provided for @streakPasses.
  ///
  /// In en, this message translates to:
  /// **'Passes left'**
  String get streakPasses;

  /// No description provided for @streakLast12.
  ///
  /// In en, this message translates to:
  /// **'Last 12 weeks'**
  String get streakLast12;

  /// No description provided for @streakTapWeek.
  ///
  /// In en, this message translates to:
  /// **'Tap a dot to see that week.'**
  String get streakTapWeek;

  /// No description provided for @streakLeftWeek.
  ///
  /// In en, this message translates to:
  /// **'{n} of {goal} left this week'**
  String streakLeftWeek(int n, int goal);

  /// No description provided for @streakWeekDone.
  ///
  /// In en, this message translates to:
  /// **'All done this week. Nice.'**
  String get streakWeekDone;

  /// No description provided for @streakWeekLine.
  ///
  /// In en, this message translates to:
  /// **'Week of {date}. {what}'**
  String streakWeekLine(String date, String what);

  /// No description provided for @streakDotTrained.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{You trained on 1 day} other{You trained on {n} days}}'**
  String streakDotTrained(int n);

  /// No description provided for @streakDotPass.
  ///
  /// In en, this message translates to:
  /// **'No workout, so a rest pass covered it'**
  String get streakDotPass;

  /// No description provided for @streakDotExcused.
  ///
  /// In en, this message translates to:
  /// **'A sick, travel or injury week, so it cost no pass'**
  String get streakDotExcused;

  /// No description provided for @streakDotMissed.
  ///
  /// In en, this message translates to:
  /// **'No workout this week'**
  String get streakDotMissed;

  /// No description provided for @streakDotOpen.
  ///
  /// In en, this message translates to:
  /// **'This week is still open'**
  String get streakDotOpen;

  /// No description provided for @streakDotBefore.
  ///
  /// In en, this message translates to:
  /// **'Before your first workout'**
  String get streakDotBefore;

  /// No description provided for @streakHow.
  ///
  /// In en, this message translates to:
  /// **'A week counts when you log at least one workout or sport.'**
  String get streakHow;

  /// No description provided for @helpStreakWeeksA.
  ///
  /// In en, this message translates to:
  /// **'Your streak counts weeks with at least one workout or sport. A rest pass covers a missed week. You can change this in Settings › {section} › {row}.'**
  String helpStreakWeeksA(String section, String row);

  /// No description provided for @challengesTitle.
  ///
  /// In en, this message translates to:
  /// **'Challenges'**
  String get challengesTitle;

  /// No description provided for @chMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get chMonth;

  /// No description provided for @chOwn.
  ///
  /// In en, this message translates to:
  /// **'My own'**
  String get chOwn;

  /// No description provided for @chDone.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get chDone;

  /// No description provided for @chEnded.
  ///
  /// In en, this message translates to:
  /// **'Period ended'**
  String get chEnded;

  /// No description provided for @chFirstWorkout.
  ///
  /// In en, this message translates to:
  /// **'Your first goals for the month appear after your first workout.'**
  String get chFirstWorkout;

  /// No description provided for @chGold.
  ///
  /// In en, this message translates to:
  /// **'Gold month'**
  String get chGold;

  /// No description provided for @chGoldBody.
  ///
  /// In en, this message translates to:
  /// **'All three goals reached. Well done.'**
  String get chGoldBody;

  /// No description provided for @chGoalsDone.
  ///
  /// In en, this message translates to:
  /// **'{n} of 3 goals'**
  String chGoalsDone(int n);

  /// No description provided for @chProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {target}'**
  String chProgress(String done, String target);

  /// No description provided for @chDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 day left} other{{n} days left}}'**
  String chDaysLeft(int n);

  /// No description provided for @chGoalWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Do {n} workouts'**
  String chGoalWorkouts(int n);

  /// No description provided for @chGoalWeeks.
  ///
  /// In en, this message translates to:
  /// **'Train every week'**
  String get chGoalWeeks;

  /// No description provided for @chGoalVolume.
  ///
  /// In en, this message translates to:
  /// **'Lift {what} in total'**
  String chGoalVolume(String what);

  /// No description provided for @chGoalRecords.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Set 1 record} other{Set {n} records}}'**
  String chGoalRecords(int n);

  /// No description provided for @chGoalMinutes.
  ///
  /// In en, this message translates to:
  /// **'Be active for {n} minutes'**
  String chGoalMinutes(int n);

  /// No description provided for @chGoalKm.
  ///
  /// In en, this message translates to:
  /// **'Cover {what}'**
  String chGoalKm(String what);

  /// No description provided for @chGoalNewEx.
  ///
  /// In en, this message translates to:
  /// **'Try {n} new exercises'**
  String chGoalNewEx(int n);

  /// No description provided for @chGoalMuscles.
  ///
  /// In en, this message translates to:
  /// **'Train every muscle group once'**
  String get chGoalMuscles;

  /// No description provided for @chGoalWeighIns.
  ///
  /// In en, this message translates to:
  /// **'Weigh in on {n} days'**
  String chGoalWeighIns(int n);

  /// No description provided for @chGoalNewSport.
  ///
  /// In en, this message translates to:
  /// **'Try a sport you have not done'**
  String get chGoalNewSport;

  /// No description provided for @chNew.
  ///
  /// In en, this message translates to:
  /// **'New challenge'**
  String get chNew;

  /// No description provided for @chPick.
  ///
  /// In en, this message translates to:
  /// **'Pick an idea'**
  String get chPick;

  /// No description provided for @chMakeOwn.
  ///
  /// In en, this message translates to:
  /// **'Make your own'**
  String get chMakeOwn;

  /// No description provided for @chFull.
  ///
  /// In en, this message translates to:
  /// **'You have 3 running. Finish or remove one first.'**
  String get chFull;

  /// No description provided for @chEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing running. Pick a small one.'**
  String get chEmpty;

  /// No description provided for @chName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get chName;

  /// No description provided for @chWhat.
  ///
  /// In en, this message translates to:
  /// **'What to count'**
  String get chWhat;

  /// No description provided for @chTarget.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get chTarget;

  /// No description provided for @chLength.
  ///
  /// In en, this message translates to:
  /// **'How long'**
  String get chLength;

  /// No description provided for @chDaysN.
  ///
  /// In en, this message translates to:
  /// **'{n} days'**
  String chDaysN(int n);

  /// No description provided for @chStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get chStart;

  /// No description provided for @chRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get chRemove;

  /// No description provided for @chRemoved.
  ///
  /// In en, this message translates to:
  /// **'Challenge removed'**
  String get chRemoved;

  /// No description provided for @foodTooMuch.
  ///
  /// In en, this message translates to:
  /// **'Too much for one entry. Please check the number.'**
  String get foodTooMuch;

  /// No description provided for @chMoveDone.
  ///
  /// In en, this message translates to:
  /// **'Move to finished'**
  String get chMoveDone;

  /// No description provided for @chPlusOne.
  ///
  /// In en, this message translates to:
  /// **'Add 1'**
  String get chPlusOne;

  /// No description provided for @chUndoOne.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get chUndoOne;

  /// No description provided for @chPast.
  ///
  /// In en, this message translates to:
  /// **'Finished challenges'**
  String get chPast;

  /// No description provided for @chShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get chShare;

  /// No description provided for @chShareText.
  ///
  /// In en, this message translates to:
  /// **'{name}: {result} on StrideLift'**
  String chShareText(String name, String result);

  /// No description provided for @chHide.
  ///
  /// In en, this message translates to:
  /// **'Hide for this month'**
  String get chHide;

  /// No description provided for @misMore.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 more} other{{n} more}}'**
  String misMore(int n);

  /// No description provided for @misWalkAny.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Take a 10 minute walk} other{Take a 10 minute walk on {n} days}}'**
  String misWalkAny(int n);

  /// No description provided for @misTitle.
  ///
  /// In en, this message translates to:
  /// **'Three for this week'**
  String get misTitle;

  /// No description provided for @misDone.
  ///
  /// In en, this message translates to:
  /// **'{n} of {total} done'**
  String misDone(int n, int total);

  /// No description provided for @misAllDone.
  ///
  /// In en, this message translates to:
  /// **'All done. New ones on {day}.'**
  String misAllDone(String day);

  /// No description provided for @misNew.
  ///
  /// In en, this message translates to:
  /// **'New ones come on {day}. A missed one just goes away.'**
  String misNew(String day);

  /// No description provided for @misBoth.
  ///
  /// In en, this message translates to:
  /// **'What you do counts for both lists: three small things for the week, everything together for the month.'**
  String get misBoth;

  /// No description provided for @misHide.
  ///
  /// In en, this message translates to:
  /// **'Hide for this week'**
  String get misHide;

  /// No description provided for @misHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden for this week'**
  String get misHidden;

  /// No description provided for @misHiddenWhere.
  ///
  /// In en, this message translates to:
  /// **'You find them under Challenges'**
  String get misHiddenWhere;

  /// No description provided for @misShow.
  ///
  /// In en, this message translates to:
  /// **'Show on Home'**
  String get misShow;

  /// No description provided for @misEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your first three appear after your first entry.'**
  String get misEmpty;

  /// No description provided for @misEased.
  ///
  /// In en, this message translates to:
  /// **'Changed to easy ones. Rest comes first.'**
  String get misEased;

  /// No description provided for @misWaits.
  ///
  /// In en, this message translates to:
  /// **'Not today. Rest comes first.'**
  String get misWaits;

  /// No description provided for @misSwap.
  ///
  /// In en, this message translates to:
  /// **'Swap for another'**
  String get misSwap;

  /// No description provided for @misSwapped.
  ///
  /// In en, this message translates to:
  /// **'Swapped once already. New ones come next week.'**
  String get misSwapped;

  /// No description provided for @misTicks.
  ///
  /// In en, this message translates to:
  /// **'It ticks by itself. If it does not happen, it just goes away.'**
  String get misTicks;

  /// No description provided for @misTier.
  ///
  /// In en, this message translates to:
  /// **'{tier, select, easy{Easy} normal{Normal} stretch{A little more} other{}}'**
  String misTier(String tier);

  /// No description provided for @misPart.
  ///
  /// In en, this message translates to:
  /// **'Do {n} sets for the {part}'**
  String misPart(int n, String part);

  /// No description provided for @misRun.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Go for 1 run} other{Run {n} times}}'**
  String misRun(int n);

  /// No description provided for @misRunMore.
  ///
  /// In en, this message translates to:
  /// **'Run {n} times, 1 more than last week'**
  String misRunMore(int n);

  /// No description provided for @misRep.
  ///
  /// In en, this message translates to:
  /// **'Do 1 rep more than last time in any exercise'**
  String get misRep;

  /// No description provided for @misFresh.
  ///
  /// In en, this message translates to:
  /// **'Try 1 exercise you have not done yet'**
  String get misFresh;

  /// No description provided for @misBack.
  ///
  /// In en, this message translates to:
  /// **'Do 1 workout, any size'**
  String get misBack;

  /// No description provided for @misWalk.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Take a 10 minute walk on a day without training} other{Take a 10 minute walk on {n} days without training}}'**
  String misWalk(int n);

  /// No description provided for @misMobility.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Stretch once, 5 minutes is enough} other{Stretch on {n} days, 5 minutes is enough}}'**
  String misMobility(int n);

  /// No description provided for @misRest.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Keep 1 day free of training} other{Keep {n} days free of training}}'**
  String misRest(int n);

  /// No description provided for @misSleep.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Sleep 7 hours or more on 1 night} other{Sleep 7 hours or more on {n} nights}}'**
  String misSleep(int n);

  /// No description provided for @misSleepLog.
  ///
  /// In en, this message translates to:
  /// **'Write down your sleep on {n} days'**
  String misSleepLog(int n);

  /// No description provided for @misMood.
  ///
  /// In en, this message translates to:
  /// **'Say how you feel on {n} days'**
  String misMood(int n);

  /// No description provided for @misSore.
  ///
  /// In en, this message translates to:
  /// **'Say how your muscles feel the day after training'**
  String get misSore;

  /// No description provided for @misNote.
  ///
  /// In en, this message translates to:
  /// **'Write 1 line in your journal'**
  String get misNote;

  /// No description provided for @misProtein.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Reach your protein goal on 1 day} other{Reach your protein goal on {n} days}}'**
  String misProtein(int n);

  /// No description provided for @misBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Log your breakfast on {n} days'**
  String misBreakfast(int n);

  /// No description provided for @misMeals.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Log breakfast, lunch and dinner on 1 day} other{Log breakfast, lunch and dinner on {n} days}}'**
  String misMeals(int n);

  /// No description provided for @misWater.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Reach your water goal on 1 day} other{Reach your water goal on {n} days}}'**
  String misWater(int n);

  /// No description provided for @misWhyPart.
  ///
  /// In en, this message translates to:
  /// **'It was last trained {n} days ago.'**
  String misWhyPart(int n);

  /// No description provided for @misWhyPartNew.
  ///
  /// In en, this message translates to:
  /// **'You have no exercise for it yet.'**
  String get misWhyPartNew;

  /// No description provided for @misWhyRunMore.
  ///
  /// In en, this message translates to:
  /// **'Short is fine. With all runs together stay under {km} this week.'**
  String misWhyRunMore(String km);

  /// No description provided for @misWhyRun.
  ///
  /// In en, this message translates to:
  /// **'The same as last week. Easy runs count.'**
  String get misWhyRun;

  /// No description provided for @misWhyRunPlan.
  ///
  /// In en, this message translates to:
  /// **'These are the runs of your plan.'**
  String get misWhyRunPlan;

  /// No description provided for @misWhyRep.
  ///
  /// In en, this message translates to:
  /// **'The same weight and 1 more rep is enough.'**
  String get misWhyRep;

  /// No description provided for @misWhyFresh.
  ///
  /// In en, this message translates to:
  /// **'A small change. Pick one you like.'**
  String get misWhyFresh;

  /// No description provided for @misWhyBack.
  ///
  /// In en, this message translates to:
  /// **'You were away for a while. Short and easy is a good start.'**
  String get misWhyBack;

  /// No description provided for @misWhyWalk.
  ///
  /// In en, this message translates to:
  /// **'Easy movement between workouts. Speed does not matter.'**
  String get misWhyWalk;

  /// No description provided for @misWhyMobility.
  ///
  /// In en, this message translates to:
  /// **'You have not stretched in the last 4 weeks.'**
  String get misWhyMobility;

  /// No description provided for @misWhyMobilityAgain.
  ///
  /// In en, this message translates to:
  /// **'You did it before. Any stretching counts.'**
  String get misWhyMobilityAgain;

  /// No description provided for @misWhyRest.
  ///
  /// In en, this message translates to:
  /// **'You train a lot. A free day belongs to it.'**
  String get misWhyRest;

  /// No description provided for @misWhyRestCare.
  ///
  /// In en, this message translates to:
  /// **'Take the time your body needs.'**
  String get misWhyRestCare;

  /// No description provided for @misWhyDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{You did it on 1 of the last 28 days.} other{You did it on {n} of the last 28 days.}}'**
  String misWhyDays(int n);

  /// No description provided for @misWhySleepLog.
  ///
  /// In en, this message translates to:
  /// **'After some nights the app can show you patterns.'**
  String get misWhySleepLog;

  /// No description provided for @misWhyMood.
  ///
  /// In en, this message translates to:
  /// **'One tap a day. It shows you patterns later.'**
  String get misWhyMood;

  /// No description provided for @misWhySore.
  ///
  /// In en, this message translates to:
  /// **'With your answer the recovery chart is not only an estimate.'**
  String get misWhySore;

  /// No description provided for @misWhyNote.
  ///
  /// In en, this message translates to:
  /// **'How it went, what worked, or anything else.'**
  String get misWhyNote;

  /// No description provided for @misWhyMeals.
  ///
  /// In en, this message translates to:
  /// **'One full day shows more than many half days.'**
  String get misWhyMeals;

  /// No description provided for @misGoPart.
  ///
  /// In en, this message translates to:
  /// **'Add to my next workout'**
  String get misGoPart;

  /// No description provided for @misGoPartDone.
  ///
  /// In en, this message translates to:
  /// **'{name} is in your next workout'**
  String misGoPartDone(String name);

  /// No description provided for @misGoRun.
  ///
  /// In en, this message translates to:
  /// **'Open runs and walks'**
  String get misGoRun;

  /// No description provided for @misGoTrain.
  ///
  /// In en, this message translates to:
  /// **'Start a workout'**
  String get misGoTrain;

  /// No description provided for @misGoFresh.
  ///
  /// In en, this message translates to:
  /// **'See exercises'**
  String get misGoFresh;

  /// No description provided for @misGoMobility.
  ///
  /// In en, this message translates to:
  /// **'Stretch now'**
  String get misGoMobility;

  /// No description provided for @misGoWell.
  ///
  /// In en, this message translates to:
  /// **'Open sleep and mood'**
  String get misGoWell;

  /// No description provided for @misGoFood.
  ///
  /// In en, this message translates to:
  /// **'Open food'**
  String get misGoFood;

  /// No description provided for @misGoNote.
  ///
  /// In en, this message translates to:
  /// **'Open journal'**
  String get misGoNote;

  /// No description provided for @lvName.
  ///
  /// In en, this message translates to:
  /// **'{id, select, l1{First step} l2{Warmed up} l3{Finding your feet} l4{Laces tied} l5{In the rhythm} l6{Steady hands} l7{A regular} l8{Good habit} l9{Solid ground} l10{Strong start} l11{Second wind} l12{Sure step} l13{Own pace} l14{Easy miles} l15{Halfway up the hill} l16{Firm grip} l17{Long breath} l18{Well balanced} l19{Quiet power} l20{Trail finder} l21{Deep roots} l22{Good company} l23{All weather} l24{Steady climber} l25{Calm and strong} l26{Long road} l27{Old hand} l28{Clear view} l29{Nearly at the top} l30{Here to stay} other{}}'**
  String lvName(String id);

  /// No description provided for @lvUp.
  ///
  /// In en, this message translates to:
  /// **'Level {n}: {name}'**
  String lvUp(int n, String name);

  /// No description provided for @lvUpBody.
  ///
  /// In en, this message translates to:
  /// **'For coming back and looking after yourself'**
  String get lvUpBody;

  /// No description provided for @lvLeft.
  ///
  /// In en, this message translates to:
  /// **'{n} points to level {level}'**
  String lvLeft(int n, int level);

  /// No description provided for @lvNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {name}'**
  String lvNext(String name);

  /// No description provided for @lvTop.
  ///
  /// In en, this message translates to:
  /// **'The highest level. Good that you are here.'**
  String get lvTop;

  /// No description provided for @lvPoints.
  ///
  /// In en, this message translates to:
  /// **'{n} points'**
  String lvPoints(String n);

  /// No description provided for @lvHow.
  ///
  /// In en, this message translates to:
  /// **'What gives points'**
  String get lvHow;

  /// No description provided for @lvActive.
  ///
  /// In en, this message translates to:
  /// **'A workout, run or sport, any size'**
  String get lvActive;

  /// No description provided for @lvActiveHint.
  ///
  /// In en, this message translates to:
  /// **'Once a day'**
  String get lvActiveHint;

  /// No description provided for @lvRest.
  ///
  /// In en, this message translates to:
  /// **'A rest day from your plan'**
  String get lvRest;

  /// No description provided for @lvRestHint.
  ///
  /// In en, this message translates to:
  /// **'Up to 2 a week, after training'**
  String get lvRestHint;

  /// No description provided for @lvMission.
  ///
  /// In en, this message translates to:
  /// **'A mission done'**
  String get lvMission;

  /// No description provided for @lvMissionHint.
  ///
  /// In en, this message translates to:
  /// **'Up to 3 a week'**
  String get lvMissionHint;

  /// No description provided for @lvGoal.
  ///
  /// In en, this message translates to:
  /// **'A week with your own goal reached'**
  String get lvGoal;

  /// No description provided for @lvGoalHint.
  ///
  /// In en, this message translates to:
  /// **'Once a week'**
  String get lvGoalHint;

  /// No description provided for @lvNever.
  ///
  /// In en, this message translates to:
  /// **'Heavy weights, long sessions, eating less and weighing give no points. Points are never taken away.'**
  String get lvNever;

  /// No description provided for @lvDiff.
  ///
  /// In en, this message translates to:
  /// **'Medals are for single achievements. Weeks in a row show your rhythm. Levels count how often you came back.'**
  String get lvDiff;

  /// No description provided for @lvSwitch.
  ///
  /// In en, this message translates to:
  /// **'Points and levels'**
  String get lvSwitch;

  /// No description provided for @lvSwitchHint.
  ///
  /// In en, this message translates to:
  /// **'Off hides them. Medals stay.'**
  String get lvSwitchHint;

  /// No description provided for @chMetricWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get chMetricWorkouts;

  /// No description provided for @chMetricMinutes.
  ///
  /// In en, this message translates to:
  /// **'Active minutes'**
  String get chMetricMinutes;

  /// No description provided for @chMetricKm.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get chMetricKm;

  /// No description provided for @chMetricSteps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get chMetricSteps;

  /// No description provided for @chMetricWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get chMetricWater;

  /// No description provided for @chMetricSleep.
  ///
  /// In en, this message translates to:
  /// **'Nights of 7 hours'**
  String get chMetricSleep;

  /// No description provided for @chMetricFood.
  ///
  /// In en, this message translates to:
  /// **'Days with food logged'**
  String get chMetricFood;

  /// No description provided for @chMetricMood.
  ///
  /// In en, this message translates to:
  /// **'Days with mood logged'**
  String get chMetricMood;

  /// No description provided for @chMetricHabit.
  ///
  /// In en, this message translates to:
  /// **'My own habit'**
  String get chMetricHabit;

  /// No description provided for @chIdea1.
  ///
  /// In en, this message translates to:
  /// **'Three workouts this week'**
  String get chIdea1;

  /// No description provided for @chIdea2.
  ///
  /// In en, this message translates to:
  /// **'Twelve workouts in a month'**
  String get chIdea2;

  /// No description provided for @chIdea3.
  ///
  /// In en, this message translates to:
  /// **'Six workouts in two weeks'**
  String get chIdea3;

  /// No description provided for @chIdea4.
  ///
  /// In en, this message translates to:
  /// **'Twenty workouts in a month'**
  String get chIdea4;

  /// No description provided for @chIdea5.
  ///
  /// In en, this message translates to:
  /// **'100 active minutes'**
  String get chIdea5;

  /// No description provided for @chIdea6.
  ///
  /// In en, this message translates to:
  /// **'150 active minutes in a week'**
  String get chIdea6;

  /// No description provided for @chIdea7.
  ///
  /// In en, this message translates to:
  /// **'300 minutes in two weeks'**
  String get chIdea7;

  /// No description provided for @chIdea8.
  ///
  /// In en, this message translates to:
  /// **'600 minutes in a month'**
  String get chIdea8;

  /// No description provided for @chIdea9.
  ///
  /// In en, this message translates to:
  /// **'A 10 km week'**
  String get chIdea9;

  /// No description provided for @chIdea10.
  ///
  /// In en, this message translates to:
  /// **'25 km in two weeks'**
  String get chIdea10;

  /// No description provided for @chIdea11.
  ///
  /// In en, this message translates to:
  /// **'50 km in a month'**
  String get chIdea11;

  /// No description provided for @chIdea12.
  ///
  /// In en, this message translates to:
  /// **'35,000 steps in a week'**
  String get chIdea12;

  /// No description provided for @chIdea13.
  ///
  /// In en, this message translates to:
  /// **'70,000 steps in two weeks'**
  String get chIdea13;

  /// No description provided for @chIdea14.
  ///
  /// In en, this message translates to:
  /// **'150,000 steps in a month'**
  String get chIdea14;

  /// No description provided for @chIdea15.
  ///
  /// In en, this message translates to:
  /// **'10 litres of water in a week'**
  String get chIdea15;

  /// No description provided for @chIdea16.
  ///
  /// In en, this message translates to:
  /// **'25 litres of water in two weeks'**
  String get chIdea16;

  /// No description provided for @chIdea17.
  ///
  /// In en, this message translates to:
  /// **'Five good nights'**
  String get chIdea17;

  /// No description provided for @chIdea18.
  ///
  /// In en, this message translates to:
  /// **'Ten good nights'**
  String get chIdea18;

  /// No description provided for @chIdea19.
  ///
  /// In en, this message translates to:
  /// **'Twenty good nights'**
  String get chIdea19;

  /// No description provided for @chIdea20.
  ///
  /// In en, this message translates to:
  /// **'Log food on 5 days'**
  String get chIdea20;

  /// No description provided for @chIdea21.
  ///
  /// In en, this message translates to:
  /// **'Log food on 20 days'**
  String get chIdea21;

  /// No description provided for @chIdea22.
  ///
  /// In en, this message translates to:
  /// **'Note your mood on 5 days'**
  String get chIdea22;

  /// No description provided for @chIdea23.
  ///
  /// In en, this message translates to:
  /// **'Two weeks of mood notes'**
  String get chIdea23;

  /// No description provided for @chIdea24.
  ///
  /// In en, this message translates to:
  /// **'Stretch ten times'**
  String get chIdea24;

  /// No description provided for @chIdea25.
  ///
  /// In en, this message translates to:
  /// **'Take the stairs 20 times'**
  String get chIdea25;

  /// No description provided for @chIdea26.
  ///
  /// In en, this message translates to:
  /// **'Fresh air five times'**
  String get chIdea26;

  /// No description provided for @wkTitle.
  ///
  /// In en, this message translates to:
  /// **'Your week'**
  String get wkTitle;

  /// No description provided for @wkCard.
  ///
  /// In en, this message translates to:
  /// **'Your week: {what}'**
  String wkCard(String what);

  /// No description provided for @wkWorkouts.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 workout} other{{n} workouts}}'**
  String wkWorkouts(int n);

  /// No description provided for @wkRecords.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 record} other{{n} records}}'**
  String wkRecords(int n);

  /// No description provided for @wkMonthCard.
  ///
  /// In en, this message translates to:
  /// **'Your {month} is ready'**
  String wkMonthCard(String month);

  /// No description provided for @wkStatWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get wkStatWorkouts;

  /// No description provided for @wkTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get wkTime;

  /// No description provided for @wkVsBefore.
  ///
  /// In en, this message translates to:
  /// **'{change} than the week before'**
  String wkVsBefore(String change);

  /// No description provided for @wkMore.
  ///
  /// In en, this message translates to:
  /// **'{t} more'**
  String wkMore(String t);

  /// No description provided for @wkLess.
  ///
  /// In en, this message translates to:
  /// **'{t} less'**
  String wkLess(String t);

  /// No description provided for @wkSame.
  ///
  /// In en, this message translates to:
  /// **'Same time as the week before'**
  String get wkSame;

  /// No description provided for @wkMuscles.
  ///
  /// In en, this message translates to:
  /// **'Top muscles'**
  String get wkMuscles;

  /// No description provided for @wkRuns.
  ///
  /// In en, this message translates to:
  /// **'Runs'**
  String get wkRuns;

  /// No description provided for @wkLongest.
  ///
  /// In en, this message translates to:
  /// **'Longest session'**
  String get wkLongest;

  /// No description provided for @wkRecordsLabel.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get wkRecordsLabel;

  /// No description provided for @wkSleep.
  ///
  /// In en, this message translates to:
  /// **'Average sleep'**
  String get wkSleep;

  /// No description provided for @wkPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned this week'**
  String get wkPlanned;

  /// No description provided for @mobWarm.
  ///
  /// In en, this message translates to:
  /// **'Warm up'**
  String get mobWarm;

  /// No description provided for @mobCool.
  ///
  /// In en, this message translates to:
  /// **'Cool down'**
  String get mobCool;

  /// No description provided for @mobFor.
  ///
  /// In en, this message translates to:
  /// **'For {work}'**
  String mobFor(String work);

  /// No description provided for @mobMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String mobMinutes(int n);

  /// No description provided for @mobSeconds.
  ///
  /// In en, this message translates to:
  /// **'{n} seconds'**
  String mobSeconds(int n);

  /// No description provided for @mobEachSide.
  ///
  /// In en, this message translates to:
  /// **'{n} seconds each side'**
  String mobEachSide(int n);

  /// No description provided for @mobStart.
  ///
  /// In en, this message translates to:
  /// **'Start, {n} min'**
  String mobStart(int n);

  /// No description provided for @mobStep.
  ///
  /// In en, this message translates to:
  /// **'{i} of {n}'**
  String mobStep(int i, int n);

  /// No description provided for @mobSideOne.
  ///
  /// In en, this message translates to:
  /// **'First side'**
  String get mobSideOne;

  /// No description provided for @mobSideTwo.
  ///
  /// In en, this message translates to:
  /// **'Now the other side'**
  String get mobSideTwo;

  /// No description provided for @mobPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get mobPause;

  /// No description provided for @mobResume.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get mobResume;

  /// No description provided for @mobNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get mobNext;

  /// No description provided for @mobFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get mobFinish;

  /// No description provided for @mobWarmDone.
  ///
  /// In en, this message translates to:
  /// **'You are warm'**
  String get mobWarmDone;

  /// No description provided for @mobWarmDoneHint.
  ///
  /// In en, this message translates to:
  /// **'Start your first exercise with a lighter set.'**
  String get mobWarmDoneHint;

  /// No description provided for @mobCoolDone.
  ///
  /// In en, this message translates to:
  /// **'Well done'**
  String get mobCoolDone;

  /// No description provided for @mobCoolDoneHint.
  ///
  /// In en, this message translates to:
  /// **'Drink some water and give those muscles a rest.'**
  String get mobCoolDoneHint;

  /// No description provided for @heroDone.
  ///
  /// In en, this message translates to:
  /// **'Done today'**
  String get heroDone;

  /// No description provided for @heroMove.
  ///
  /// In en, this message translates to:
  /// **'Move {work} to {day}'**
  String heroMove(String work, String day);

  /// No description provided for @heroMoved.
  ///
  /// In en, this message translates to:
  /// **'{work} is now on {day}'**
  String heroMoved(String work, String day);

  /// No description provided for @dayNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged on this day.'**
  String get dayNothing;

  /// No description provided for @dayPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned: {plan}'**
  String dayPlanned(String plan);

  /// No description provided for @dayChangePlan.
  ///
  /// In en, this message translates to:
  /// **'Change the plan'**
  String get dayChangePlan;

  /// No description provided for @dayLogAnother.
  ///
  /// In en, this message translates to:
  /// **'Log another workout'**
  String get dayLogAnother;

  /// No description provided for @dayMark.
  ///
  /// In en, this message translates to:
  /// **'Mark as trained, rest or sick'**
  String get dayMark;

  /// No description provided for @repeatWorkout.
  ///
  /// In en, this message translates to:
  /// **'Do this workout again'**
  String get repeatWorkout;

  /// No description provided for @startMuscles.
  ///
  /// In en, this message translates to:
  /// **'What are you training?'**
  String get startMuscles;

  /// No description provided for @trainLogging.
  ///
  /// In en, this message translates to:
  /// **'Logging for {day}'**
  String trainLogging(String day);

  /// No description provided for @planTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'How much time do you have?'**
  String get planTimeLabel;

  /// No description provided for @planTimeChoice.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String planTimeChoice(int n);

  /// No description provided for @planTired.
  ///
  /// In en, this message translates to:
  /// **'{muscle} is still recovering, so it sits this one out.'**
  String planTired(String muscle);

  /// No description provided for @planTiredAnyway.
  ///
  /// In en, this message translates to:
  /// **'Add it anyway'**
  String get planTiredAnyway;

  /// No description provided for @planGoEasy.
  ///
  /// In en, this message translates to:
  /// **'Everything here is still recovering. Go easy today.'**
  String get planGoEasy;

  /// No description provided for @planShuffle.
  ///
  /// In en, this message translates to:
  /// **'Shuffle'**
  String get planShuffle;

  /// No description provided for @planSwap.
  ///
  /// In en, this message translates to:
  /// **'Swap {name}'**
  String planSwap(String name);

  /// No description provided for @planNoSwap.
  ///
  /// In en, this message translates to:
  /// **'Nothing else to swap to for this muscle'**
  String get planNoSwap;

  /// No description provided for @recHeaviest.
  ///
  /// In en, this message translates to:
  /// **'Heaviest yet'**
  String get recHeaviest;

  /// No description provided for @recLeastHelp.
  ///
  /// In en, this message translates to:
  /// **'Least help yet'**
  String get recLeastHelp;

  /// No description provided for @recRepsAtWeight.
  ///
  /// In en, this message translates to:
  /// **'Most reps at this weight'**
  String get recRepsAtWeight;

  /// No description provided for @recBestMax.
  ///
  /// In en, this message translates to:
  /// **'Best estimated max'**
  String get recBestMax;

  /// No description provided for @recBiggestSet.
  ///
  /// In en, this message translates to:
  /// **'Biggest set yet'**
  String get recBiggestSet;

  /// No description provided for @recWeightForReps.
  ///
  /// In en, this message translates to:
  /// **'Heaviest for {n, plural, one{{n} rep} other{{n} reps}}'**
  String recWeightForReps(int n);

  /// No description provided for @recMostReps.
  ///
  /// In en, this message translates to:
  /// **'Most reps yet'**
  String get recMostReps;

  /// No description provided for @recLongest.
  ///
  /// In en, this message translates to:
  /// **'Longest yet'**
  String get recLongest;

  /// No description provided for @recFarthest.
  ///
  /// In en, this message translates to:
  /// **'Farthest yet'**
  String get recFarthest;

  /// No description provided for @recClose.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} more rep} other{{n} more reps}} would be a record at this weight'**
  String recClose(int n);

  /// No description provided for @trendUpSet.
  ///
  /// In en, this message translates to:
  /// **'Better than last time'**
  String get trendUpSet;

  /// No description provided for @trendSameSet.
  ///
  /// In en, this message translates to:
  /// **'Same as last time'**
  String get trendSameSet;

  /// No description provided for @trendDownSet.
  ///
  /// In en, this message translates to:
  /// **'Below last time'**
  String get trendDownSet;

  /// No description provided for @setHintsSetting.
  ///
  /// In en, this message translates to:
  /// **'Records and arrows'**
  String get setHintsSetting;

  /// No description provided for @setHintsHint.
  ///
  /// In en, this message translates to:
  /// **'Says which record a set is and compares it with last time'**
  String get setHintsHint;

  /// No description provided for @leftTitle.
  ///
  /// In en, this message translates to:
  /// **'Not done last time'**
  String get leftTitle;

  /// No description provided for @leftBody.
  ///
  /// In en, this message translates to:
  /// **'You did not get to {names}. Start with those?'**
  String leftBody(String names);

  /// No description provided for @leftFirst.
  ///
  /// In en, this message translates to:
  /// **'Start with those'**
  String get leftFirst;

  /// No description provided for @leftPlan.
  ///
  /// In en, this message translates to:
  /// **'Just today\'s plan'**
  String get leftPlan;

  /// No description provided for @idleChannel.
  ///
  /// In en, this message translates to:
  /// **'Still training?'**
  String get idleChannel;

  /// No description provided for @idleChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'Asks when a workout has been quiet for a while'**
  String get idleChannelWhy;

  /// No description provided for @idleTitle.
  ///
  /// In en, this message translates to:
  /// **'Still training?'**
  String get idleTitle;

  /// No description provided for @idleBody.
  ///
  /// In en, this message translates to:
  /// **'Nothing ticked for {n} minutes. Without an answer the workout is saved up to your last set.'**
  String idleBody(int n);

  /// No description provided for @idleKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get idleKeep;

  /// No description provided for @idleFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get idleFinish;

  /// No description provided for @idleSavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Workout saved'**
  String get idleSavedTitle;

  /// No description provided for @idleSavedBody.
  ///
  /// In en, this message translates to:
  /// **'It ended with your last set at {time}. You can open it and keep going.'**
  String idleSavedBody(String time);

  /// No description provided for @idleSavedCard.
  ///
  /// In en, this message translates to:
  /// **'It was quiet for a while, so this ended with your last set at {time}. Not done yet? Tap Keep training below.'**
  String idleSavedCard(String time);

  /// No description provided for @idleSetting.
  ///
  /// In en, this message translates to:
  /// **'Ask if I am still training'**
  String get idleSetting;

  /// No description provided for @idleSettingHint.
  ///
  /// In en, this message translates to:
  /// **'After quiet minutes. Without an answer the workout is saved up to your last set.'**
  String get idleSettingHint;

  /// No description provided for @idleAfter.
  ///
  /// In en, this message translates to:
  /// **'After {n} minutes'**
  String idleAfter(int n);

  /// No description provided for @youtubeForm.
  ///
  /// In en, this message translates to:
  /// **'Watch the form on YouTube'**
  String get youtubeForm;

  /// No description provided for @youtubeFormHint.
  ///
  /// In en, this message translates to:
  /// **'Opens a YouTube search'**
  String get youtubeFormHint;

  /// No description provided for @workoutDeleted.
  ///
  /// In en, this message translates to:
  /// **'Workout deleted'**
  String get workoutDeleted;

  /// No description provided for @strengthTitle.
  ///
  /// In en, this message translates to:
  /// **'Strength level'**
  String get strengthTitle;

  /// No description provided for @gdRange.
  ///
  /// In en, this message translates to:
  /// **'At this pace in {low} to {high} weeks.'**
  String gdRange(int low, int high);

  /// No description provided for @gdOpen.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{At this pace in {n} week or more.} other{At this pace in {n} weeks or more.}}'**
  String gdOpen(int n);

  /// No description provided for @gdClose.
  ///
  /// In en, this message translates to:
  /// **'You are close. It can happen any day now.'**
  String get gdClose;

  /// No description provided for @gdLater.
  ///
  /// In en, this message translates to:
  /// **'At this pace this takes longer than half a year. A nearer goal on the way can help.'**
  String get gdLater;

  /// No description provided for @gdAway.
  ///
  /// In en, this message translates to:
  /// **'At the moment it is not getting closer.'**
  String get gdAway;

  /// No description provided for @gdStale.
  ///
  /// In en, this message translates to:
  /// **'Not done for {n} weeks. Do it again and the date comes back.'**
  String gdStale(int n);

  /// No description provided for @gdStaleWeight.
  ///
  /// In en, this message translates to:
  /// **'Not weighed for {n} weeks. Weigh in again and the date comes back.'**
  String gdStaleWeight(int n);

  /// No description provided for @gdFewLift.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Not enough yet for a date. {n} more day with this exercise.} other{Not enough yet for a date. {n} more days with this exercise.}}'**
  String gdFewLift(int n);

  /// No description provided for @gdFewRun.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Not enough yet for a date. {n} more run.} other{Not enough yet for a date. {n} more runs.}}'**
  String gdFewRun(int n);

  /// No description provided for @gdFewWeight.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Not enough yet for a date. {n} more weigh-in.} other{Not enough yet for a date. {n} more weigh-ins.}}'**
  String gdFewWeight(int n);

  /// No description provided for @gdRest.
  ///
  /// In en, this message translates to:
  /// **'No rush. Your goal waits for you.'**
  String get gdRest;

  /// No description provided for @gdTooFast.
  ///
  /// In en, this message translates to:
  /// **'This is faster than My plan goes. Slower is easier on your body and your muscles.'**
  String get gdTooFast;

  /// No description provided for @gdRefused.
  ///
  /// In en, this message translates to:
  /// **'This goal is outside the range My plan uses, so there is no date.'**
  String get gdRefused;

  /// No description provided for @gdAfterBreak.
  ///
  /// In en, this message translates to:
  /// **'Counted since you came back.'**
  String get gdAfterBreak;

  /// No description provided for @gdGuessed.
  ///
  /// In en, this message translates to:
  /// **'Estimated from your runs at other distances. Run {distance} once to make it surer.'**
  String gdGuessed(String distance);

  /// No description provided for @gdStepTwice.
  ///
  /// In en, this message translates to:
  /// **'What can help: do it on two days a week.'**
  String get gdStepTwice;

  /// No description provided for @gdStepRep.
  ///
  /// In en, this message translates to:
  /// **'What can help: one more rep per set before you add weight.'**
  String get gdStepRep;

  /// No description provided for @gdStepPush.
  ///
  /// In en, this message translates to:
  /// **'What can help: one more easy set.'**
  String get gdStepPush;

  /// No description provided for @gdStepRunMore.
  ///
  /// In en, this message translates to:
  /// **'What can help: one more easy run a week.'**
  String get gdStepRunMore;

  /// No description provided for @gdStepRunFast.
  ///
  /// In en, this message translates to:
  /// **'What can help: a few faster minutes in one run a week.'**
  String get gdStepRunFast;

  /// No description provided for @gdStepWeigh.
  ///
  /// In en, this message translates to:
  /// **'Weight goes up and down. Weighing at the same time of day shows the direction sooner.'**
  String get gdStepWeigh;

  /// No description provided for @gdFoot.
  ///
  /// In en, this message translates to:
  /// **'An estimate from your last weeks, not a promise.'**
  String get gdFoot;

  /// No description provided for @gdReached.
  ///
  /// In en, this message translates to:
  /// **'You did it'**
  String get gdReached;

  /// No description provided for @gdNext.
  ///
  /// In en, this message translates to:
  /// **'Next one?'**
  String get gdNext;

  /// No description provided for @gdEnough.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get gdEnough;

  /// No description provided for @gdHold.
  ///
  /// In en, this message translates to:
  /// **'Hold it here'**
  String get gdHold;

  /// No description provided for @gdReachedWeight.
  ///
  /// In en, this message translates to:
  /// **'Holding it is a goal too.'**
  String get gdReachedWeight;

  /// No description provided for @gdMaxLabel.
  ///
  /// In en, this message translates to:
  /// **'{weight} estimated max'**
  String gdMaxLabel(String weight);

  /// No description provided for @gdMaxShort.
  ///
  /// In en, this message translates to:
  /// **'Estimated max'**
  String get gdMaxShort;

  /// No description provided for @gdWeightReps.
  ///
  /// In en, this message translates to:
  /// **'Weight and reps'**
  String get gdWeightReps;

  /// No description provided for @gdReps.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get gdReps;

  /// No description provided for @gdUnder.
  ///
  /// In en, this message translates to:
  /// **'{distance} under {time}'**
  String gdUnder(String distance, String time);

  /// No description provided for @gdRunFar.
  ///
  /// In en, this message translates to:
  /// **'Run {distance}'**
  String gdRunFar(String distance);

  /// No description provided for @gdBody.
  ///
  /// In en, this message translates to:
  /// **'Body weight'**
  String get gdBody;

  /// No description provided for @gdRun.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get gdRun;

  /// No description provided for @gdOffer.
  ///
  /// In en, this message translates to:
  /// **'A goal to look forward to?'**
  String get gdOffer;

  /// No description provided for @gdSet.
  ///
  /// In en, this message translates to:
  /// **'Set this goal'**
  String get gdSet;

  /// No description provided for @gdOther.
  ///
  /// In en, this message translates to:
  /// **'Other goal'**
  String get gdOther;

  /// No description provided for @gdMore.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} more goal} other{{n} more goals}}'**
  String gdMore(int n);

  /// No description provided for @gdAll.
  ///
  /// In en, this message translates to:
  /// **'Your goals'**
  String get gdAll;

  /// No description provided for @gdAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a goal'**
  String get gdAdd;

  /// No description provided for @gdAddSub.
  ///
  /// In en, this message translates to:
  /// **'Just above what you do today. Change it as you like.'**
  String get gdAddSub;

  /// No description provided for @gdNoSpot.
  ///
  /// In en, this message translates to:
  /// **'Do an exercise or a run first. Then a goal can start from there.'**
  String get gdNoSpot;

  /// No description provided for @gdTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get gdTime;

  /// No description provided for @gdDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get gdDistance;

  /// No description provided for @gdDid.
  ///
  /// In en, this message translates to:
  /// **'You already did this on {day}. A little more?'**
  String gdDid(String day);

  /// No description provided for @gdTooLow.
  ///
  /// In en, this message translates to:
  /// **'My plan does not go below {weight} for your height.'**
  String gdTooLow(String weight);

  /// No description provided for @gdNoLoss.
  ///
  /// In en, this message translates to:
  /// **'My plan does not suggest losing weight for you.'**
  String get gdNoLoss;

  /// No description provided for @beatLastTime.
  ///
  /// In en, this message translates to:
  /// **'last time'**
  String get beatLastTime;

  /// No description provided for @beatToday.
  ///
  /// In en, this message translates to:
  /// **'earlier today'**
  String get beatToday;

  /// No description provided for @beatRepsAhead.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} rep} other{{n} reps}} ahead of {day}'**
  String beatRepsAhead(int n, String day);

  /// No description provided for @beatRepsBehind.
  ///
  /// In en, this message translates to:
  /// **'{day} had {n, plural, one{{n} rep} other{{n} reps}} more'**
  String beatRepsBehind(int n, String day);

  /// No description provided for @beatSecAhead.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} second} other{{n} seconds}} ahead of {day}'**
  String beatSecAhead(int n, String day);

  /// No description provided for @beatSecBehind.
  ///
  /// In en, this message translates to:
  /// **'{day} had {n, plural, one{{n} second} other{{n} seconds}} more'**
  String beatSecBehind(int n, String day);

  /// No description provided for @beatLevel.
  ///
  /// In en, this message translates to:
  /// **'Level with {day}'**
  String beatLevel(String day);

  /// No description provided for @beatAhead.
  ///
  /// In en, this message translates to:
  /// **'Ahead of {day}'**
  String beatAhead(String day);

  /// No description provided for @beatBehind.
  ///
  /// In en, this message translates to:
  /// **'{day} was a little ahead'**
  String beatBehind(String day);

  /// No description provided for @beatAheadBy.
  ///
  /// In en, this message translates to:
  /// **'Ahead of {day}, {change}'**
  String beatAheadBy(String day, String change);

  /// No description provided for @beatLevelBy.
  ///
  /// In en, this message translates to:
  /// **'Level with {day}, {change}'**
  String beatLevelBy(String day, String change);

  /// No description provided for @beatHeavierFewer.
  ///
  /// In en, this message translates to:
  /// **'{change} than {day}, fewer reps'**
  String beatHeavierFewer(String day, String change);

  /// No description provided for @beatOnlyBy.
  ///
  /// In en, this message translates to:
  /// **'{change} than {day}'**
  String beatOnlyBy(String day, String change);

  /// No description provided for @beatHeavier.
  ///
  /// In en, this message translates to:
  /// **'{kg} heavier'**
  String beatHeavier(String kg);

  /// No description provided for @beatLighter.
  ///
  /// In en, this message translates to:
  /// **'{kg} lighter'**
  String beatLighter(String kg);

  /// No description provided for @beatLessHelp.
  ///
  /// In en, this message translates to:
  /// **'{kg} less help'**
  String beatLessHelp(String kg);

  /// No description provided for @beatMoreHelp.
  ///
  /// In en, this message translates to:
  /// **'{kg} more help'**
  String beatMoreHelp(String kg);

  /// No description provided for @beatThisSet.
  ///
  /// In en, this message translates to:
  /// **'Set {n} then: {set}'**
  String beatThisSet(int n, String set);

  /// No description provided for @beatTotalReps.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} rep} other{{n} reps}} ahead of last time'**
  String beatTotalReps(int n);

  /// No description provided for @beatTotalLevel.
  ///
  /// In en, this message translates to:
  /// **'Level with last time'**
  String get beatTotalLevel;

  /// No description provided for @beatTotalBehind.
  ///
  /// In en, this message translates to:
  /// **'Last time had {n, plural, one{{n} rep} other{{n} reps}} more'**
  String beatTotalBehind(int n);

  /// No description provided for @beatTotalSome.
  ///
  /// In en, this message translates to:
  /// **'Ahead in {n} of {all} exercises'**
  String beatTotalSome(int n, int all);

  /// No description provided for @beatTotalLess.
  ///
  /// In en, this message translates to:
  /// **'Last time had a little more'**
  String get beatTotalLess;

  /// No description provided for @beatTotalSub.
  ///
  /// In en, this message translates to:
  /// **'The same sets compared, exercise by exercise.'**
  String get beatTotalSub;

  /// No description provided for @beatTotalCalm.
  ///
  /// In en, this message translates to:
  /// **'That happens. One workout says little.'**
  String get beatTotalCalm;

  /// No description provided for @beatSetting.
  ///
  /// In en, this message translates to:
  /// **'Beat your last time'**
  String get beatSetting;

  /// No description provided for @beatSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Shows in a workout how your sets compare with last time. Stays quiet on tired or painful days.'**
  String get beatSettingHint;

  /// No description provided for @rivalSetting.
  ///
  /// In en, this message translates to:
  /// **'Run along with your last run'**
  String get rivalSetting;

  /// No description provided for @rivalSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Shows and says while you run how far you are ahead or behind. Stays quiet on tired days.'**
  String get rivalSettingHint;

  /// No description provided for @rivalTitle.
  ///
  /// In en, this message translates to:
  /// **'Run along with'**
  String get rivalTitle;

  /// No description provided for @rivalLast.
  ///
  /// In en, this message translates to:
  /// **'Your last run'**
  String get rivalLast;

  /// No description provided for @rivalBest.
  ///
  /// In en, this message translates to:
  /// **'Your best run of this length'**
  String get rivalBest;

  /// No description provided for @rivalNone.
  ///
  /// In en, this message translates to:
  /// **'Nobody'**
  String get rivalNone;

  /// No description provided for @rivalNoneHint.
  ///
  /// In en, this message translates to:
  /// **'Just run'**
  String get rivalNoneHint;

  /// No description provided for @rivalLastRun.
  ///
  /// In en, this message translates to:
  /// **'your last run'**
  String get rivalLastRun;

  /// No description provided for @rivalBestRun.
  ///
  /// In en, this message translates to:
  /// **'your best run'**
  String get rivalBestRun;

  /// No description provided for @rivalAhead.
  ///
  /// In en, this message translates to:
  /// **'{m} ahead of {day}'**
  String rivalAhead(String m, String day);

  /// No description provided for @rivalBehind.
  ///
  /// In en, this message translates to:
  /// **'{day} is {m} ahead'**
  String rivalBehind(String m, String day);

  /// No description provided for @rivalDoneAhead.
  ///
  /// In en, this message translates to:
  /// **'{distance} done, {time} faster than {day}'**
  String rivalDoneAhead(String distance, String time, String day);

  /// No description provided for @rivalDoneLevel.
  ///
  /// In en, this message translates to:
  /// **'{distance} done, the same time as {day}'**
  String rivalDoneLevel(String distance, String day);

  /// No description provided for @rivalDoneBehind.
  ///
  /// In en, this message translates to:
  /// **'{distance} done. {day} was {time} faster'**
  String rivalDoneBehind(String distance, String time, String day);

  /// No description provided for @rivalWait.
  ///
  /// In en, this message translates to:
  /// **'Waiting for GPS'**
  String get rivalWait;

  /// No description provided for @rivalSaidAhead.
  ///
  /// In en, this message translates to:
  /// **'{n} metres ahead of {day}.'**
  String rivalSaidAhead(int n, String day);

  /// No description provided for @rivalSaidBehind.
  ///
  /// In en, this message translates to:
  /// **'{day} is {n} metres ahead.'**
  String rivalSaidBehind(int n, String day);

  /// No description provided for @rivalSaidAheadYd.
  ///
  /// In en, this message translates to:
  /// **'{n} yards ahead of {day}.'**
  String rivalSaidAheadYd(int n, String day);

  /// No description provided for @rivalSaidBehindYd.
  ///
  /// In en, this message translates to:
  /// **'{day} is {n} yards ahead.'**
  String rivalSaidBehindYd(int n, String day);

  /// No description provided for @rivalSaidLevel.
  ///
  /// In en, this message translates to:
  /// **'Level with {day}.'**
  String rivalSaidLevel(String day);

  /// No description provided for @strengthNovice.
  ///
  /// In en, this message translates to:
  /// **'Novice'**
  String get strengthNovice;

  /// No description provided for @strengthNext.
  ///
  /// In en, this message translates to:
  /// **'{level} from about {weight} estimated max'**
  String strengthNext(String level, String weight);

  /// No description provided for @strengthTop.
  ///
  /// In en, this message translates to:
  /// **'The top level here. Nice and steady from now on.'**
  String get strengthTop;

  /// No description provided for @strengthRough.
  ///
  /// In en, this message translates to:
  /// **'A rough guide, not a grade.'**
  String get strengthRough;

  /// No description provided for @stravaUpload.
  ///
  /// In en, this message translates to:
  /// **'Open Strava upload page'**
  String get stravaUpload;

  /// No description provided for @stravaHow.
  ///
  /// In en, this message translates to:
  /// **'1. Tap a workout below and save the file.\n2. Open the upload page and choose that file.\nRuns take their route along, lifting takes its sets.'**
  String get stravaHow;

  /// No description provided for @heatRangeMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get heatRangeMonth;

  /// No description provided for @helpPastQ.
  ///
  /// In en, this message translates to:
  /// **'How do I log yesterday\'s workout?'**
  String get helpPastQ;

  /// No description provided for @helpPastA.
  ///
  /// In en, this message translates to:
  /// **'Tap + at the bottom, then Yesterday or Other day. You can also tap any date on the Home calendar. Food, sleep, mood and weight work the same way.'**
  String get helpPastA;

  /// No description provided for @helpOtherQ.
  ///
  /// In en, this message translates to:
  /// **'I did a different workout than planned. What now?'**
  String get helpOtherQ;

  /// No description provided for @helpOtherA.
  ///
  /// In en, this message translates to:
  /// **'Just log what you did. Home shows the real workout, and offers to move the planned one to your next free day.'**
  String get helpOtherA;

  /// No description provided for @helpStravaQ.
  ///
  /// In en, this message translates to:
  /// **'Can I send workouts to Strava?'**
  String get helpStravaQ;

  /// No description provided for @helpStravaA.
  ///
  /// In en, this message translates to:
  /// **'Yes, by file: Settings › {section} › “{row}”. Strava has no free automatic link for small apps, so you upload the file on its website.'**
  String helpStravaA(String section, String row);

  /// No description provided for @tipsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tips and tour'**
  String get tipsTitle;

  /// No description provided for @tipsSearch.
  ///
  /// In en, this message translates to:
  /// **'Search tips'**
  String get tipsSearch;

  /// No description provided for @tipsNone.
  ///
  /// In en, this message translates to:
  /// **'No tip matches that.'**
  String get tipsNone;

  /// No description provided for @tipsTourAgain.
  ///
  /// In en, this message translates to:
  /// **'Show the tours again'**
  String get tipsTourAgain;

  /// No description provided for @tipsClose.
  ///
  /// In en, this message translates to:
  /// **'Close tip'**
  String get tipsClose;

  /// No description provided for @tipsNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get tipsNext;

  /// No description provided for @tipsSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get tipsSkip;

  /// No description provided for @tipsGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get tipsGotIt;

  /// No description provided for @repTitle.
  ///
  /// In en, this message translates to:
  /// **'My reports'**
  String get repTitle;

  /// No description provided for @repThen.
  ///
  /// In en, this message translates to:
  /// **'Then'**
  String get repThen;

  /// No description provided for @repNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get repNow;

  /// No description provided for @repNoChange.
  ///
  /// In en, this message translates to:
  /// **'No change'**
  String get repNoChange;

  /// No description provided for @repFaster.
  ///
  /// In en, this message translates to:
  /// **'{pace} faster'**
  String repFaster(String pace);

  /// No description provided for @repSlower.
  ///
  /// In en, this message translates to:
  /// **'{pace} slower'**
  String repSlower(String pace);

  /// No description provided for @repHeroWorkouts.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{workout} other{workouts}}'**
  String repHeroWorkouts(int n);

  /// No description provided for @repHeroHours.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 hour of training} other{{n} hours of training}}'**
  String repHeroHours(int n);

  /// No description provided for @repHeroRan.
  ///
  /// In en, this message translates to:
  /// **'run'**
  String get repHeroRan;

  /// No description provided for @repHeroRuns.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 run} other{{n} runs}}'**
  String repHeroRuns(int n);

  /// No description provided for @repHeroFood.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{day with food logged} other{days with food logged}}'**
  String repHeroFood(int n);

  /// No description provided for @repHeroMonths.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{month of logging} other{months of logging}}'**
  String repHeroMonths(int n);

  /// No description provided for @repDaily.
  ///
  /// In en, this message translates to:
  /// **'Day to day'**
  String get repDaily;

  /// No description provided for @repSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all reports'**
  String get repSeeAll;

  /// No description provided for @repSetting.
  ///
  /// In en, this message translates to:
  /// **'Progress reports'**
  String get repSetting;

  /// No description provided for @repSettingHint.
  ///
  /// In en, this message translates to:
  /// **'When short look-backs appear on Home.'**
  String get repSettingHint;

  /// No description provided for @repWeekly.
  ///
  /// In en, this message translates to:
  /// **'Every week'**
  String get repWeekly;

  /// No description provided for @repMonthly.
  ///
  /// In en, this message translates to:
  /// **'Every month'**
  String get repMonthly;

  /// No description provided for @repMilestones.
  ///
  /// In en, this message translates to:
  /// **'At 3, 6, 9 and 12 months, then yearly'**
  String get repMilestones;

  /// No description provided for @repWeekOf.
  ///
  /// In en, this message translates to:
  /// **'Week of {day}'**
  String repWeekOf(String day);

  /// No description provided for @repMonthName.
  ///
  /// In en, this message translates to:
  /// **'{month} {year}'**
  String repMonthName(String month, String year);

  /// No description provided for @repMonthsName.
  ///
  /// In en, this message translates to:
  /// **'{n} months of logging'**
  String repMonthsName(int n);

  /// No description provided for @repYearsName.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 year of logging} other{{n} years of logging}}'**
  String repYearsName(int n);

  /// No description provided for @repWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get repWorkouts;

  /// No description provided for @repTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get repTime;

  /// No description provided for @repActiveDays.
  ///
  /// In en, this message translates to:
  /// **'Days you trained'**
  String get repActiveDays;

  /// No description provided for @repMoreThanMonth.
  ///
  /// In en, this message translates to:
  /// **'{n} more than {month}'**
  String repMoreThanMonth(int n, String month);

  /// No description provided for @repFewerThanMonth.
  ///
  /// In en, this message translates to:
  /// **'{n} fewer than {month}'**
  String repFewerThanMonth(int n, String month);

  /// No description provided for @repSameAsMonth.
  ///
  /// In en, this message translates to:
  /// **'Same as {month}'**
  String repSameAsMonth(String month);

  /// No description provided for @repTimeMore.
  ///
  /// In en, this message translates to:
  /// **'{time} more than {month}'**
  String repTimeMore(String time, String month);

  /// No description provided for @repTimeLess.
  ///
  /// In en, this message translates to:
  /// **'{time} less than {month}'**
  String repTimeLess(String time, String month);

  /// No description provided for @repBest.
  ///
  /// In en, this message translates to:
  /// **'Best improvement'**
  String get repBest;

  /// No description provided for @repMuscles.
  ///
  /// In en, this message translates to:
  /// **'Favourite muscles'**
  String get repMuscles;

  /// No description provided for @repWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get repWeight;

  /// No description provided for @repRuns.
  ///
  /// In en, this message translates to:
  /// **'Runs'**
  String get repRuns;

  /// No description provided for @repSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep, on average'**
  String get repSleep;

  /// No description provided for @repInARow.
  ///
  /// In en, this message translates to:
  /// **'Weeks in a row'**
  String get repInARow;

  /// No description provided for @repQuieterMonth.
  ///
  /// In en, this message translates to:
  /// **'A quieter month. That happens, and what you did still counts.'**
  String get repQuieterMonth;

  /// No description provided for @repQuieter.
  ///
  /// In en, this message translates to:
  /// **'The last weeks were quieter than the first. That happens, and what you did still counts.'**
  String get repQuieter;

  /// No description provided for @repPerWeek.
  ///
  /// In en, this message translates to:
  /// **'Workouts per week'**
  String get repPerWeek;

  /// No description provided for @repPerMonth.
  ///
  /// In en, this message translates to:
  /// **'Workouts per month'**
  String get repPerMonth;

  /// No description provided for @repThenNow.
  ///
  /// In en, this message translates to:
  /// **'Then and now'**
  String get repThenNow;

  /// No description provided for @repThenNowNote.
  ///
  /// In en, this message translates to:
  /// **'Your first {n} days against your last {n} days.'**
  String repThenNowNote(int n);

  /// No description provided for @repFromTo.
  ///
  /// In en, this message translates to:
  /// **'{from} to {to}'**
  String repFromTo(String from, String to);

  /// No description provided for @repLiftNote.
  ///
  /// In en, this message translates to:
  /// **'Best single lift, estimated from your sets.'**
  String get repLiftNote;

  /// No description provided for @repPace.
  ///
  /// In en, this message translates to:
  /// **'Running pace'**
  String get repPace;

  /// No description provided for @repWeightLine.
  ///
  /// In en, this message translates to:
  /// **'Body weight'**
  String get repWeightLine;

  /// No description provided for @repBalance.
  ///
  /// In en, this message translates to:
  /// **'Sets per muscle'**
  String get repBalance;

  /// No description provided for @repMedals.
  ///
  /// In en, this message translates to:
  /// **'Medals won'**
  String get repMedals;

  /// No description provided for @repFoodDays.
  ///
  /// In en, this message translates to:
  /// **'Days with food logged'**
  String get repFoodDays;

  /// No description provided for @repHabit.
  ///
  /// In en, this message translates to:
  /// **'Something that went together'**
  String get repHabit;

  /// No description provided for @repHabitSleep.
  ///
  /// In en, this message translates to:
  /// **'You trained on {rested}% of days after 7 hours of sleep or more, and on {short}% after shorter nights. This does not show that one caused the other.'**
  String repHabitSleep(int rested, int short);

  /// No description provided for @repNext.
  ///
  /// In en, this message translates to:
  /// **'One next step'**
  String get repNext;

  /// No description provided for @repNextKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep your rhythm. {n, plural, =1{1 workout} other{{n} workouts}} so far, and the next one is what counts.'**
  String repNextKeep(int n);

  /// No description provided for @repNextTwo.
  ///
  /// In en, this message translates to:
  /// **'Try two short workouts a week. Small and regular goes a long way.'**
  String get repNextTwo;

  /// No description provided for @repNextMuscle.
  ///
  /// In en, this message translates to:
  /// **'Add a few sets for {muscle} when you next train.'**
  String repNextMuscle(String muscle);

  /// No description provided for @repNextTry.
  ///
  /// In en, this message translates to:
  /// **'When you feel ready, try one short workout.'**
  String get repNextTry;

  /// No description provided for @repShare.
  ///
  /// In en, this message translates to:
  /// **'Share picture'**
  String get repShare;

  /// No description provided for @repStory.
  ///
  /// In en, this message translates to:
  /// **'Watch the month story'**
  String get repStory;

  /// No description provided for @repPage.
  ///
  /// In en, this message translates to:
  /// **'Page {n} of {total}'**
  String repPage(int n, int total);

  /// No description provided for @repNextPage.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get repNextPage;

  /// No description provided for @tipsSkipAll.
  ///
  /// In en, this message translates to:
  /// **'Skip all tours'**
  String get tipsSkipAll;

  /// No description provided for @tourNameHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tourNameHome;

  /// No description provided for @tourNameFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get tourNameFood;

  /// No description provided for @tourNameAdd.
  ///
  /// In en, this message translates to:
  /// **'The + button'**
  String get tourNameAdd;

  /// No description provided for @tourNameProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get tourNameProgress;

  /// No description provided for @tourNameProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get tourNameProfile;

  /// No description provided for @tourFoodLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Search and log'**
  String get tourFoodLogTitle;

  /// No description provided for @tourFoodLogBody.
  ///
  /// In en, this message translates to:
  /// **'Type what you ate and pick it from the list. Foods you use often are quick to find.'**
  String get tourFoodLogBody;

  /// No description provided for @tourFoodMealsTitle.
  ///
  /// In en, this message translates to:
  /// **'Meals and portions'**
  String get tourFoodMealsTitle;

  /// No description provided for @tourFoodMealsBody.
  ///
  /// In en, this message translates to:
  /// **'See each meal of the day. Tap a food to change how much you had.'**
  String get tourFoodMealsBody;

  /// No description provided for @tourFoodWaterTitle.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get tourFoodWaterTitle;

  /// No description provided for @tourFoodWaterBody.
  ///
  /// In en, this message translates to:
  /// **'Tap to add a glass and watch your day fill up.'**
  String get tourFoodWaterBody;

  /// No description provided for @tourFoodPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'My plan'**
  String get tourFoodPlanTitle;

  /// No description provided for @tourFoodPlanBody.
  ///
  /// In en, this message translates to:
  /// **'Get daily food aims that suit you, or set your own. Nothing changes until you say so.'**
  String get tourFoodPlanBody;

  /// No description provided for @tourAddDayTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick the day'**
  String get tourAddDayTitle;

  /// No description provided for @tourAddDayBody.
  ///
  /// In en, this message translates to:
  /// **'Log for today, yesterday or any earlier day.'**
  String get tourAddDayBody;

  /// No description provided for @tourAddWorkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get tourAddWorkoutTitle;

  /// No description provided for @tourAddWorkoutBody.
  ///
  /// In en, this message translates to:
  /// **'Start today\'s workout, pick another one or note one you already did.'**
  String get tourAddWorkoutBody;

  /// No description provided for @tourAddLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick logs'**
  String get tourAddLogTitle;

  /// No description provided for @tourAddLogBody.
  ///
  /// In en, this message translates to:
  /// **'Each tile adds one thing, like sleep, mood or weight, in a tap or two.'**
  String get tourAddLogBody;

  /// No description provided for @tourAddRunTitle.
  ///
  /// In en, this message translates to:
  /// **'Runs and sports'**
  String get tourAddRunTitle;

  /// No description provided for @tourAddRunBody.
  ///
  /// In en, this message translates to:
  /// **'Start a run here. For an earlier day, add the run or sport you did.'**
  String get tourAddRunBody;

  /// No description provided for @tourProgressDaysTitle.
  ///
  /// In en, this message translates to:
  /// **'Your training days'**
  String get tourProgressDaysTitle;

  /// No description provided for @tourProgressDaysBody.
  ///
  /// In en, this message translates to:
  /// **'Coloured days are days you trained. Tap one to see what you did.'**
  String get tourProgressDaysBody;

  /// No description provided for @tourProgressBodyTitle.
  ///
  /// In en, this message translates to:
  /// **'Body map'**
  String get tourProgressBodyTitle;

  /// No description provided for @tourProgressBodyBody.
  ///
  /// In en, this message translates to:
  /// **'See which muscles got work lately and which are still waiting.'**
  String get tourProgressBodyBody;

  /// No description provided for @tourProgressRecordsTitle.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get tourProgressRecordsTitle;

  /// No description provided for @tourProgressRecordsBody.
  ///
  /// In en, this message translates to:
  /// **'Your best lifts are kept here, so you can see yourself getting stronger.'**
  String get tourProgressRecordsBody;

  /// No description provided for @tourProgressReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'My reports'**
  String get tourProgressReportsTitle;

  /// No description provided for @tourProgressReportsBody.
  ///
  /// In en, this message translates to:
  /// **'Short looks back at your weeks and months. Open or share one at any time.'**
  String get tourProgressReportsBody;

  /// No description provided for @tourProfileYouTitle.
  ///
  /// In en, this message translates to:
  /// **'About you'**
  String get tourProfileYouTitle;

  /// No description provided for @tourProfileYouBody.
  ///
  /// In en, this message translates to:
  /// **'Your name, picture and body facts. They help the app suggest better.'**
  String get tourProfileYouBody;

  /// No description provided for @tourProfileMedalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Medals'**
  String get tourProfileMedalsTitle;

  /// No description provided for @tourProfileMedalsBody.
  ///
  /// In en, this message translates to:
  /// **'The medals you win as you train and log are kept here.'**
  String get tourProfileMedalsBody;

  /// No description provided for @tourProfileYearTitle.
  ///
  /// In en, this message translates to:
  /// **'Your year'**
  String get tourProfileYearTitle;

  /// No description provided for @tourProfileYearBody.
  ///
  /// In en, this message translates to:
  /// **'Your workouts this year, month by month.'**
  String get tourProfileYearBody;

  /// No description provided for @tourProfileSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings and backups'**
  String get tourProfileSettingsTitle;

  /// No description provided for @tourProfileSettingsBody.
  ///
  /// In en, this message translates to:
  /// **'Change units, look and reminders. Under Data you can save a backup and bring it back.'**
  String get tourProfileSettingsBody;

  /// No description provided for @tipsStep.
  ///
  /// In en, this message translates to:
  /// **'{at} of {total}'**
  String tipsStep(int at, int total);

  /// No description provided for @textSizeXLarge.
  ///
  /// In en, this message translates to:
  /// **'Extra large'**
  String get textSizeXLarge;

  /// No description provided for @stickerLookN.
  ///
  /// In en, this message translates to:
  /// **'Look {n}'**
  String stickerLookN(int n);

  /// No description provided for @colorWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get colorWhite;

  /// No description provided for @colorBlack.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get colorBlack;

  /// No description provided for @colorBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get colorBlue;

  /// No description provided for @colorYellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get colorYellow;

  /// No description provided for @colorGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get colorGreen;

  /// No description provided for @colorCream.
  ///
  /// In en, this message translates to:
  /// **'Cream'**
  String get colorCream;

  /// No description provided for @colorOwn.
  ///
  /// In en, this message translates to:
  /// **'Your own colour'**
  String get colorOwn;

  /// No description provided for @stepHours.
  ///
  /// In en, this message translates to:
  /// **'Hour'**
  String get stepHours;

  /// No description provided for @stepMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get stepMinutes;

  /// No description provided for @stepLess.
  ///
  /// In en, this message translates to:
  /// **'Less {what}'**
  String stepLess(String what);

  /// No description provided for @stepMore.
  ///
  /// In en, this message translates to:
  /// **'More {what}'**
  String stepMore(String what);

  /// No description provided for @partThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Sets per part, this week'**
  String get partThisWeek;

  /// No description provided for @partLast30.
  ///
  /// In en, this message translates to:
  /// **'Sets per part, last 30 days'**
  String get partLast30;

  /// No description provided for @keepTitle.
  ///
  /// In en, this message translates to:
  /// **'Save your changes?'**
  String get keepTitle;

  /// No description provided for @keepBody.
  ///
  /// In en, this message translates to:
  /// **'What you typed is not saved yet.'**
  String get keepBody;

  /// No description provided for @keepDrop.
  ///
  /// In en, this message translates to:
  /// **'Throw away'**
  String get keepDrop;

  /// No description provided for @keepWriting.
  ///
  /// In en, this message translates to:
  /// **'Keep writing'**
  String get keepWriting;

  /// No description provided for @planShape.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 workout} other{{n} workouts}}, {d, plural, =1{1 day a week} other{{d} days a week}}'**
  String planShape(int n, int d);

  /// No description provided for @planWorkouts.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 workout} other{{n} workouts}}'**
  String planWorkouts(int n);

  /// No description provided for @planNeeds.
  ///
  /// In en, this message translates to:
  /// **'You need: {list}'**
  String planNeeds(String list);

  /// No description provided for @planAdd.
  ///
  /// In en, this message translates to:
  /// **'Add this plan'**
  String get planAdd;

  /// No description provided for @repPassUsed.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{A rest pass covered 1 week} other{Rest passes covered {n} weeks}}'**
  String repPassUsed(int n);

  /// No description provided for @repCalm.
  ///
  /// In en, this message translates to:
  /// **'Some weeks were calmer than others. What you did still counts.'**
  String get repCalm;

  /// No description provided for @repNotFull.
  ///
  /// In en, this message translates to:
  /// **'{month}, not full yet'**
  String repNotFull(String month);

  /// No description provided for @recapInKicker.
  ///
  /// In en, this message translates to:
  /// **'In {month} you trained'**
  String recapInKicker(String month);

  /// No description provided for @recapFreshIn.
  ///
  /// In en, this message translates to:
  /// **'First time in {month}'**
  String recapFreshIn(String month);

  /// No description provided for @recapForgotIn.
  ///
  /// In en, this message translates to:
  /// **'Left out in {month}: {muscle}'**
  String recapForgotIn(String month, String muscle);

  /// No description provided for @bkForeignHint.
  ///
  /// In en, this message translates to:
  /// **'Nothing was changed. Choose a file whose name starts with stridelift-backup.'**
  String get bkForeignHint;

  /// No description provided for @bkNoSpace.
  ///
  /// In en, this message translates to:
  /// **'There is not enough space on your phone'**
  String get bkNoSpace;

  /// No description provided for @bkNoSpaceHint.
  ///
  /// In en, this message translates to:
  /// **'Nothing was changed. Free some space, then try again.'**
  String get bkNoSpaceHint;

  /// No description provided for @importUnchanged.
  ///
  /// In en, this message translates to:
  /// **'Nothing was changed. Try another file from your old app.'**
  String get importUnchanged;

  /// No description provided for @alarmKept.
  ///
  /// In en, this message translates to:
  /// **'Your alarm sound was not changed. Try another file.'**
  String get alarmKept;

  /// No description provided for @tipsNewTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s new'**
  String get tipsNewTitle;

  /// No description provided for @tipsNewSub.
  ///
  /// In en, this message translates to:
  /// **'Tap one to try it.'**
  String get tipsNewSub;

  /// No description provided for @tipsTopicStart.
  ///
  /// In en, this message translates to:
  /// **'Getting started'**
  String get tipsTopicStart;

  /// No description provided for @tipsTopicTrain.
  ///
  /// In en, this message translates to:
  /// **'Training'**
  String get tipsTopicTrain;

  /// No description provided for @tipsTopicFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get tipsTopicFood;

  /// No description provided for @tipsTopicBody.
  ///
  /// In en, this message translates to:
  /// **'Progress and wellbeing'**
  String get tipsTopicBody;

  /// No description provided for @tipsTopicMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get tipsTopicMore;

  /// No description provided for @helpTipsQ.
  ///
  /// In en, this message translates to:
  /// **'Can I see the tips and tour again?'**
  String get helpTipsQ;

  /// No description provided for @helpTipsA.
  ///
  /// In en, this message translates to:
  /// **'Yes. Tips and tour lists every tip and can replay the first tour.'**
  String get helpTipsA;

  /// No description provided for @tipCalendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Your week'**
  String get tipCalendarTitle;

  /// No description provided for @tipCalendarBody.
  ///
  /// In en, this message translates to:
  /// **'See what you did each day. Tap any date to look back or add something.'**
  String get tipCalendarBody;

  /// No description provided for @tipTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s plan'**
  String get tipTodayTitle;

  /// No description provided for @tipTodayBody.
  ///
  /// In en, this message translates to:
  /// **'Start today\'s workout here. You can also change it to something else.'**
  String get tipTodayBody;

  /// No description provided for @tipLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Log in one tap'**
  String get tipLogTitle;

  /// No description provided for @tipLogBody.
  ///
  /// In en, this message translates to:
  /// **'Add food, water, sleep, mood or weight from these tiles.'**
  String get tipLogBody;

  /// No description provided for @tipAddTitle.
  ///
  /// In en, this message translates to:
  /// **'The + button'**
  String get tipAddTitle;

  /// No description provided for @tipAddBody.
  ///
  /// In en, this message translates to:
  /// **'Start a workout or a run, or log something for yesterday or another day.'**
  String get tipAddBody;

  /// No description provided for @tipFoodTabTitle.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get tipFoodTabTitle;

  /// No description provided for @tipFoodTabBody.
  ///
  /// In en, this message translates to:
  /// **'Add your meals and see your total for the day.'**
  String get tipFoodTabBody;

  /// No description provided for @tipFoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Log food by name'**
  String get tipFoodTitle;

  /// No description provided for @tipFoodBody.
  ///
  /// In en, this message translates to:
  /// **'Type what you ate to search by name. Many Indian foods are built in.'**
  String get tipFoodBody;

  /// No description provided for @tipProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Look back any time'**
  String get tipProgressTitle;

  /// No description provided for @tipProgressBody.
  ///
  /// In en, this message translates to:
  /// **'Your workouts add up here. Check this page weekly to see how far you have come.'**
  String get tipProgressBody;

  /// No description provided for @tipRunTitle.
  ///
  /// In en, this message translates to:
  /// **'With or without GPS'**
  String get tipRunTitle;

  /// No description provided for @tipRunBody.
  ///
  /// In en, this message translates to:
  /// **'Press start outdoors to track distance and pace, or log a sport by hand.'**
  String get tipRunBody;

  /// No description provided for @tipRoutinesTitle.
  ///
  /// In en, this message translates to:
  /// **'Save your workout'**
  String get tipRoutinesTitle;

  /// No description provided for @tipRoutinesBody.
  ///
  /// In en, this message translates to:
  /// **'Put your usual exercises in a routine and start it in one tap.'**
  String get tipRoutinesBody;

  /// No description provided for @tipSplitTitle.
  ///
  /// In en, this message translates to:
  /// **'Plan your week'**
  String get tipSplitTitle;

  /// No description provided for @tipSplitBody.
  ///
  /// In en, this message translates to:
  /// **'Tap any day in My week to change its muscles, cardio or sport.'**
  String get tipSplitBody;

  /// No description provided for @tipExercisesTitle.
  ///
  /// In en, this message translates to:
  /// **'Not sure how to do one?'**
  String get tipExercisesTitle;

  /// No description provided for @tipExercisesBody.
  ///
  /// In en, this message translates to:
  /// **'Open any exercise to see the steps and the muscles it works.'**
  String get tipExercisesBody;

  /// No description provided for @tipSleepTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep and mood'**
  String get tipSleepTitle;

  /// No description provided for @tipSleepBody.
  ///
  /// In en, this message translates to:
  /// **'Log last night and how you feel. After a few days you will see patterns.'**
  String get tipSleepBody;

  /// No description provided for @tipPastTitle.
  ///
  /// In en, this message translates to:
  /// **'Log any day'**
  String get tipPastTitle;

  /// No description provided for @tipPastBody.
  ///
  /// In en, this message translates to:
  /// **'Forgot something? Tap +, then Yesterday or Other day.'**
  String get tipPastBody;

  /// No description provided for @tipMoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Did a different workout?'**
  String get tipMoveTitle;

  /// No description provided for @tipMoveBody.
  ///
  /// In en, this message translates to:
  /// **'Log it, then use Move on today\'s card to keep the planned one for a free day.'**
  String get tipMoveBody;

  /// No description provided for @tipWarmTitle.
  ///
  /// In en, this message translates to:
  /// **'Warm up and cool down'**
  String get tipWarmTitle;

  /// No description provided for @tipWarmBody.
  ///
  /// In en, this message translates to:
  /// **'The buttons on today\'s card guide you through both, step by step.'**
  String get tipWarmBody;

  /// No description provided for @tipFriendsTitle.
  ///
  /// In en, this message translates to:
  /// **'Train with friends'**
  String get tipFriendsTitle;

  /// No description provided for @tipFriendsBody.
  ///
  /// In en, this message translates to:
  /// **'Add friends with a code, compare your week and cheer each other on.'**
  String get tipFriendsBody;

  /// No description provided for @tipPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Calories made for you'**
  String get tipPlanTitle;

  /// No description provided for @tipPlanBody.
  ///
  /// In en, this message translates to:
  /// **'Answer a few questions and get a daily target that fits your goal.'**
  String get tipPlanBody;

  /// No description provided for @tipNudgeTitle.
  ///
  /// In en, this message translates to:
  /// **'A nudge when you want one'**
  String get tipNudgeTitle;

  /// No description provided for @tipNudgeBody.
  ///
  /// In en, this message translates to:
  /// **'Choose how often you get a kind message. Settings, then Alerts.'**
  String get tipNudgeBody;

  /// No description provided for @tipRunPhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Photos on the run'**
  String get tipRunPhotoTitle;

  /// No description provided for @tipRunPhotoBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the camera while you record. The photos stay with that run and in your profile.'**
  String get tipRunPhotoBody;

  /// No description provided for @tipMedalsTitle.
  ///
  /// In en, this message translates to:
  /// **'60 new medals'**
  String get tipMedalsTitle;

  /// No description provided for @tipMedalsBody.
  ///
  /// In en, this message translates to:
  /// **'See which three you are closest to.'**
  String get tipMedalsBody;

  /// No description provided for @tipHealthTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect your health apps'**
  String get tipHealthTitle;

  /// No description provided for @tipHealthBody.
  ///
  /// In en, this message translates to:
  /// **'Bring in steps, sleep and workouts from Samsung Health and others. Open Run & sports to connect.'**
  String get tipHealthBody;

  /// No description provided for @tipFirstTitle.
  ///
  /// In en, this message translates to:
  /// **'New to training?'**
  String get tipFirstTitle;

  /// No description provided for @tipFirstBody.
  ///
  /// In en, this message translates to:
  /// **'Press Start and answer \"Never\". You get five easy moves without equipment.'**
  String get tipFirstBody;

  /// No description provided for @tipThaliTitle.
  ///
  /// In en, this message translates to:
  /// **'Log a whole thali at once'**
  String get tipThaliTitle;

  /// No description provided for @tipThaliBody.
  ///
  /// In en, this message translates to:
  /// **'Search a food, count pieces or katoris, then keep adding until you press Done.'**
  String get tipThaliBody;

  /// No description provided for @tipWeekTitle.
  ///
  /// In en, this message translates to:
  /// **'One page for your week'**
  String get tipWeekTitle;

  /// No description provided for @tipWeekBody.
  ///
  /// In en, this message translates to:
  /// **'My week shows what each day holds. Tap a day to change it.'**
  String get tipWeekBody;

  /// No description provided for @tipRunPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'From couch to 5 km and beyond'**
  String get tipRunPlanTitle;

  /// No description provided for @tipRunPlanBody.
  ///
  /// In en, this message translates to:
  /// **'Pick a running plan and your runs appear on Home, next to your workouts.'**
  String get tipRunPlanBody;

  /// No description provided for @tipChallengeTitle.
  ///
  /// In en, this message translates to:
  /// **'Small challenges'**
  String get tipChallengeTitle;

  /// No description provided for @tipChallengeBody.
  ///
  /// In en, this message translates to:
  /// **'Three goals a month that fit you, or make your own.'**
  String get tipChallengeBody;

  /// No description provided for @tipTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Short on time?'**
  String get tipTimeTitle;

  /// No description provided for @tipTimeBody.
  ///
  /// In en, this message translates to:
  /// **'Choose 20, 40 or 60 minutes and get a workout that fits.'**
  String get tipTimeBody;

  /// No description provided for @tipHintTitle.
  ///
  /// In en, this message translates to:
  /// **'What to lift next'**
  String get tipHintTitle;

  /// No description provided for @tipHintBody.
  ///
  /// In en, this message translates to:
  /// **'Start an exercise you did before. The app suggests the next weight and tells you why.'**
  String get tipHintBody;

  /// No description provided for @tipLighterTitle.
  ///
  /// In en, this message translates to:
  /// **'Went lighter?'**
  String get tipLighterTitle;

  /// No description provided for @tipLighterBody.
  ///
  /// In en, this message translates to:
  /// **'Lowered the weight in the middle of a set? Tap \"Went lighter\" and add it to the same set.'**
  String get tipLighterBody;

  /// No description provided for @tipSafeTitle.
  ///
  /// In en, this message translates to:
  /// **'Your data is safe'**
  String get tipSafeTitle;

  /// No description provided for @tipSafeBody.
  ///
  /// In en, this message translates to:
  /// **'The app keeps copies in the folder Documents, StrideLift. They stay when you remove the app.'**
  String get tipSafeBody;

  /// No description provided for @tipPartsTitle.
  ///
  /// In en, this message translates to:
  /// **'Which part is missing?'**
  String get tipPartsTitle;

  /// No description provided for @tipPartsBody.
  ///
  /// In en, this message translates to:
  /// **'Tap a muscle on the map to see the sets for each part of it.'**
  String get tipPartsBody;

  /// No description provided for @tipReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Look back at your progress'**
  String get tipReportsTitle;

  /// No description provided for @tipReportsBody.
  ///
  /// In en, this message translates to:
  /// **'A report comes every week and month, and after 3, 6, 9 and 12 months. All of them are here.'**
  String get tipReportsBody;

  /// No description provided for @tipSpiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Spices in one tap'**
  String get tipSpiceTitle;

  /// No description provided for @tipSpiceBody.
  ///
  /// In en, this message translates to:
  /// **'Create your own dish and tap the spices you used. Tap again for more.'**
  String get tipSpiceBody;

  /// No description provided for @tipLineTitle.
  ///
  /// In en, this message translates to:
  /// **'Type the whole meal'**
  String get tipLineTitle;

  /// No description provided for @tipLineBody.
  ///
  /// In en, this message translates to:
  /// **'Write or say \"2 roti, 1 katori dal, curd\" in the food search, check the list and log it.'**
  String get tipLineBody;

  /// No description provided for @tipScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan a pack'**
  String get tipScanTitle;

  /// No description provided for @tipScanBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the barcode button next to the food search and hold the bars in the frame.'**
  String get tipScanBody;

  /// No description provided for @tipPauseTitle.
  ///
  /// In en, this message translates to:
  /// **'Stopping at lights?'**
  String get tipPauseTitle;

  /// No description provided for @tipPauseBody.
  ///
  /// In en, this message translates to:
  /// **'The clock of a run or ride pauses by itself when you stand still. Walks can do it too.'**
  String get tipPauseBody;

  /// No description provided for @startMusclesPast.
  ///
  /// In en, this message translates to:
  /// **'What did you train?'**
  String get startMusclesPast;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fa',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'nl',
    'pl',
    'pt',
    'ru',
    'tr',
    'uk',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
