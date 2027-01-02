// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get languageName => '简体中文';

  @override
  String vsLastMonthLabel(String pct) {
    return '较上月 $pct%';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return '等级 $level · $streak';
  }

  @override
  String get save => '保存';

  @override
  String get cancel => '取消';

  @override
  String get cancelCaps => '取消';

  @override
  String get deleteCaps => '删除';

  @override
  String get done => '完成';

  @override
  String get set => '设置';

  @override
  String get home => '首页';

  @override
  String get progress => '进度';

  @override
  String get exercises => '动作库';

  @override
  String get settings => '设置';

  @override
  String get today => '今天';

  @override
  String get thisWeek => '本周';

  @override
  String get recommended => '推荐';

  @override
  String get goal => '目标';

  @override
  String get volume => '容量';

  @override
  String get setsToday => '今日组数';

  @override
  String get prs => '个人纪录';

  @override
  String get todaysFocus => '今日重点';

  @override
  String get todaysRoutine => '今日计划';

  @override
  String get startWorkout => '开始训练';

  @override
  String get routines => '训练计划';

  @override
  String get tools => '实用工具';

  @override
  String get firstSessionHint => '选择想要训练的肌群，记录你的第一次训练';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 项动作', one: '$n 项动作');
    return '$_temp0';
  }

  @override
  String get pushDay => '推力日';

  @override
  String get pullDay => '拉力日';

  @override
  String get legDay => '腿部日';

  @override
  String get pushFocus => '胸部 · 肩部 · 肱三头肌';

  @override
  String get pullFocus => '背部 · 肱二头肌 · 斜方肌';

  @override
  String get legFocus => '股四头肌 · 腘绳肌 · 臀肌';

  @override
  String get train => '训练';

  @override
  String get step1 => '第 1 步 / 共 2 步';

  @override
  String get step2 => '第 2 步 / 共 2 步';

  @override
  String get chooseFocus => '选择训练重点';

  @override
  String get buildSession => '定制本次训练';

  @override
  String get tapMuscles => '点击你想训练的肌肉部位，正面与背面。';

  @override
  String get continueBtn => '继续';

  @override
  String get nothingForFocus => '该重点部位暂无可用动作';

  @override
  String get goBackPick => '请返回并选择动作库中已有动作的肌肉部位。';

  @override
  String pickedHint(int n) {
    return '已为你推荐一组动作，点击可添加或删减这 $n 项动作。';
  }

  @override
  String get pickAnExercise => '选择动作';

  @override
  String get searchAllExercises => '搜索全部动作…';

  @override
  String get noExercisesMatch => '没有匹配的动作';

  @override
  String get createItInstead => '添加为自定义动作';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 项动作', one: '$n 项动作');
    return '开始 · $_temp0';
  }

  @override
  String get inProgress => '进行中';

  @override
  String get paused => '已暂停';

  @override
  String get last => '上次';

  @override
  String get rest => '休息';

  @override
  String get skip => '跳过';

  @override
  String get addSet => '+ 添加组';

  @override
  String get finishSession => '完成训练';

  @override
  String get setDone => '完成一组';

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
  String get nextExercise => '下一个动作';

  @override
  String get dropExerciseAction => '移除动作';

  @override
  String get restOff => '关闭';

  @override
  String get miniRest => '休息暂停与簇组休息';

  @override
  String get miniRestHint => '休息暂停或簇组之前';

  @override
  String get gymPass => '健身房通行证';

  @override
  String get gymPassEmpty => '把健身房的码存在这里，进门不用掏卡';

  @override
  String get gymPassAdd => '添加通行证';

  @override
  String get gymPassScan => '拍下这个码';

  @override
  String get gymPassScanHint => '用手机相机';

  @override
  String get gymPassPhoto => '从照片或截图';

  @override
  String get gymPassPhotoHint => '比如健身房 App 里的截图';

  @override
  String get gymPassType => '输入号码';

  @override
  String get gymPassTypeHint => '条形码：输入下方印着的号码';

  @override
  String get gymPassNotFound => '这张图里没有二维码。换一张更清晰的，或者直接输入号码。';

  @override
  String get gymPassName => '健身房名称';

  @override
  String get gymPassDefaultName => '我的健身房';

  @override
  String get gymPassCode => '号码';

  @override
  String get gymPassFormat => '码的类型';

  @override
  String get gymPassInvalid => '这个号码不符合这种码的格式';

  @override
  String get gymPassShowHint => '对准扫码器即可，亮度会自动调高。';

  @override
  String get gymPassDeleted => '通行证已删除';

  @override
  String get gymPassEdit => '编辑通行证';

  @override
  String get gymPassShow => '进门时出示';

  @override
  String get gymPassPrivate => 'Stays on your phone and in your own backups.';

  @override
  String get gymPassColor => '颜色';

  @override
  String get gymPassRescan => '重新识别';

  @override
  String get gymPassReading => '正在识别…';

  @override
  String get gymPassSettingHint => '个人资料里的健身房会员卡';

  @override
  String get gymPassMember => '会员';

  @override
  String get widgetHintActivity => '你的训练日分布图';

  @override
  String get widgetHintStats => '本周连续天数、训练量和次数';

  @override
  String get widgetHintBody => '你练过的肌肉';

  @override
  String get widgetHintToday => '一眼看清：今天练了吗？';

  @override
  String get widgetHintWeek => '本周计划，按天显示';

  @override
  String get supportHintBug => '在 GitHub 上告诉我哪里出了问题';

  @override
  String get supportHintFeature => '为应用提个想法';

  @override
  String get supportHintStar => '让更多人找到它';

  @override
  String get supportHintCoffee => '支持开发。免费且无广告';

  @override
  String get bodyweightNoteHint => '添加备注：感觉如何、在尝试什么…（可选）';

  @override
  String exerciseUnitSwitch(String unit) {
    return '此动作使用 $unit';
  }

  @override
  String get setCol => '#';

  @override
  String get repsCol => '次数';

  @override
  String weightCol(String unit) {
    return '重量 ($unit)';
  }

  @override
  String get repsTitle => '次数';

  @override
  String weightTitle(String unit) {
    return '重量 ($unit)';
  }

  @override
  String get sessionComplete => '训练已记录';

  @override
  String get finishHeadlinePr => '突破个人纪录！';

  @override
  String get finishHeadlineGoal => '达成每周目标！';

  @override
  String get finishHeadlineStreak => '打卡连胜中！';

  @override
  String get finishHeadlineDefault => '又完成了一次训练！';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(prs, locale: localeName, other: '$prs 项动作', one: '1 项动作');
    return '你在 $_temp0 中突破了个人最佳纪录，已记入历史成绩。';
  }

  @override
  String get finishBodyGoal => '你已完成了本周设定的全部训练目标。';

  @override
  String finishBodyStreak(int streak) {
    return '已连续坚持 $streak 天。最难的是坚持，而你做到了。';
  }

  @override
  String get finishBodyDefault => '训练已妥善记录。持之以恒，终见成效。';

  @override
  String get vsLastTime => '对比上次';

  @override
  String get firstTime => '首次记录';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 项新纪录', one: '$n 项新纪录');
    return '$_temp0';
  }

  @override
  String get duration => '时长';

  @override
  String get setsCaps => '组数';

  @override
  String exerciseXofY(int i, int n) {
    return '动作 $i / $n';
  }

  @override
  String get decrease => '减少';

  @override
  String get increase => '增加';

  @override
  String markSet(int n) {
    return '标记第 $n 组完成';
  }

  @override
  String get pauseWorkout => '暂停训练';

  @override
  String get resumeWorkout => '继续训练';

  @override
  String get discardTitle => '放弃本次训练？';

  @override
  String get discardBody => '本次训练已记录的组数都将丢失。';

  @override
  String get keepTraining => '继续训练';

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
  String get discard => '放弃';

  @override
  String get notifRestChannel => '组间休息计时器';

  @override
  String get notifRestChannelWhy => '在组间休息结束时提醒你';

  @override
  String get notifAlertChannel => '组间休息提示（警报）';

  @override
  String get notifAlertChannelWhy => '休息结束时弹出即时横幅提示';

  @override
  String get restOverTitle => '休息结束';

  @override
  String get restOverBody => '准备就绪，该开始下一组了！';

  @override
  String get allTimeSessions => '总训练次数';

  @override
  String get allTimeTime => '总训练时长';

  @override
  String get allTimeSets => '累计总组数';

  @override
  String get consistency => '出勤与坚持';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '已记录 $n 次训练', one: '已记录 $n 次训练');
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    return '连续坚持 $n 天';
  }

  @override
  String get bodyweight => '体重';

  @override
  String get logBodyweight => '记录体重';

  @override
  String get trackWeight => '追踪长期体重变化';

  @override
  String get muscleMap => '肌肉受训热力图';

  @override
  String get bodyMap => '身体图';

  @override
  String get days7 => '7天';

  @override
  String get days30 => '30天';

  @override
  String get days90 => '90天';

  @override
  String get days365 => '1年';

  @override
  String get daysAll => '全部';

  @override
  String get weeklyAvgTitle => '每周平均';

  @override
  String weekOfDate(String date) {
    return '$date 那周';
  }

  @override
  String weightChangeRange(String change) {
    return '这段时间 $change';
  }

  @override
  String get heatLow => '未练';

  @override
  String get heatHigh => '高容量';

  @override
  String get muscleMapEmpty => '记录训练后，受训肌群便会在此高亮亮起。';

  @override
  String get muscleSeeExercises => 'Exercises';

  @override
  String get muscleMapHint => '点击肌肉部位查看受训详情。';

  @override
  String muscleMapBehind(String names) {
    return '训练偏少部位：$names';
  }

  @override
  String ofTarget(int pct) {
    return '达标率 $pct%';
  }

  @override
  String get muscleSplit => '各部位容量占比';

  @override
  String get personalRecords => '个人纪录';

  @override
  String get strength1rm => '力量表现 · 估算 1RM';

  @override
  String get strengthEmpty => '记录同一动作 2 次以上，即可生成力量增长曲线。';

  @override
  String oneRmEst(String w) {
    return '估算 1RM：$w';
  }

  @override
  String get restDayShort => '休息日';

  @override
  String get restDay => '休息日，未记录训练。';

  @override
  String get delete => '删除';

  @override
  String get deleteEntry => '删除此条记录？';

  @override
  String deleteEntryBody(String name) {
    return '“$name” 将从该日移除，并同步从历史纪录与图表中删除。';
  }

  @override
  String get bodyweightHistory => '历史记录';

  @override
  String get exercisesCaps => '动作';

  @override
  String get timeCaps => '时间';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '动作库共有 $n 项动作', one: '动作库共有 $n 项动作');
    return '$_temp0';
  }

  @override
  String get searchExercises => '搜索动作';

  @override
  String get muscleFilter => '肌群';

  @override
  String get levelFilter => '难度';

  @override
  String get kindLabel => '类型';

  @override
  String get kindStrength => '力量';

  @override
  String get kindCalisthenics => '自重训练';

  @override
  String get kindCardio => '有氧';

  @override
  String get kindStretch => '拉伸';

  @override
  String get newExercise => '新建动作';

  @override
  String get exerciseName => '动作名称';

  @override
  String get equipmentLabel => '器械';

  @override
  String get addExercise => '添加动作';

  @override
  String get advanced => '进阶选项';

  @override
  String get demoMedia => '演示媒体';

  @override
  String get addMedia => '添加演示';

  @override
  String get mediaHint => '图片、GIF 或视频';

  @override
  String get changeMedia => '更换';

  @override
  String get videoSelected => '已选择视频';

  @override
  String get favouritesOnly => '我的收藏';

  @override
  String get noFavouritesYet => '暂无收藏';

  @override
  String get noFavouritesHint => '在动作卡片上点亮星标，即可将其收藏于此。';

  @override
  String get clearFilters => '清除筛选';

  @override
  String get quickAddAmount => '吃了多少';

  @override
  String get homeCardsTitle => '首页卡片';

  @override
  String get homeCardsHint => '开启的内容会显示在首页';

  @override
  String get homeCardFocus => '今天';

  @override
  String get homeCardSteps => '步数';

  @override
  String get homeCardWeek => '本周';

  @override
  String get homeCardRoutines => '训练计划';

  @override
  String get homeCardRecommended => '推荐';

  @override
  String get textSizeSetting => '文字大小';

  @override
  String get textSizeSmall => '小';

  @override
  String get textSizeNormal => '标准';

  @override
  String get textSizeLarge => '大';

  @override
  String get textSizeHint => '在手机文字大小的基础上调整';

  @override
  String get calmMotionSetting => '减少动画';

  @override
  String get calmMotionHint => '页面出现时不再滑入';

  @override
  String get dishArchive => '归档';

  @override
  String get dishUnarchive => '恢复';

  @override
  String get dishArchivedToast => '菜品已归档';

  @override
  String get filterShowLabel => '显示';

  @override
  String get noExercisesFound => '未找到匹配动作';

  @override
  String get noExercisesHint => '请尝试搜索其他关键词或清除筛选条件。';

  @override
  String get personalRecord => '个人纪录';

  @override
  String get history => '历史记录';

  @override
  String get noHistory => '暂无记录。开始练习此动作即可建立历史。';

  @override
  String get notes => '笔记';

  @override
  String get notePlaceholder => '发力感、器械调试、动作细节、心得…';

  @override
  String notHere(String gear, String place) {
    return '$place 暂无 $gear';
  }

  @override
  String get notHereWhy => '替换为当前场地现有的器械进行训练。';

  @override
  String get altHere => '当前场地可用动作';

  @override
  String get places => '我的训练场地';

  @override
  String get placesHint => '标记各个场地的可用器械，动作库将智能仅展示该场地支持的动作。';

  @override
  String get placeAll => '所有场地';

  @override
  String get placeNew => '新建场地';

  @override
  String get placeNamePlaceholder => '家庭、健身房、公园……';

  @override
  String get placeGearLabel => '场地现有器械';

  @override
  String placeExercises(int n) {
    return '支持 $n 个动作';
  }

  @override
  String get placeEmptyTitle => '随时随地，想练就练';

  @override
  String get placeEmptyBody => '场地即器械配置清单。挑选一个预设或创建新场地，后续可随时调整。';

  @override
  String get placeDeleteTitle => '删除场地';

  @override
  String get placeDeleteBody => '仅删除该场地配置，你的所有动作与训练记录均完整保留。';

  @override
  String get placeGym => '健身房';

  @override
  String get placeHome => '居家';

  @override
  String get placeOutdoors => '户外公园';

  @override
  String get placeFilterLabel => '场地筛选';

  @override
  String get noGearOnly => '仅自重';

  @override
  String placeActive(String name) {
    return '当前在 $name 训练';
  }

  @override
  String get journal => '备忘日志';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 条备忘', one: '1 条备忘', zero: '暂无备忘');
    return '$_temp0';
  }

  @override
  String get noteKindNote => '笔记';

  @override
  String get noteKindPlan => '计划';

  @override
  String get noteKindDone => '突破';

  @override
  String get noteKindPain => '酸痛';

  @override
  String get noteFilterAll => '全部';

  @override
  String get newNote => '新建备忘';

  @override
  String get editNote => '编辑备忘';

  @override
  String get addNote => '添加备忘';

  @override
  String get noteEmptyTitle => '暂无备忘内容';

  @override
  String get noteEmptyBody => '随手记录要领心得、下次训练计划或体感状态，支持附带照片与视频。';

  @override
  String get noteNoneForExercise => '该动作暂无备忘记录。';

  @override
  String get noteKindLabel => '类别';

  @override
  String get noteTextLabel => '内容';

  @override
  String get noteDateLabel => '日期';

  @override
  String get noteExerciseLabel => '关联动作';

  @override
  String get noteMediaLabel => '照片与视频';

  @override
  String get noteGeneral => '通用备忘（无关特定动作）';

  @override
  String get noteAttach => '添加附件';

  @override
  String get noteRemoveMedia => '移除附件';

  @override
  String get deleteNoteTitle => '删除备忘';

  @override
  String get deleteNoteBody => '该条备忘及其关联附件将被永久删除。';

  @override
  String get noteToday => '今天';

  @override
  String get noteYesterday => '昨天';

  @override
  String get noteAllNotes => '全部备忘';

  @override
  String get noteCalendar => '日历视图';

  @override
  String get noteNoneOnDay => '当日暂无备忘';

  @override
  String get noteAddOnDay => '在此日期添加备忘';

  @override
  String get notePrevMonth => '上个月';

  @override
  String get noteNextMonth => '下个月';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '本月 $n 条备忘',
      one: '本月 1 条备忘',
      zero: '本月暂无备忘',
    );
    return '$_temp0';
  }

  @override
  String get measures => '身体围度';

  @override
  String get measuresHint => '从颈围到小腿围，见证肉眼可见的身材蜕变，不仅关注杠铃重量。';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 次记录', one: '1 次记录', zero: '暂无记录');
    return '$_temp0';
  }

  @override
  String get measureNoneYet => '暂无记录';

  @override
  String get measureHistory => '历史趋势';

  @override
  String get measureNeck => '颈围';

  @override
  String get measureShoulders => '肩宽';

  @override
  String get measureChest => '胸围';

  @override
  String get measureArm => '臂围';

  @override
  String get measureForearm => '前臂围';

  @override
  String get measureWaist => '腰围';

  @override
  String get measureHips => '臀围';

  @override
  String get measureThigh => '大腿围';

  @override
  String get measureCalf => '小腿围';

  @override
  String get measureBodyfat => '体脂率';

  @override
  String get timeline => '身材相册';

  @override
  String get hidePhotos => '隐藏照片';

  @override
  String get showPhotos => '显示照片';

  @override
  String get timelineHint => '同姿态、同机位、同光线。坚持一年，震撼由心而生。';

  @override
  String get timelineEmptyTitle => '拍下第一张身材照，开启蜕变之旅';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 张照片', one: '1 张照片', zero: '暂无照片');
    return '$_temp0';
  }

  @override
  String get poseFront => '正面';

  @override
  String get poseSide => '侧面';

  @override
  String get poseBack => '背面';

  @override
  String get photoEvery => '拍照提醒';

  @override
  String photoEveryDays(int n) {
    return '每 $n 天提醒';
  }

  @override
  String get photoEveryOff => '从不提醒';

  @override
  String get timelineEvery => '分组间隔';

  @override
  String get custom => '自定';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 天后拍摄身材照', one: '明天该拍照啦');
    return '$_temp0';
  }

  @override
  String get photoDueNow => '今天到了拍照打卡日，拍一张吧';

  @override
  String get addTodayPhotos => '记录今日身材照';

  @override
  String posePhoto(String pose) {
    return '$pose身材照';
  }

  @override
  String get compare => '身材对比';

  @override
  String get compareNeedTwo => '在不同日期拍摄同一姿态的照片，即可在此左右同屏对比。';

  @override
  String dayNumber(int n) {
    return '第 $n 天';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '间隔 $n 天',
      one: '间隔 1 天',
      zero: '同一天',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => '删除该日记录';

  @override
  String get deleteDayBody => '当日拍摄的所有身材照都将被永久删除。';

  @override
  String get timelinePhotos => '身材照片';

  @override
  String get timelineBody => '肌群热力图';

  @override
  String get timelineBodyEmpty => '记录训练后，肌群热力图将在此自动点亮，无需拍照。';

  @override
  String get timelineBodyHint => '由你的真实训练组数自动绘制，无需上传任何数据。';

  @override
  String timelineWindow(String from, String to) {
    return '$from 至 $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 次训练', one: '1 次训练', zero: '暂无训练');
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => '身材打卡提醒';

  @override
  String get notifPhotoChannelWhy => '在身材照拍摄日发送提醒。';

  @override
  String get notifPhotoTitle => '该拍身材照啦';

  @override
  String notifPhotoBody(int n) {
    return '距离上次拍照已有 $n 天。保持同姿态、同光线打卡一张吧！';
  }

  @override
  String get share => '分享';

  @override
  String get sharePick => '你想分享什么？';

  @override
  String get shareStreak => '训练日历';

  @override
  String get shareBody => '训练肌群';

  @override
  String get shareCompare => '前后身材对比';

  @override
  String get shareHint => '卡片本地生成。未经允许，不会外传。';

  @override
  String get shareFailed => '卡片生成失败';

  @override
  String get shareWeekOf => '近 7 天';

  @override
  String get shareStreakLabel => '连续训练天数';

  @override
  String get shareSessionsLabel => '训练次数';

  @override
  String get shareVolumeLabel => '总负荷';

  @override
  String get restForExercise => '该动作专属间歇时间';

  @override
  String get restUsingDefault => '跟随全局默认时间';

  @override
  String get restCustom => '仅该动作自定义';

  @override
  String get setType => '组别类型';

  @override
  String get setTypeNormal => '正式组';

  @override
  String get setTypeWarmup => '热身组';

  @override
  String get setTypeDrop => '递减组';

  @override
  String get setTypeFailure => '力竭组';

  @override
  String get addWarmup => '添加热身组';

  @override
  String platesPerSide(String plates) {
    return '单边挂片: $plates';
  }

  @override
  String get howTo => '动作指南';

  @override
  String get similar => '相似动作';

  @override
  String get primaryLabel => '主导肌群';

  @override
  String get secondaryLabel => '协同肌群';

  @override
  String get none => '无';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 组', one: '$n 组');
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return '$v 容量';
  }

  @override
  String get weeklyPlan => '每周计划';

  @override
  String get yourRoutines => '我的计划';

  @override
  String get noRoutines => '暂无计划。创建一个计划并添加训练动作吧。';

  @override
  String get newRoutine => '新建计划';

  @override
  String get routineName => '计划名称';

  @override
  String get schedule => '安排日程';

  @override
  String get addFromList => '从下方列表中添加动作。';

  @override
  String get addExercises => '添加动作';

  @override
  String get deleteRoutine => '删除此计划？';

  @override
  String exercisesWithCount(int n) {
    return '动作 · $n';
  }

  @override
  String setDay(String day) {
    return '设为$day';
  }

  @override
  String get newRoutineName => '新计划';

  @override
  String get dragToReorder => '拖动带点的手柄调整顺序，这就是你的训练顺序。';

  @override
  String reorderHandle(String name) {
    return '拖动重新排序 $name';
  }

  @override
  String get removeFromRoutine => '从计划中移除';

  @override
  String get dropExercise => '移除此动作？';

  @override
  String dropExerciseBody(String name) {
    return '“$name” 将从本次训练中移除，已记录的数据不会丢失。';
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
  String get drop => '移除';

  @override
  String get resetData => '清空全部数据';

  @override
  String get resetTitle => '确定清空所有数据？';

  @override
  String get resetBody => '将清空所有训练记录、个人纪录、计划、笔记及个人资料。此操作不可逆，如有需要，请先导出备份。';

  @override
  String get resetConfirm => '清空全部数据';

  @override
  String get resetDone => '所有数据已清空';

  @override
  String get support => '支持与帮助';

  @override
  String get reportBug => '反馈 Bug';

  @override
  String get requestFeature => '功能建议';

  @override
  String get starOnGithub => '在 GitHub 上点个 Star';

  @override
  String get buyCoffee => '请作者喝杯咖啡';

  @override
  String get cantOpenLink => '无法打开该链接';

  @override
  String get theme => '外观主题';

  @override
  String get darkTheme => '深色模式';

  @override
  String get lightTheme => '浅色模式';

  @override
  String get amoledTheme => 'AMOLED 纯黑';

  @override
  String get editDuration => '训练时长';

  @override
  String get sessionName => '训练名称';

  @override
  String get nameWorkout => '起个名字';

  @override
  String get sessionNameHint => '例如：腿、推、全身';

  @override
  String get secondaryPickHint => '点选这个动作还会锻炼到的其他肌肉。';

  @override
  String get languageLabel => '语言';

  @override
  String get unitsLabel => '单位';

  @override
  String get restTimer => '组间休息计时器';

  @override
  String get alarmBlockedTitle => '通知权限未开启';

  @override
  String get alarmBlockedBody => '锁屏状态下将无法响铃提醒组间休息结束';

  @override
  String get alarmBlockedAction => '去开启';

  @override
  String get alarmSound => '提示音';

  @override
  String get alarmDefaultName => '默认声音';

  @override
  String get alarmSoundHint => '可导入自定义音频，长度不超过 15 秒';

  @override
  String get alarmChoose => '选择音频文件…';

  @override
  String get alarmPreview => '试听当前声音';

  @override
  String get alarmReset => '恢复默认声音';

  @override
  String get alarmTooLong => '音频时长不能超过 15 秒';

  @override
  String get alarmInvalid => '无法读取该音频文件';

  @override
  String alarmChanged(String name) {
    return '提示音已设置为 “$name”';
  }

  @override
  String get alarmChangedDefault => '已恢复为默认提示音';

  @override
  String get addActivityWidget => '添加今日动态微件';

  @override
  String get addStatsWidget => '添加统计概览微件';

  @override
  String get pinUnsupported => '请从手机桌面启动器的微件菜单中手动添加';

  @override
  String get background => '背景纹理';

  @override
  String get bgNone => '纯色无底纹';

  @override
  String get bgDots => '点阵';

  @override
  String get bgGrid => '网格';

  @override
  String get exportCsv => '导出训练记录 (CSV)';

  @override
  String get exportBackup => '导出完整备份 (JSON)';

  @override
  String get importBackup => '导入备份';

  @override
  String get importHint => '选择从 StrideLift 导出的 .json 备份文件。这将会覆盖你当前的数据。';

  @override
  String get import => '导入';

  @override
  String get chooseFile => '选择文件';

  @override
  String get importFromApp => '从其他应用导入';

  @override
  String get importUnknownFormat => '该文件需要日期、动作、次数和重量这几列';

  @override
  String get importZipNoWeights => '该 zip 压缩包中未包含体重数据文件';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '已导入 $n 条体重记录', one: '已导入 $n 条体重记录');
    return '$_temp0';
  }

  @override
  String get importReadFailed => '无法读取该文件';

  @override
  String get importUnitTitle => '该文件使用什么重量单位？';

  @override
  String get importUnitBody => '导入的数据中未注明重量单位。';

  @override
  String get importNothing => '没有可导入的新数据';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '已导入 $n 次训练记录', one: '已导入 $n 次训练记录');
    return '$_temp0';
  }

  @override
  String get aboutGymmane => '关于 StrideLift';

  @override
  String get yourProfile => '个人资料';

  @override
  String get autofills => '用于自动填充计算器参数';

  @override
  String get onbUnitsWhy => '用于重量、围度和距离。可随时在设置中更改。';

  @override
  String get nameLabel => '昵称';

  @override
  String get sexLabel => '生理性别';

  @override
  String get macroProtein => '蛋白质';

  @override
  String get macroCarbs => '碳水';

  @override
  String get macroFat => '脂肪';

  @override
  String get male => '男';

  @override
  String get female => '女';

  @override
  String get ageLabel => '年龄';

  @override
  String get birthDate => 'Date of birth';

  @override
  String get heightLabel => '身高';

  @override
  String get weightLabel => '体重';

  @override
  String get weeklyGoal => '每周训练目标';

  @override
  String get activityLabel => '日常活动量';

  @override
  String get addPhoto => '添加头像';

  @override
  String get removePhoto => '移除头像';

  @override
  String get takePhoto => '拍照';

  @override
  String get chooseGallery => '从相册选择';

  @override
  String get backupImported => '备份已成功导入';

  @override
  String get backupFailed => '无法读取该备份文件';

  @override
  String get nothingToExport => '暂无可导出的数据，请先记录一次训练';

  @override
  String calculatorsCount(int n) {
    return '专为训练打造的 $n 款实用计算器';
  }

  @override
  String get result => '计算结果';

  @override
  String get weightLifted => '负重量';

  @override
  String get repsPerformed => '完成次数';

  @override
  String get neck => '颈围';

  @override
  String get waist => '腰围';

  @override
  String get hip => '臀围（女性）';

  @override
  String get targetWeight => '目标重量';

  @override
  String get workingWeight => '正式组重量';

  @override
  String get activityLevel => '日常活动水平';

  @override
  String get barWeight => '杠铃杆重';

  @override
  String get perSide => '单侧配重';

  @override
  String get justTheBar => '仅空杆。';

  @override
  String perSideCount(int n) {
    return '单侧各 $n 片';
  }

  @override
  String get toolNameRm => '极限重量 (1RM)';

  @override
  String get toolNameBmi => 'BMI 指数';

  @override
  String get toolNameCal => '卡路里';

  @override
  String get toolNameBf => '体脂率';

  @override
  String get toolNamePlate => '杠铃片';

  @override
  String get toolNameWarmup => '热身组';

  @override
  String get toolTitleRm => '1RM 极限力量计算器';

  @override
  String get toolTitleBmi => 'BMI 身体质量指数计算器';

  @override
  String get toolTitleCal => '每日热量与营养素计算器';

  @override
  String get toolTitleBf => '体脂率估算器';

  @override
  String get toolTitlePlate => '杠铃片配重计算器';

  @override
  String get toolTitleWarmup => '热身组推算工具';

  @override
  String get toolHintRm => '估算单次最大重量（Epley 公式）';

  @override
  String get toolHintCal => '估算每日维持热量（TDEE）';

  @override
  String get toolHintBf => '美国海军体脂估算法';

  @override
  String get toolHintPlate => '杠铃总重量';

  @override
  String get toolHintWarmup => '目标正式组重量';

  @override
  String get toolDescRm => '估算单次最大重量';

  @override
  String get toolDescBmi => '身体质量指数';

  @override
  String get toolDescCal => '每日热量及营养素建议';

  @override
  String get toolDescBf => '体脂百分比估算';

  @override
  String get toolDescPlate => '杠铃配重片组合推算';

  @override
  String get toolDescWarmup => '热身递增组建议';

  @override
  String get bmiUnderweight => '偏瘦';

  @override
  String get bmiNormal => '正常';

  @override
  String get bmiOverweight => '超重';

  @override
  String get bmiObese => '肥胖';

  @override
  String get actSedentary => '久坐少动';

  @override
  String get actLight => '轻度活动';

  @override
  String get actActive => '高强度活动';

  @override
  String get actModerate => '中度活动';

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
  String get muscleChest => '胸肌';

  @override
  String get muscleBack => '背部';

  @override
  String get muscleLowerBack => '下背';

  @override
  String get muscleShoulders => '肩部';

  @override
  String get muscleBiceps => '肱二头肌';

  @override
  String get muscleTriceps => '肱三头肌';

  @override
  String get muscleForearm => '前臂';

  @override
  String get muscleTrapezius => '斜方肌';

  @override
  String get muscleAbdomen => '腹肌';

  @override
  String get muscleObliques => '腹外斜肌';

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
  String get muscleQuads => '股四头肌';

  @override
  String get muscleHamstrings => '腘绳肌';

  @override
  String get muscleGlutes => '臀肌';

  @override
  String get muscleCalves => '小腿';

  @override
  String get mgChest => '胸部';

  @override
  String get mgBack => '背部';

  @override
  String get mgLegs => '腿部';

  @override
  String get mgShoulders => '肩部';

  @override
  String get mgArms => '手臂';

  @override
  String get mgCore => '核心';

  @override
  String get equipBarbell => '杠铃';

  @override
  String get equipDumbbell => '哑铃';

  @override
  String get equipCable => '绳索';

  @override
  String get equipMachine => '固定器械';

  @override
  String get equipBodyweight => '自重';

  @override
  String get equipWeighted => '负重自重';

  @override
  String get equipBand => '弹力带';

  @override
  String get equipKettlebell => '壶铃';

  @override
  String get equipRings => '吊环';

  @override
  String get equipOther => '其他';

  @override
  String get diffBeginner => '初学者';

  @override
  String get diffAdvanced => '高阶';

  @override
  String get diffIntermediate => '进阶';

  @override
  String get about => '关于';

  @override
  String version(String v) {
    return '版本 $v';
  }

  @override
  String get freeForever => '永久免费';

  @override
  String get freeForeverWhy => '无订阅、无广告、无付费功能。';

  @override
  String get fullyOffline => 'Private by default';

  @override
  String get fullyOfflineWhy =>
      'No account needed. Your data stays on this phone and in your own backups. Only if you join Friends, the numbers you choose, your messages and your posts go online.';

  @override
  String get yoursToTake => '数据归你所有';

  @override
  String get yoursToTakeWhy => '随时导出为 CSV 文件，也可一键清空所有数据。';

  @override
  String get whatsInside => '功能一览';

  @override
  String exercisesInside(int n) {
    return '$n 项内置动作';
  }

  @override
  String get exercisesInsideWhy => '全部配有动作动画和分步图文指导。';

  @override
  String get calculatorsInside => '10 款实用计算器';

  @override
  String get calculatorsInsideWhy => '涵盖 1RM、杠铃片、BMI、热量、体脂率、FFMI、热身、RPE 负重以及 DOTS 和 Wilks 力量评分。';

  @override
  String get mathInside => '真实可信的数据';

  @override
  String get mathInsideWhy => '容量、纪录和打卡连胜均由你的真实训练组数如实计算，绝无虚饰。';

  @override
  String get aboutToolsTitle => 'Calculators';

  @override
  String get aboutToolsWhy => '1RM, plates, calories and more, each with its formula.';

  @override
  String get aboutContact => 'Contact and support';

  @override
  String get writeToMe => 'Write to me';

  @override
  String get streakCaps => '连续打卡';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '天', one: '天');
    return '$_temp0';
  }

  @override
  String get reset => '重置';

  @override
  String get welcomeKicker => '欢迎使用';

  @override
  String get welcomeBlurb =>
      'Lifting, running, food, sleep and mood in one place. Your data stays on your phone, and nothing costs money.';

  @override
  String get welcomeStart => '立即开始';

  @override
  String onbStep(int i, int n) {
    return '第 $i 步 / 共 $n 步';
  }

  @override
  String get onbNameTitle => '我们该如何称呼你？';

  @override
  String get onbNameHint => '你的名字或昵称';

  @override
  String get onbPhotoAdd => '添加照片';

  @override
  String get onbPhotoChange => '更换照片';

  @override
  String get onbPhotoTitle => '给你的资料配张头像';

  @override
  String get onbPhotoWhy =>
      'Optional. It stays on your phone and in your own backups. You can change it any time from your profile.';

  @override
  String get onbPhotoLater => '稍后';

  @override
  String get onbNameWhy => 'Only used to greet you. It stays on your phone and in your own backups.';

  @override
  String get onbBodyTitle => '身体基本数据';

  @override
  String get onbBodyWhy => '用于为计算器提供基础参数，可随时在“设置”中修改。';

  @override
  String get onbGoalTitle => '你计划每周训练几次？';

  @override
  String get onbGoalWhy => '用于设定每周目标环。诚实记录，量力而行。';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '每周 $n 次', one: '每周 $n 次');
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => '选择重量单位：公斤还是磅？';

  @override
  String get next => '下一步';

  @override
  String get back => '上一步';

  @override
  String get skip2 => '跳过';

  @override
  String get madeWithLoveBy => '用心制作';

  @override
  String get sourceCode => '开源代码';

  @override
  String get suggested => '推荐动作';

  @override
  String get results => '搜索结果';

  @override
  String get noMatches => '未找到匹配该关键词的动作。';

  @override
  String get tapToEdit => '点击铅笔修改记录，点击垃圾桶删除。';

  @override
  String get editEntry => '编辑记录';

  @override
  String get editEntryHint => '调整任意组的次数或负重重量。';

  @override
  String get removeSet => '删除此组';

  @override
  String get continueWorkout => '继续本次训练';

  @override
  String get continueWorkoutBody => '恢复为进行中的训练状态，已完成组保持勾选。再次完成时将覆盖保存在原训练日期。';

  @override
  String get addBodyWidget => '添加肌群桌面小组件';

  @override
  String get repsOnly => '仅记次数';

  @override
  String get repsOnlyHint => '纯自重动作，记录时无需输入重量。';

  @override
  String get eachSide => '左右各一次';

  @override
  String get eachSideHint => '计时器每侧各走一次，两侧都做完后才开始休息。';

  @override
  String get useDefaultArt => '恢复为默认动作图';

  @override
  String daysShort(int n) {
    return '${n}d';
  }

  @override
  String get focusCard => '今日重点';

  @override
  String get autoAdvance => '自动进入下一个动作';

  @override
  String get keepScreenOn => '训练时保持屏幕常亮';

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
  String get lockWorkout => '锁定屏幕';

  @override
  String get unlockWorkout => '解锁';

  @override
  String get holdToUnlock => '长按解锁';

  @override
  String get liveChannel => '进行中的训练';

  @override
  String get liveChannelWhy => '训练时显示当前动作、组数和休息倒计时';

  @override
  String liveSet(int n, int total) {
    return '第 $n/$total 组';
  }

  @override
  String get liveResting => '休息中';

  @override
  String get liveAllDone => '所有组已完成';

  @override
  String get autoAdvanceHint => '最后一组后进入下一个';

  @override
  String get placePlates => '杠铃片和杠铃杆';

  @override
  String get platesAll => '全部可用';

  @override
  String platesOwned(int n) {
    return '$n 种';
  }

  @override
  String get platePairs => '对数';

  @override
  String plateAchievable(String w) {
    return '最接近可加到：$w';
  }

  @override
  String get autoWarmup => '先做热身组';

  @override
  String get autoWarmupHint => '开始训练时自动加入热身组。';

  @override
  String get trainReminder => '训练提醒';

  @override
  String get trainReminderHint => '在你安排了计划的日子，按这个时间提醒你。';

  @override
  String get reminderExactTime => '精确时间';

  @override
  String get toastSoundSetting => '提示音';

  @override
  String get toastSoundHint => '每条提示一声轻响';

  @override
  String get notifTrainChannel => '训练提醒';

  @override
  String get notifTrainChannelWhy => '在你安排训练的日子提醒你。';

  @override
  String get notifTrainTitle => '该训练了';

  @override
  String get notifTrainBody => '你的训练计划在等你。';

  @override
  String get planIntro => '只用这份清单里的动作，帮我做一份训练计划。';

  @override
  String get planFormat => '只用 JSON 回答，格式如下：';

  @override
  String get planNothing => '该文件中的动作都不在你的动作库里';

  @override
  String get planFailed => '无法读取该训练计划文件';

  @override
  String get routineGroup => '分组';

  @override
  String get newGroup => '新建分组';

  @override
  String get noGroup => '不分组';

  @override
  String get groupNameHint => '推 / 拉 / 腿，5×5…';

  @override
  String get filters => '筛选';

  @override
  String get setsPlannedHint => '为每个动作选好组数，训练开始时就已经排好。';

  @override
  String get nextTime => '下次';

  @override
  String get nextHold => '保持重量，直到完成全部次数';

  @override
  String get bgPhoto => '你的照片';

  @override
  String get bgPhotoPick => '选择照片';

  @override
  String get bgPhotoChange => '更换照片';

  @override
  String get bgPhotoRemove => '移除照片';

  @override
  String get bgDim => '变暗程度';

  @override
  String get dimSoft => '轻';

  @override
  String get dimMedium => '中';

  @override
  String get dimStrong => '重';

  @override
  String get bgPhotoHint => '照片在最底层，会调暗以保证界面清晰。';

  @override
  String get reminderSmart => '智能';

  @override
  String get reminderFixed => '固定时间';

  @override
  String get reminderSmartHint => '按你实际训练的日子和时间提醒；当天已经练过就不再打扰。';

  @override
  String get reminderSmartEmpty => '再多记录几次训练，它就会学到你的规律。';

  @override
  String habitFocus(String day) {
    return '你在$day常练的';
  }

  @override
  String get duplicateRoutine => '复制训练计划';

  @override
  String copySuffix(String name) {
    return '$name（副本）';
  }

  @override
  String get saveAsRoutine => '保存为训练计划';

  @override
  String get savedAsRoutine => '已保存为训练计划';

  @override
  String get templates => '现成计划';

  @override
  String get templatesHint => '经典训练计划，用你自己的动作库拼成。之后都能改。';

  @override
  String templateAdded(int n) {
    return '已加入 $n 个训练计划';
  }

  @override
  String get tplFullbody => '每周三次全身训练，新手从这里开始。';

  @override
  String get tplPpl => '推、拉、腿，每周三天或六天。';

  @override
  String get tplArnold => '胸背、肩臂、腿。经典六天分化。';

  @override
  String get tplUpperlower => '上肢和下肢，每周四天。';

  @override
  String get tplStronglifts => '两个训练日，五组五次，交替进行。';

  @override
  String get tplStartingstrength => '每次都练深蹲，两个训练日交替。';

  @override
  String get tplHome => '只需要一根单杠和地板。';

  @override
  String dayCount(int n) {
    return '$n 天';
  }

  @override
  String get logRpe => '记录用力程度（RPE）';

  @override
  String get rpeHint => '10 表示一次也做不动了，8 表示还能再做两次。';

  @override
  String get superset => '超级组';

  @override
  String get supersetLink => '与下一个动作相连';

  @override
  String get supersetUnlink => '与下一个动作断开';

  @override
  String get supersetHint => '相连的动作之间不休息，直接进入下一个。';

  @override
  String get jumpSet => '跳组';

  @override
  String get jumpSetHint => '每个串联动作之后也休息，然后再做下一个。';

  @override
  String get jumpSetLink => '设为跳组';

  @override
  String get aiRoutine => '用 AI 生成计划';

  @override
  String get aiIntro =>
      'StrideLift never talks to an AI. You take your exercise list out, you paste it into whatever assistant you already use, and you bring its answer back in.';

  @override
  String aiMissing(int n) {
    return '有 $n 个名称不在你的动作库里';
  }

  @override
  String get importApps => '支持哪些 app';

  @override
  String get importOtherCsv => '任何含日期、动作、次数和重量的 CSV';

  @override
  String get importAppsHint =>
      'Your workouts are added to what you already have. Nothing is replaced, and workouts you already imported are skipped.';

  @override
  String get importAskApp => '需要其他 app？告诉我';

  @override
  String get awardFirstStepName => '第一步';

  @override
  String get awardFirstStepLine => '欢迎来到 StrideLift，这枚是送你的。';

  @override
  String get awardFirstWorkoutName => '第一次训练';

  @override
  String get awardFirstWorkoutLine => '第一次已经记录好了，最难的就是这一步。';

  @override
  String get awardFirstRoutineName => '第一个计划';

  @override
  String get awardFirstRoutineLine => '你已经有了可以回头再练的计划。';

  @override
  String get awardFirstRecordName => '第一个纪录';

  @override
  String get awardFirstRecordLine => '你刷新了某个动作的最好成绩。';

  @override
  String get awardStreak3Name => '连续三天';

  @override
  String get awardStreak3Line => '连续三天，一切都是这样开始的。';

  @override
  String get awardTonne1Name => '一吨';

  @override
  String get awardTonne1Line => '所有组加起来举起了一千公斤。';

  @override
  String get awardSets100Name => '一百组';

  @override
  String get awardSets100Line => '一组一组，练满了一百组。';

  @override
  String get awardHours10Name => '十小时';

  @override
  String get awardHours10Line => '十个小时的训练时间。';

  @override
  String get awardWorkouts50Name => '五十次训练';

  @override
  String get awardWorkouts50Line => '五十次训练已经完成。';

  @override
  String get awardHours50Name => '五十小时';

  @override
  String get awardHours50Line => '在健身房里度过了五十个小时。';

  @override
  String get awardsTitle => '勋章';

  @override
  String get yearTitle => '你的一年';

  @override
  String get yearBestMonth => '最佳月份';

  @override
  String get yearMonths => '月';

  @override
  String get awardSpinHint => '拖动勋章即可旋转';

  @override
  String get awardUnlocked => '解锁新成就';

  @override
  String get medalNotYet => 'Not yet';

  @override
  String medalNotYetOf(String name) {
    return '$name, not yet';
  }

  @override
  String get awardNice => '太棒了！';

  @override
  String get awardSaveImage => '保存图片';

  @override
  String get awardSaved => '已保存到相册';

  @override
  String get awardStreak7Name => '七天';

  @override
  String get awardStreak7Line => '整整一周，一天都没落下。';

  @override
  String get awardStreak30Name => '三十天';

  @override
  String get awardStreak30Line => '连续一个月，已经成为习惯。';

  @override
  String get awardWorkouts100Name => '一百次训练';

  @override
  String get awardWorkouts100Line => '完整记录了一百次训练。';

  @override
  String get awardTonnes100Name => '一百吨';

  @override
  String get awardTonnes100Line => '你举起的总重量达到 100,000 公斤。';

  @override
  String get awardSets1000Name => '一千组';

  @override
  String get awardSets1000Line => '一组一组，累积到一千组。';

  @override
  String get profile => '个人资料';

  @override
  String get editProfile => '编辑资料';

  @override
  String get pickBadge => '徽章';

  @override
  String get statWorkouts => '训练次数';

  @override
  String get statTrained => '训练时长';

  @override
  String get statSets => '组数';

  @override
  String get statLifted => '总重量';

  @override
  String get statStreak => '连续';

  @override
  String get statDays => '天';

  @override
  String get unitHours => '小时';

  @override
  String get unitTonnes => 'tonnes';

  @override
  String get unitDays => '天';

  @override
  String get snapshots => '照片';

  @override
  String get snapNow => '拍一张';

  @override
  String get addCover => '添加封面';

  @override
  String get addTodayWidget => '今天是否完成';

  @override
  String get photosCard => '你的照片';

  @override
  String get handleLabel => '用户名';

  @override
  String get setupTitle => '填好这些，页面其余部分会自动补全';

  @override
  String get setupHint => '这里的每个数字都来自你的记录，不会发送到任何地方。';

  @override
  String get setupWorkout => '记录第一次训练';

  @override
  String get setupWeight => '记下你的体重';

  @override
  String get setupMeasures => '量一下围度';

  @override
  String get setupPhoto => '拍第一张进度照片';

  @override
  String get progressTitle => '进度';

  @override
  String get tileVolume30 => '容量 · 30天';

  @override
  String get tileAddWeight => '记一下';

  @override
  String get heatToneTitle => '热力图颜色';

  @override
  String get heatToneHint => '只改变网格和人体的配色。';

  @override
  String get thisWeekTitle => '本周';

  @override
  String get momentsEmptyTitle => '这里还什么都没有';

  @override
  String get deletePhotoTitle => '删除这张照片？';

  @override
  String get deletePhotoBody => '删除后无法恢复。';

  @override
  String get awardsEarned => '已获得';

  @override
  String get awardsLocked => '未解锁';

  @override
  String get awardStreak100Name => '一百天';

  @override
  String get awardWorkouts10Name => '十次训练';

  @override
  String get awardWorkouts10Line => '最初的十次最难，也最关键。';

  @override
  String get awardWorkouts365Name => '三百六十五';

  @override
  String get awardWorkouts365Line => '一年中每一天都有一次训练，一次次记录下来。';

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
  String get awardTonnes10Name => '十吨';

  @override
  String get awardTonnes10Line => '一万公斤已经从你手中经过。';

  @override
  String get awardHours100Name => '一百小时';

  @override
  String get awardHours100Line => '杠铃之下的一百个小时。';

  @override
  String awardWonOn(String date) {
    return '$date 获得';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {'gold': '金色', 'blue': '蓝色', 'green': '绿色', 'other': '徽章'});
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return '自 $date';
  }

  @override
  String levelShort(int n) {
    return '等级 $n';
  }

  @override
  String levelToNext(int n, int next) {
    return '再练 $n 次升到 $next 级';
  }

  @override
  String heightCm(int n) {
    return '$n 厘米';
  }

  @override
  String heatToneName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'ember': '炭橙',
      'green': '绿色',
      'blue': '蓝色',
      'mono': '灰色',
      'other': '颜色',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$n 组';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return '本周 $n/$goal';
  }

  @override
  String momentCount(int n) {
    return '$n 张照片';
  }

  @override
  String photosSelected(int n) {
    return '已选 $n 张';
  }

  @override
  String deletePhotosTitle(int n) {
    return '删除 $n 张照片？';
  }

  @override
  String get momentsEmptyHint => '拍下健身房、白板、杠铃的配重……任何你想记住的东西。照片只留在手机里，只有你能看到。';

  @override
  String get awardStreak100Line => '连续一百天。这已经不是靠动力，而是你本来的样子。';

  @override
  String get coverLabel => '封面';

  @override
  String get removeCover => '移除封面';

  @override
  String get startTitle => '开始训练';

  @override
  String get logTitle => '记录训练';

  @override
  String get logHint => '没有计时器，只要填上你做过的内容。';

  @override
  String get orStartFrom => '或者从这里开始';

  @override
  String get pickExercisesOption => '挑选动作';

  @override
  String get chooseFocusOption => '选择训练重点';

  @override
  String get plannedRoutine => '已安排';

  @override
  String get logWorkoutAction => '记录一次训练';

  @override
  String get logging => '记录中';

  @override
  String get placesLabel => '我的场所';

  @override
  String get undo => '撤销';

  @override
  String get deleteSet => '删除这一组';

  @override
  String get setDeleted => '已删除这一组';

  @override
  String get removeWarmup => '移除热身';

  @override
  String get addWeightAction => '添加负重';

  @override
  String get workoutOverview => '本次训练';

  @override
  String get allExercisesShort => '全部';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total 组';
  }

  @override
  String get nowLabel => '当前';

  @override
  String get deleteWorkout => '删除训练';

  @override
  String get deleteWorkoutBody => '这次训练及其所有组都会从记录中删除。';

  @override
  String get themeAuto => '自动';

  @override
  String get themeAutoHint => '跟随系统';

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
  String get demoSizeTitle => '训练时的动作演示';

  @override
  String get demoLarge => '大';

  @override
  String get demoSmall => '小';

  @override
  String get demoOff => '隐藏';

  @override
  String get demoLoopTitle => '演示动画';

  @override
  String get demoLoopAlways => '循环';

  @override
  String get demoLoopShort => '10 秒';

  @override
  String get demoLoopHint => '播放约 10 秒后停在起始姿势。点按演示可再次观看。';

  @override
  String get alarmStyleTitle => '休息结束时';

  @override
  String get alarmStyleLoud => '始终响铃';

  @override
  String get alarmStyleQuiet => '跟随静音模式';

  @override
  String get alarmStyleVibrate => '仅振动';

  @override
  String get alarmStyleHint => '“始终响铃”使用闹钟音量，静音时也会响。“跟随静音模式”使用通知音量，手机静音时只振动。';

  @override
  String get suggestedPicks => '为你推荐';

  @override
  String get moreOptions => '更多选择';

  @override
  String get suggestInWorkouts => '在快速训练中推荐';

  @override
  String get suggestInWorkoutsHint => '关闭后不会出现在为你挑选的动作里，但仍可手动添加。';

  @override
  String get onbPlaceTitle => '你在哪里训练？';

  @override
  String get onbPlaceWhy => '选出你训练的所有地点。我们只推荐你在每个地点能做的动作。';

  @override
  String get onbPlaceGear => '那里有哪些器材？';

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
    return '距离（$unit）';
  }

  @override
  String get timeCol => '时间';

  @override
  String get timePerSideCol => '时间/每侧';

  @override
  String get timeMinutesTitle => '时间（分钟）';

  @override
  String get timeSecondsTitle => '时间（秒）';

  @override
  String distanceTitle(String unit) {
    return '距离（$unit）';
  }

  @override
  String get holdLabel => '坚持';

  @override
  String get stopLabel => '停止';

  @override
  String startHold(String time) {
    return '开始 · $time';
  }

  @override
  String get exerciseTypeLabel => '记录方式';

  @override
  String get typeReps => '次数和重量';

  @override
  String get typeTime => '时间';

  @override
  String get typeCardio => '距离和时间';

  @override
  String get exerciseTypeHint => '跑步、游泳等有氧记录距离和时间；平板支撑等静态动作只记录时间。';

  @override
  String get howToLabel => '动作要领（可选）';

  @override
  String get howToHint => '每行一个步骤';

  @override
  String get editExercise => '编辑动作';

  @override
  String get saveChanges => '保存修改';

  @override
  String get noStepsYet => '还没有步骤。写下你自己的做法，方便以后回顾。';

  @override
  String get addSteps => '写下步骤';

  @override
  String get setTypeRestPause => '休息暂停';

  @override
  String get setTypeNormalInfo => '普通组，计入训练量和个人纪录。';

  @override
  String get setTypeWarmupInfo => '用于热身的轻重量组，不计入训练量和个人纪录。';

  @override
  String get setTypeDropInfo => '一组结束后立刻降低重量，不休息继续做。';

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
  String get setTypeFailureInfo => '做到无法再以标准动作完成一次为止。记录实际完成的次数。';

  @override
  String get setTypeRestPauseInfo => '一组后休息 10 到 20 秒，再挤出几次。';

  @override
  String get planFormatNotes =>
      '动作名称请完全按照列表书写。\"sets\"、\"reps\"、\"weight\"（按给定单位）、\"rest\"（秒）和 \"days\" 都是可选的。\"superset\": true 表示与下一个动作组成超级组。多周计划请像第二个示例那样放在 \"weeks\" 里。';

  @override
  String get planSets => '规划每组';

  @override
  String get planSetsHint => '设置每组的类型、次数和重量。重量留“自动”则沿用你上次的训练。';

  @override
  String get planHintReps => '选择每组的类型和次数。“自动”会从上次训练开始。';

  @override
  String get planHintTime => '选择每组的类型和时长。“自动”会从上次训练开始。';

  @override
  String get planHintTimeWeight => '选择每组的类型、时长和重量。“自动”会从上次训练开始。';

  @override
  String get planHintCardio => '选择每组的距离和时长。“自动”会从上次训练开始。';

  @override
  String get timeOnly => '仅计时';

  @override
  String get autoValue => '自动';

  @override
  String get clearPlan => '清除计划';

  @override
  String get shareRoutine => '分享训练计划';

  @override
  String get shareWeek => '分享我的一周';

  @override
  String get shareWeekHint => '你所有的训练计划，以及各自安排在哪天。';

  @override
  String shareMessage(String name) {
    return '$name，用 StrideLift 打开这个文件即可添加。';
  }

  @override
  String get importRoutines => '导入训练计划';

  @override
  String get importPasteHint => '在这里粘贴训练计划：StrideLift 分享的内容、AI 的回答、JSON 或 CSV 都可以。';

  @override
  String get pasteAction => '粘贴';

  @override
  String routineCount(int n) {
    return '$n 个训练计划';
  }

  @override
  String get useTheirSchedule => '同时采用它的每周安排';

  @override
  String get useTheirScheduleHint => '它包含的日子会替换你在那些天的安排。';

  @override
  String get addToMyRoutines => '添加到我的计划';

  @override
  String routinesAdded(int n) {
    return '已添加 $n 个训练计划';
  }

  @override
  String get nothingToImport => '这里没有 StrideLift 能导入的内容';

  @override
  String get aiStepCopy => '复制请求。它包含你的动作列表和 StrideLift 能读取的格式。';

  @override
  String get aiStepAsk => '把它粘贴到任意 AI 里，说出你的需求：每周几天、目标、几周。';

  @override
  String get aiStepPaste => '把它的回答粘贴在下面并导入，无需创建文件。';

  @override
  String get copyForAi => '复制给 AI';

  @override
  String get copiedDone => '已复制';

  @override
  String get aiPasteHint => '在这里粘贴 AI 的回答';

  @override
  String get importAction => '导入';

  @override
  String get showFormat => '查看格式';

  @override
  String get shareAsFile => '以文件分享';

  @override
  String get recoveryTab => '恢复';

  @override
  String recoveryOverall(int pct) {
    return '身体已恢复 $pct%';
  }

  @override
  String get recoveryAllFresh => '全部恢复了，今天练什么都可以。';

  @override
  String recoveryStill(String muscles) {
    return '仍在恢复：$muscles';
  }

  @override
  String get recoveryTired => '疲劳';

  @override
  String get recoveryFresh => '充沛';

  @override
  String get recoveryHint => '点一块肌肉查看它的恢复程度。越近的训练组影响越大，越吃力的组（按 RPE）影响更大。';

  @override
  String recoveryPct(int pct) {
    return '已恢复 $pct%';
  }

  @override
  String readyInHours(int h) {
    return '约 $h 小时后恢复';
  }

  @override
  String get tplAbcd => '四天：胸+三头、背+二头、腿、肩+腹。';

  @override
  String get tplAbcde => '五天，每天一个部位：胸、背、腿、肩、手臂。';

  @override
  String get elapsedCaps => '已用时';

  @override
  String get tapToChange => '点按更改';

  @override
  String get swipeToSkipHint => '将计时器向一侧滑动即可跳过休息。';

  @override
  String get screenLocked => '屏幕已锁定';

  @override
  String get lockedHint => '长按顶部的指纹图标即可解锁';

  @override
  String get liveDoneSet => '完成这一组';

  @override
  String get liveSkipRest => '跳过休息';

  @override
  String get livePause => '暂停';

  @override
  String get liveResume => '继续';

  @override
  String get liveNext => '下一个';

  @override
  String liveUpNext(String name) {
    return '下一个：$name';
  }

  @override
  String get stickerOpen => '分享到照片上';

  @override
  String get stickerNoPhoto => '不用照片';

  @override
  String get stickerWorkout => '训练';

  @override
  String get stickerStreak => '连续';

  @override
  String get stickerDate => '日期';

  @override
  String get stickerHint => '拖动来移动，双指缩放或旋转';

  @override
  String get stickerSaved => '已保存到相册';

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
  String get stickerWeek => '本周';

  @override
  String get getReady => '准备';

  @override
  String sideOfTwo(String n) {
    return '第 $n/2 侧';
  }

  @override
  String get switchSides => '换另一侧';

  @override
  String get stickerGallery => '相册';

  @override
  String get stickerCamera => '相机';

  @override
  String get shareIntroTitle => '分享这个计划';

  @override
  String get shareIntroBody => '发给你的伴侣、朋友或家人。他们会收到一个小文件，用 StrideLift 打开，一点就能加入，组数和重量都在。';

  @override
  String get removedFromRoutine => '已从计划中移除';

  @override
  String get radarTitle => '最近 30 天';

  @override
  String get radarHint => '看看哪些部位需要多练';

  @override
  String get radarEmpty => '练几天就能看到你的均衡情况';

  @override
  String get radarBalanced => '目前很均衡';

  @override
  String radarFocus(String list) {
    return '需要多练：$list';
  }

  @override
  String get countdownReady => '准备';

  @override
  String get countdownSkip => '点一下立即开始';

  @override
  String get countdownSetting => '开始前倒计时';

  @override
  String get effortSetting => '记录每组强度';

  @override
  String get effortHint => 'RPE：10 表示一次都做不动了，8 表示还能再做两次。RIR 表示还剩几次。记录后，估算 1RM 会使用 RPE 表。';

  @override
  String get rirHint => '0 表示一次都做不动了，2 表示还能再做两次。';

  @override
  String get addWeekWidget => '添加本周小组件';

  @override
  String get gamificationSetting => '勋章和等级';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 次', one: '$n 次');
    return '$_temp0';
  }

  @override
  String get prBestSet => '最佳一组';

  @override
  String get weekStartSetting => '每周开始于';

  @override
  String get streakByGoalSetting => 'Streak by weekly goal';

  @override
  String get stepOutOfWorkout => '暂停并离开';

  @override
  String get saveToRoutine => '将更改保存到训练计划';

  @override
  String get routineUpdated => '训练计划已更新';

  @override
  String saveChangesTitle(String name) {
    return '将更改保存到$name？';
  }

  @override
  String get saveChangesBody => '下次开始时，训练计划会包含这些更改。';

  @override
  String get routineOrderChanged => '新的动作顺序';

  @override
  String get mineOnly => '我创建的';

  @override
  String createNamed(String name) {
    return '没有？创建“$name”';
  }

  @override
  String get orStartWith => '或者从这里开始';

  @override
  String get warmupFocus => '热身';

  @override
  String get warmupFocusHint => '有无器械都能做的灵活性与激活';

  @override
  String get cardioFocus => '有氧';

  @override
  String get cardioPickHint => 'Tap what you want to do today, one or more.';

  @override
  String get cardioFocusHint => '跑步、骑行、划船或跳绳，按距离和时间记录';

  @override
  String get homeRecommended => '首页推荐';

  @override
  String get homeRoutines => '首页的计划';

  @override
  String get homeRoutinesHint => '最近练过的在前';

  @override
  String get homeWeekStats => '首页的本周';

  @override
  String get homeWeekStatsHint => '本周的训练量、组数和纪录';

  @override
  String get stepsSetting => '来自 Health Connect 的步数';

  @override
  String get stepsSettingHint => '首页显示今日步数';

  @override
  String get stepsToday => '今日步数';

  @override
  String stepsOfGoal(String goal) {
    return '/ $goal';
  }

  @override
  String stepsTodayCount(String count) {
    return '今天 $count 步';
  }

  @override
  String get stepsGoal => '每日步数目标';

  @override
  String get stepsNoAccess => '无法读取步数';

  @override
  String get stepsGrant => '点按以在 Health Connect 中允许';

  @override
  String get stepsInfoRead => '只读取步数。不读取其他任何内容，也不会写入 Health Connect。';

  @override
  String get stepsInfoLocal => 'Your steps stay on your phone and in your own backups.';

  @override
  String get stepsInfoOff => '可随时在设置或 Health Connect 中关闭。';

  @override
  String get stepsManage => '管理权限';

  @override
  String get routineDoneToday => '今天已完成 · 干得好';

  @override
  String get trainAgain => '再练一次';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 天前', one: '昨天完成', zero: '今天完成');
    return '$_temp0';
  }

  @override
  String get archivedFilter => '已归档';

  @override
  String get archiveExercise => '归档动作';

  @override
  String get restoreExercise => '恢复';

  @override
  String get archivedToast => '动作已归档';

  @override
  String get archivedToastHint => '可在 动作 › 已归档 中找到';

  @override
  String get archivedBanner => '已归档：不会出现在列表和推荐中，训练记录会保留。';

  @override
  String get videoMarksHint => '在某一步暂停并点图钉，下次可直接跳到这里。';

  @override
  String get videoMarkHere => '把这一步标记在这里';

  @override
  String get sectionGeneral => '通用';

  @override
  String get sectionTraining => '训练';

  @override
  String get sectionAlerts => '提醒与闹钟';

  @override
  String get sectionHome => '首页';

  @override
  String get sectionWidgets => '小组件';

  @override
  String get sectionData => '数据与备份';

  @override
  String get multiPlanSetting => '一天多个训练计划';

  @override
  String get multiPlanHint => '点选这一天的每个计划，按添加顺序进行。';

  @override
  String routineOfDay(int n, int total) {
    return '今天第 $n/$total 个';
  }

  @override
  String get nextToday => '今天的下一个';

  @override
  String get planAboutMe => '关于我：';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex，$age 岁，身高 $height，体重 $weight。';
  }

  @override
  String planDays(int n) {
    return '我想每周训练 $n 天。';
  }

  @override
  String get planNoHistory => '还没有训练记录：请把我当作新手，训练量和重量要保守。';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '最近 30 天训练了 $n 次。',
      one: '最近 30 天训练了 1 次。',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => '最近的最佳组';

  @override
  String get planAskFirst => '如果你不知道我的目标（力量、增肌、减脂或一般体能）或每次能练多久，请先用一条简短消息问我。知道后只用 JSON 回答。';

  @override
  String get backToTop => '回到顶部';

  @override
  String get deleteExerciseTitle => '删除这个动作？';

  @override
  String deleteExerciseBody(String name) {
    return '“$name”将从动作库和训练计划中移除，之前的训练记录会保留。';
  }

  @override
  String get exportForStravaHint => '请在浏览器中打开 strava.com/upload/select 上传（Strava 应用无法导入文件），会显示为带组数的力量训练。';

  @override
  String get manualStartTime => '开始时间';

  @override
  String get manualDuration => '时长';

  @override
  String get manualDurationUnset => '添加时长';

  @override
  String get stravaRow => '导出到 Strava（测试版）';

  @override
  String get stravaBeta => '测试版';

  @override
  String get stravaIntro =>
      '选择一次训练导出到 Strava。你会得到一个 .fit 文件：在浏览器中打开 strava.com/upload/select 上传，会显示为带组数的力量训练。';

  @override
  String shareTo(String app) {
    return 'Share to $app';
  }

  @override
  String get shareMore => 'More';

  @override
  String get shareFeed => 'My feed';

  @override
  String get stravaEmpty => '还没有可导出的训练。';

  @override
  String get tapToPause => '点按暂停';

  @override
  String get holdPausedHint => '已暂停 · 点按继续';

  @override
  String get finishHoldNow => '现在完成这组';

  @override
  String get barWeightExercise => '杠铃杆或滑车重量';

  @override
  String get barWeightHint => '杠铃片计算器会用到';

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
  String get barWeightCustom => '自定义 · 点按重置';

  @override
  String get groupRename => '重命名分组';

  @override
  String get groupUngroup => '取消分组,保留计划';

  @override
  String get groupDeleteAll => '删除分组及其计划';

  @override
  String groupDeleteTitle(String name) {
    return '删除“$name”?';
  }

  @override
  String groupDeleteBody(String count) {
    return '将删除$count。训练记录会保留。';
  }

  @override
  String get tplRr => 'r/bodyweightfitness 的经典计划:每周三天全身训练。变轻松了就进阶到下一级。';

  @override
  String get levelUpKicker => '下一步';

  @override
  String levelUpBody(int reps, String name) {
    return '$name 连续两次训练完成 3×$reps。准备好进阶了吗?';
  }

  @override
  String levelUpSwap(String routine) {
    return '在$routine中替换';
  }

  @override
  String get levelUpSee => '看看怎么做';

  @override
  String get levelUpLater => '以后再说';

  @override
  String get levelUpStay => '继续做这个';

  @override
  String levelUpSwapped(String name, String routine) {
    return '$name 已加入$routine';
  }

  @override
  String get levelUpStayed => '不再为这个动作提示进阶';

  @override
  String get levelHintsSetting => '提示下一步进阶';

  @override
  String get heatmapLabelsSetting => '在活动图上显示星期和月份';

  @override
  String get rmPercent => '百分比';

  @override
  String rmAtPercent(String pct) {
    return '最大重量的 $pct';
  }

  @override
  String get copyWorkout => '复制为文本';

  @override
  String get goalSet => '设定目标';

  @override
  String get goalTargetReps => '目标次数';

  @override
  String goalToGo(String value) {
    return '还差 $value';
  }

  @override
  String get goalReached => '目标达成';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '还剩 $n 天');
    return '$_temp0';
  }

  @override
  String get goalOverdue => '已过期限';

  @override
  String get goalDeadline => '截止日期';

  @override
  String get goalNoDeadline => '无截止日期';

  @override
  String get goalRemove => '删除目标';

  @override
  String get exerciseNameMissing => '请输入名称';

  @override
  String get aliasesLabel => '别名（可选）';

  @override
  String get aliasesHint => '其他叫法，用逗号分隔';

  @override
  String alsoCalled(String names) {
    return '又称：$names';
  }

  @override
  String get addToRoutine => '加入计划';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '已在 $n 个计划中', zero: '还没加入任何计划');
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => '已在其中';

  @override
  String get restInRoutine => '本计划中的休息';

  @override
  String get restInRoutineHint => '与动作设置相同';

  @override
  String get restInRoutineReset => '仅此处 · 点按恢复';

  @override
  String get swapExercise => '更换动作';

  @override
  String get swapShort => '更换';

  @override
  String swapHint(String name) {
    return '今天用它代替$name。结束时可以保留到计划中。';
  }

  @override
  String get swapKeepsDone => '已完成的组会保留，新动作接着做剩下的。';

  @override
  String swapSameMuscle(String muscle) {
    return '同一肌群 · $muscle';
  }

  @override
  String get swapDoneBefore => '做过';

  @override
  String get multiPlanSettingHint => '同一天安排多个计划';

  @override
  String get levelHintsHint => '推荐更难的版本';

  @override
  String get focusCardHint => '今天的计划，显示在首页顶部';

  @override
  String get gamificationHint => '奖牌、等级和庆祝';

  @override
  String get exerciseSettings => '此动作的设置';

  @override
  String get exerciseSettingsHint => '休息、渐进、热身等';

  @override
  String get appIcon => '应用图标';

  @override
  String get appIconHint => 'StrideLift 在主屏幕上的样子';

  @override
  String get appIconColors => '颜色';

  @override
  String get appIconDesigns => '设计';

  @override
  String get appIconNote => '主屏幕可能需要几秒钟才会显示变化。';

  @override
  String get appIconDefault => '原版';

  @override
  String get appIconLight => '浅色';

  @override
  String get appIconSand => '沙色';

  @override
  String get appIconGraphite => '石墨';

  @override
  String get appIconSage => '鼠尾草';

  @override
  String get appIconNight => '夜色';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => '奖牌';

  @override
  String get appIconGlass => '玻璃';

  @override
  String get appIconStopwatch => '秒表';

  @override
  String get appIconMarble => '大理石';

  @override
  String get nfcRow => 'NFC 贴纸';

  @override
  String get nfcRowHint => '手机靠近即可查看今天的训练';

  @override
  String get nfcTitle => 'NFC 贴纸';

  @override
  String get nfcSubtitle => '一张贴纸管一整周';

  @override
  String get nfcPoint1 => '今天的训练，马上就绪';

  @override
  String get nfcPoint1Body => '把手机靠近，今天的训练计划就会连同动作一起打开。准备好了再开始。';

  @override
  String get nfcPoint2 => '休息日会告诉你';

  @override
  String get nfcPoint2Body => '如果今天是休息日你会看到，想练也照样可以练。';

  @override
  String get nfcPoint3 => '只需写入一次';

  @override
  String get nfcPoint3Body => '随时修改计划：贴纸总会打开当天安排的内容。';

  @override
  String get nfcUse => '使用贴纸';

  @override
  String get nfcUseHint => '关闭时，靠近贴纸不会有任何反应';

  @override
  String get nfcWrite => '写入贴纸';

  @override
  String get nfcOn => '开启';

  @override
  String get nfcOff => '关闭';

  @override
  String get todayRestBody => '休息也是计划的一部分。肌肉在你恢复时生长。';

  @override
  String get todayNotNow => '以后再说';

  @override
  String get nfcWaitTitle => '把贴纸靠近手机';

  @override
  String get nfcWaitBody => '贴在手机背面靠近摄像头的位置，直到手机振动。';

  @override
  String get nfcTip => '任何 NTAG213、215 或 216 贴纸都可以。它们最常见，价格也很便宜。';

  @override
  String get nfcDoneTitle => '贴纸已就绪';

  @override
  String get nfcDoneBody => '贴在你到达时能看到的地方：健身包、水瓶或储物柜。';

  @override
  String get nfcOffTitle => 'NFC 已关闭';

  @override
  String get nfcOffBody => '请在手机设置中打开 NFC 以写入贴纸。';

  @override
  String get nfcOpenSettings => '打开设置';

  @override
  String get nfcFailTitle => '无法写入';

  @override
  String get nfcErrLocked => '这张贴纸已锁定，无法写入。';

  @override
  String get nfcErrSmall => '这张贴纸放不下。请使用 NTAG213 或更大的贴纸。';

  @override
  String get nfcErrLost => '贴纸在完成前移动了。请保持不动再试一次。';

  @override
  String get nfcErrUnsupported => '不支持这张贴纸。请使用 NTAG213、215 或 216。';

  @override
  String get nfcRetry => '再试一次';

  @override
  String get raceTitle => '与上次训练相比';

  @override
  String raceSince(String date) {
    return '与 $date 相比';
  }

  @override
  String get raceAhead => '你领先了';

  @override
  String get raceBehind => '还在追赶';

  @override
  String get raceEven => '不相上下';

  @override
  String get raceToday => '今天';

  @override
  String get raceThen => '当时';

  @override
  String get raceHint => '只比较相同的组：如果你做了 2 组，就和那天的前 2 组比较。';

  @override
  String get placeActiveNow => '你在这里';

  @override
  String get placeTapToUse => '点按在这里训练';

  @override
  String get intervalDays => '天';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target 天';
  }

  @override
  String get toolNameRpe => '按 RPE 算重量';

  @override
  String get toolTitleRpe => '按 RPE 算重量';

  @override
  String get toolDescRpe => '想要的强度该用多重';

  @override
  String get toolNameDots => '力量水平';

  @override
  String get toolTitleDots => '力量水平（DOTS）';

  @override
  String get toolDescDots => '相对体重的力量';

  @override
  String rpeResultHint(int reps, String rpe) {
    return '$reps 次 · RPE $rpe';
  }

  @override
  String get rpeYourSet => '刚做完的一组';

  @override
  String get rpeGoal => '你想做的';

  @override
  String rpeOneRmLine(String value) {
    return '预估 1RM：$value';
  }

  @override
  String get rpeExplain => 'RPE 10 表示一次也做不了了；8 表示还剩两次。';

  @override
  String get dotsBestLifts => '你的最佳成绩';

  @override
  String get dotsSquat => '深蹲';

  @override
  String get dotsBench => '卧推';

  @override
  String get dotsDeadlift => '硬拉';

  @override
  String dotsTotalLine(String value) {
    return '总计：$value';
  }

  @override
  String get dotsExplain => '不论体重，都能和任何人比较力量。用你的单次最佳成绩或预估 1RM。';

  @override
  String get dotsLevel0 => '新手';

  @override
  String get dotsLevel1 => '中级';

  @override
  String get dotsLevel2 => '高级';

  @override
  String get dotsLevel3 => '很高级';

  @override
  String get dotsLevel4 => '精英';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Wilks 系数';

  @override
  String get toolDescWilks => '力量举的经典评分';

  @override
  String get wilksExplain => '力量举的经典公式。2020 年被 DOTS 取代，但很多比赛和排名仍在使用。';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => '去脂体重指数';

  @override
  String get toolDescFfmi => '相对身高的肌肉量';

  @override
  String get ffmiBodyFat => '体脂率';

  @override
  String ffmiLeanLine(String value) {
    return '去脂体重：$value';
  }

  @override
  String get ffmiExplain => '类似 BMI，但不算脂肪：只计算去脂体重，并按身高校正，让高个子和矮个子能公平比较。';

  @override
  String get ffmiLevel0 => '低于平均';

  @override
  String get ffmiLevel1 => '平均';

  @override
  String get ffmiLevel2 => '高于平均';

  @override
  String get ffmiLevel3 => '优秀';

  @override
  String get ffmiLevel4 => '卓越';

  @override
  String get rpeEffortLabel => '强度（RPE）';

  @override
  String get restRowHint => '组间休息，动作没有单独设置时使用';

  @override
  String get effortRowHint => '每组记录 RPE 或 RIR';

  @override
  String get countdownHint => '第一组前 3、2、1 倒数';

  @override
  String get keepScreenOnHint => '训练时屏幕保持常亮';

  @override
  String get librePodsHrmSetting => 'Control AirPods heart rate with LibrePods';

  @override
  String get librePodsHrmHint =>
      'Starts heart rate on your AirPods Pro 3 with the workout, shows it live and stops it at the end';

  @override
  String get librePodsHrmMissing => 'LibrePods isn\'t installed, so this does nothing yet';

  @override
  String get demoSizeRowHint => '训练时显示的动作图';

  @override
  String get demoLoopRowHint => '动画循环还是停止';

  @override
  String get trainReminderRowHint => '训练日提醒你';

  @override
  String get alarmSoundRowHint => '休息结束时的声音';

  @override
  String get alarmStyleRowHint => '静音模式下是否响铃';

  @override
  String get recommendedRowHint => '首页推荐的动作';

  @override
  String get weightStepSetting => '重量步长';

  @override
  String get weightStepHint => '− 和 + 按钮每次增减的量';

  @override
  String get prBestWorkout => '最佳训练';

  @override
  String get mergeExercise => '合并';

  @override
  String mergeExerciseInto(String name) {
    return '将 $name 合并到…';
  }

  @override
  String get mergeExerciseTitle => '合并动作？';

  @override
  String mergeExerciseBody(String from, String to) {
    return '「$from」的全部记录将转到「$to」。「$from」仍保留在你的动作库中。此操作无法撤销。';
  }

  @override
  String get mergedToast => '记录已合并';

  @override
  String get nutrition => '饮食';

  @override
  String get nutritionHomeEmpty => '饮水、蛋白质和热量';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · 蛋白质 $protein 克';
  }

  @override
  String get nutritionToday => '今天';

  @override
  String get nutritionYesterday => '昨天';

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
  String get nutritionGoals => '每日目标';

  @override
  String get kcalLabel => '热量';

  @override
  String get kcalOver => '超出';

  @override
  String get waterLabel => '饮水';

  @override
  String get waterDone => '已达成目标';

  @override
  String get waterCustom => '其他量';

  @override
  String get glassSize => '杯子容量';

  @override
  String get supplementsLabel => '补剂';

  @override
  String get suppDoctor => 'From my doctor, such as iron';

  @override
  String get supplementsEmpty => '点一下添加，或点 + 添加自己的。';

  @override
  String get supplementsOwn => 'If you take something regularly, you can add it here.';

  @override
  String get addSupplement => '新补剂';

  @override
  String get supplementNameHint => '肌酸、维生素 D…';

  @override
  String removeSupplementTitle(String name) {
    return '删除$name？';
  }

  @override
  String get removeSupplementBody => '标记过的日子也会一起删除。';

  @override
  String get suppCreatine => '肌酸';

  @override
  String get suppVitaminD => '维生素 D';

  @override
  String get suppOmega3 => 'Omega-3';

  @override
  String get suppMagnesium => '镁';

  @override
  String get suppMultivitamin => '复合维生素';

  @override
  String get suppCaffeine => '咖啡因';

  @override
  String get myFoods => '我的食物';

  @override
  String get newFood => '新食物';

  @override
  String get editFood => '编辑食物';

  @override
  String get foodNameHint => '蛋白粉、燕麦、面包…';

  @override
  String get servingLabel => '份量';

  @override
  String get servingHint => '1 勺 · 30 克';

  @override
  String get perServing => '每份';

  @override
  String get servingsLabel => '份';

  @override
  String get foodPhotoHint => '纯色背景下会变成贴纸。';

  @override
  String get cutoutWorking => '正在抠图…';

  @override
  String get cutoutTry => '抠图';

  @override
  String get cutoutKeep => '整张照片';

  @override
  String deleteFoodTitle(String name) {
    return '删除$name？';
  }

  @override
  String get deleteFoodBody => '它会从你的食物中移除，已记录的内容保留。';

  @override
  String get mealBreakfast => '早餐';

  @override
  String get mealLunch => '午餐';

  @override
  String get mealDinner => '晚餐';

  @override
  String get mealSnacks => '加餐';

  @override
  String get nothingLogged => '还没有记录。';

  @override
  String addToMeal(String meal) {
    return '添加到$meal';
  }

  @override
  String get quickAdd => '快速添加';

  @override
  String get quickAddHint => '只记数字，不保存食物。';

  @override
  String get quickAddName => '吃了什么？（可选）';

  @override
  String get logFood => '添加';

  @override
  String loggedToast(String meal) {
    return '已添加到$meal';
  }

  @override
  String get entryRemoved => '已删除';

  @override
  String get goalsFromProfile => '按我的资料计算';

  @override
  String get goalsFromPlan => 'Use the numbers of My plan';

  @override
  String get goalsFromProfileHint => '热量来自你的资料，每公斤体重 1.8 克蛋白质和 35 毫升水。';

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
  String get kcalEaten => '已吃';

  @override
  String get kcalRemaining => '剩余';

  @override
  String waterTapHint(String amount) {
    return '点杯子：+ $amount';
  }

  @override
  String get shakeEmpty => '点一下选择你的奶昔';

  @override
  String shakeTapHint(String name) {
    return '点一下：+ $name';
  }

  @override
  String get shakePick => '你的奶昔';

  @override
  String get shakePickHint => '点杯子即可一次记录。';

  @override
  String get proteinLetter => '蛋';

  @override
  String get carbsLetter => '碳';

  @override
  String get fatLetter => '脂';

  @override
  String get addBurnedLabel => '加上消耗的热量';

  @override
  String get addBurnedHint => '消耗的热量按训练时长和体重估算。';

  @override
  String get amountLabel => '数量';

  @override
  String amountIn(String unit) {
    return '数量（$unit）';
  }

  @override
  String get bodyweightLabel => '体重';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已复制 $count 种食物');
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => '已记录的内容保持不变。';

  @override
  String get fiberLabel => '膳食纤维';

  @override
  String get sugarLabel => '糖';

  @override
  String get sodiumLabel => '钠';

  @override
  String get foodDatabase => '食物库';

  @override
  String get kcalBurned => '消耗';

  @override
  String get mealOptions => '餐次选项';

  @override
  String get moreNutrients => '膳食纤维、糖和钠';

  @override
  String ofGoal(String goal, String unit) {
    return '/ $goal $unit';
  }

  @override
  String per100(String unit) {
    return '每 100 $unit';
  }

  @override
  String get perServingShort => '每份';

  @override
  String get foodCategory => '分类';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 个');
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 片');
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 勺');
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 汤匙');
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 茶匙');
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 杯');
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 杯');
    return '$_temp0';
  }

  @override
  String get recentFoods => '最近';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 种食物');
    return '$_temp0';
  }

  @override
  String get renameLabel => '重命名';

  @override
  String get repeatFrom => '从这里复用';

  @override
  String get repeatNone => '其他日子这一餐还没有记录。';

  @override
  String get restDayGoals => '休息日使用不同目标';

  @override
  String get trainingDays => '训练日';

  @override
  String get restDays => '休息日';

  @override
  String get trainingDay => '训练日';

  @override
  String get saveAsMeal => '保存为一餐';

  @override
  String get savedMealNameHint => '例如：常吃的早餐';

  @override
  String get savedMealToast => '已保存';

  @override
  String get savedMeals => '已保存的餐';

  @override
  String get searchFoodsHint => '搜索食物';

  @override
  String get searchFoodsEmpty => '在 500 多种带图片的食物中搜索，或创建你自己的。';

  @override
  String searchFoodsNone(String query) {
    return '没有找到“$query”。把它创建成你的食物吧。';
  }

  @override
  String get servingWeight => '克';

  @override
  String get weekAverage => '本周';

  @override
  String get weekAvgEnergy => '日均';

  @override
  String get weekAvgProtein => '每日蛋白质';

  @override
  String get weekEnergyOnTarget => '热量达标';

  @override
  String get weekProteinOnTarget => '蛋白质达标';

  @override
  String weekProteinAvg(int grams) {
    return '每天蛋白质 $grams 克';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$days 天中 $met 天达标';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已记录 $count 天');
    return '$_temp0';
  }

  @override
  String get weekNoData => '还没有记录';

  @override
  String get weekOnTargetHint => '达标：热量在目标 ±10% 以内，且蛋白质至少达到 90%。';

  @override
  String get weightGoalLabel => '目标体重';

  @override
  String weightGoalTitle(String unit) {
    return '目标体重（$unit）';
  }

  @override
  String weightGoalLine(String weight) {
    return '目标 $weight';
  }

  @override
  String get weightGoalNone => '长按设置目标';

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
  String get weightGoalReached => '已达成目标';

  @override
  String weightToLose(String weight) {
    return '还需减 $weight';
  }

  @override
  String weightToGain(String weight) {
    return '还需增 $weight';
  }

  @override
  String get aminoHis => '组氨酸';

  @override
  String get aminoIle => '异亮氨酸';

  @override
  String get aminoLeu => '亮氨酸';

  @override
  String get aminoLys => '赖氨酸';

  @override
  String get aminoSaa => '蛋氨酸';

  @override
  String get aminoAaa => '苯丙氨酸';

  @override
  String get aminoThr => '苏氨酸';

  @override
  String get aminoTrp => '色氨酸';

  @override
  String get aminoVal => '缬氨酸';

  @override
  String get animalProtein => '动物蛋白';

  @override
  String get proteinQuality => '蛋白质质量';

  @override
  String get qualityComplete => '完全';

  @override
  String get qualityAlmost => '接近完全';

  @override
  String get qualityIncomplete => '不完全';

  @override
  String get qualityNoData => '暂无数据';

  @override
  String get qualityNoDataHint => '记录食物库中的食物即可查看氨基酸。';

  @override
  String get qualityAllCovered => '九种必需氨基酸都已满足。';

  @override
  String qualityLimiting(String amino) {
    return '缺少$amino。搭配富含它的食物吧。';
  }

  @override
  String qualityCoverage(int pct) {
    return '基于你 $pct% 的蛋白质计算：自己创建的食物没有氨基酸数据。';
  }

  @override
  String get fatTypes => '脂肪类型';

  @override
  String get fatSaturated => '饱和';

  @override
  String get fatMono => '单不饱和';

  @override
  String get fatPoly => '多不饱和';

  @override
  String satLimitLine(String grams, int limit) {
    return '饱和脂肪 $grams 克，上限 $limit 克（热量的 10%）';
  }

  @override
  String get sugarSodium => '糖和钠';

  @override
  String get shakeCard => '蛋白奶昔';

  @override
  String get mealOther => '餐';

  @override
  String get mealAdd => '添加一餐';

  @override
  String get mealAddHint => '例如：训练前';

  @override
  String get mealsOfDay => '一天的餐次';

  @override
  String get mealsHint => '想建几餐都行。删除一餐后，它的记录会移到上一餐。';

  @override
  String get trackersTitle => '自定义';

  @override
  String get trackersHint => '只保留你想追踪的内容。';

  @override
  String get trackersDaily => '当日概览';

  @override
  String get trackersDetail => '详细';

  @override
  String get trackersCards => '卡片';

  @override
  String get prepTitle => '备餐';

  @override
  String get prepNewShort => '新备餐';

  @override
  String get prepNew => '新备餐';

  @override
  String get prepEdit => '编辑备餐';

  @override
  String get prepHint => '整锅记录一次，然后一点点吃。';

  @override
  String get prepEmpty => '做了好几天的量？记录一次，之后只需说吃了剩下的多少。';

  @override
  String get prepNameHint => '例如：鸡肉饭';

  @override
  String get prepDefaultName => '备餐';

  @override
  String get prepIngredients => '食材';

  @override
  String get prepAddIngredient => '添加食材';

  @override
  String get prepCookedWeight => '熟重';

  @override
  String prepCookedHint(String grams) {
    return '做好后连锅称重更准确。留空则用生重总和（$grams 克）。';
  }

  @override
  String get prepNeedWeight => '请填写熟重：有些食材没有克数。';

  @override
  String prepLeftOf(String left, String total) {
    return '剩 $left，共 $total';
  }

  @override
  String get prepOfWhatsLeft => '剩余的 %';

  @override
  String get prepAll => '全部';

  @override
  String prepLogAmount(String grams) {
    return '记录 $grams';
  }

  @override
  String get prepWeighLeft => '称一下剩余';

  @override
  String get prepFinished => '这份备餐已吃完。';

  @override
  String get approxValues => '约值';

  @override
  String get editValues => '编辑数值';

  @override
  String get editValuesHint => '只修改这一条记录。若要以后都更正，请在“我的食物”中编辑。';

  @override
  String get editLibraryHint => '将以相同照片保存为你的食物';

  @override
  String per100Line(String energy, String unit) {
    return '每 100 $unit $energy';
  }

  @override
  String get rawLabel => '生';

  @override
  String get cookedLabel => '熟';

  @override
  String get rawHint => '烹饪前重量';

  @override
  String cookedHint(String factor) {
    return '烹饪后重量（生重 ×$factor）';
  }

  @override
  String get servingsUnit => '份';

  @override
  String logAmount(String energy) {
    return '记录 · $energy';
  }

  @override
  String get catFruit => '水果';

  @override
  String get catVeg => '蔬菜';

  @override
  String get catMeat => '肉类';

  @override
  String get catFish => '鱼类';

  @override
  String get catEgg => '蛋类';

  @override
  String get catDairy => '乳制品';

  @override
  String get catGrain => '谷物';

  @override
  String get catBakery => '面包';

  @override
  String get catLegume => '豆类';

  @override
  String get catNut => '坚果';

  @override
  String get catOil => '油';

  @override
  String get catPantry => '干货';

  @override
  String get catDrink => '饮品';

  @override
  String get catSauce => '酱料';

  @override
  String get catSpice => '香料';

  @override
  String get searchFoodsPrompt => '你吃了什么？';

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
  String get shelfEmpty => '搜索食物或给你的食物拍照：最常记录的会出现在这里。';

  @override
  String get repeatEntry => '再记一次';

  @override
  String get notifSuppChannel => '补剂';

  @override
  String get notifSuppChannelWhy => '每日服用补剂提醒';

  @override
  String get energySplit => '热量来源';

  @override
  String get typicalServing => '常见份量';

  @override
  String cookedYieldLine(String factor) {
    return '重量为生重的 $factor 倍';
  }

  @override
  String get readyDishes => '菜品';

  @override
  String weightLastLine(String weight) {
    return '上次称重 $weight';
  }

  @override
  String get proteinAnimalShort => '动物性';

  @override
  String get proteinPlantShort => '植物性';

  @override
  String kcalFromMacros(String value) {
    return '这些宏量营养素约合 $value';
  }

  @override
  String get useValue => '使用';

  @override
  String get suppRowHint => '点按打勾 · 长按查看详情';

  @override
  String get suppPhoto => '照片';

  @override
  String get suppDose => '剂量';

  @override
  String get suppDoseHint => '5 g、2 粒胶囊…';

  @override
  String get suppRemind => '提醒我';

  @override
  String mealPlanDefault(int n) {
    return '计划 $n';
  }

  @override
  String get mealPlansTitle => '饮食计划';

  @override
  String get mealPlanNew => '新计划';

  @override
  String fromPlan(String name) {
    return '来自 $name';
  }

  @override
  String get logPlan => '记录';

  @override
  String get planFromDay => '复制这一天';

  @override
  String get planNewHint => '像安排训练计划一样安排每一天，然后一键记录整顿饭。';

  @override
  String get planLogDay => '记录空着的餐次';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '已记录 $n 种食物');
    return '$_temp0';
  }

  @override
  String get planNoPlan => '无计划';

  @override
  String get planWeekHint => '点按某一天来为它安排计划。';

  @override
  String get planDuplicate => '复制';

  @override
  String planDeleteTitle(String name) {
    return '删除 $name？';
  }

  @override
  String get planDeleteBody => '你的训练安排都会保留，只删除这份保存的周计划。';

  @override
  String get sectionBeta => '测试版';

  @override
  String get nutritionBeta => '饮食';

  @override
  String get nutritionBetaHint => '餐食、饮水和补剂';

  @override
  String get nutritionAboutTitle => '关于饮食';

  @override
  String get nutritionAboutSub => '它是什么，以及它永远不会是什么。';

  @override
  String get nutritionAboutWhatTitle => '训练的一部分';

  @override
  String get nutritionAboutWhat =>
      '一种在训练旁边记录饮食、饮水、蛋白质和补剂的简单方式。StrideLift 首先是一款健身房应用：饮食功能是为了让你把一切放在一个地方，而不是取代专门的饮食应用。';

  @override
  String get nutritionAboutScanTitle => '没有扫码，永远不会有';

  @override
  String get nutritionAboutScan =>
      '扫一下条形码就自动填好所有信息会很方便。但这需要联网和一个庞大的在线食物数据库，你吃的东西会进入别人的服务器。这些数据会显示你什么时候吃、吃什么、如何照顾自己的身体，可能被用于广告或落入大公司手中。所以没有扫码功能，以后也不会有。';

  @override
  String get nutritionAboutLocalTitle => '一切都在你的手机上';

  @override
  String get nutritionAboutLocal =>
      'Hundreds of foods come inside the app, many with photos. You can add your own and change their values. What you log stays on your phone and in your own backups.';

  @override
  String get nutritionAboutBetaTitle => '仍是测试版';

  @override
  String get nutritionAboutIdeasTitle => 'Ideas and suggestions';

  @override
  String get nutritionAboutBeta =>
      '如果缺少什么，请在 GitHub 上提出。只是别要扫码或更大的食物数据库：除了隐私问题，这还会让应用变得重得多。不需要饮食功能？在设置中关闭即可，你的数据会保留。';

  @override
  String get nutritionAboutSuggest => '提个建议';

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
  String get nutritionAboutOk => '知道了';

  @override
  String get planShare => '分享';

  @override
  String get planImport => '导入计划';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '已导入 $n 个计划');
    return '$_temp0';
  }

  @override
  String get planImportNone => '这个文件里没有饮食计划。';

  @override
  String get planMoveUp => '上移';

  @override
  String get planMoveDown => '下移';

  @override
  String get cutoutEdit => '修整抠图';

  @override
  String get cutoutEditHint => '拖动来擦除或恢复。点按某个区域可整块去掉或恢复。双指缩放。';

  @override
  String get cutoutErase => '擦除';

  @override
  String get cutoutRestore => '恢复';

  @override
  String get cutoutReset => '恢复自动';

  @override
  String get cutoutByHand => '手动抠图';

  @override
  String notifSuppTitleFor(String names) {
    return '该吃了：$names';
  }

  @override
  String get notifSuppTap => '吃完后在 StrideLift 里打勾。';

  @override
  String get suppNoneToday => '今天没有要吃的。';

  @override
  String get suppOtherDays => '其他日子';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '每 $n 天', one: '每天');
    return '$_temp0';
  }

  @override
  String get suppDaily => '每天';

  @override
  String suppFromDate(String date) {
    return '从 $date 起';
  }

  @override
  String suppUntilDate(String date) {
    return '到 $date 为止';
  }

  @override
  String get suppSomeDays => '部分日子';

  @override
  String get suppEveryShort => '每 X 天';

  @override
  String get suppWhen => '时间';

  @override
  String get suppEveryLead => '每';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '天');
    return '$_temp0';
  }

  @override
  String get suppStarts => '开始';

  @override
  String get suppEnds => '结束';

  @override
  String get suppTomorrow => '明天';

  @override
  String get suppPickDate => '选择日期';

  @override
  String get suppNever => '从不';

  @override
  String get suppOneWeek => '1 周后';

  @override
  String get suppOneMonth => '1 个月后';

  @override
  String get planPickHint => '为这一天选个计划，或新建一个。';

  @override
  String planSetForDay(String day) {
    return '已为$day设定计划';
  }

  @override
  String get planSaved => '计划已保存';

  @override
  String get planDiscardTitle => '放弃更改？';

  @override
  String get planDiscardBody => '你做的更改不会保存。';

  @override
  String get planDiscard => '放弃';

  @override
  String get planEdit => '编辑计划';

  @override
  String get planNameHint => '夏天、旅行…';

  @override
  String get planDaysQuestion => '哪几天？';

  @override
  String get planDaysHint => '这些天它会出现在饮食里，一键就能记录。';

  @override
  String get planDaysNone => '至少选一天，否则它不会出现在任何地方。';

  @override
  String get planNothingToLog => '这些餐次已经记录过了';

  @override
  String get planSave => '保存计划';

  @override
  String get planToday => '今天的计划';

  @override
  String get planLogRest => '记录其余的';

  @override
  String get dishNew => '创建我的菜品';

  @override
  String get dishNewHint => '选好食材和分量，保存后一键记录。';

  @override
  String get dishEdit => '编辑菜品';

  @override
  String get dishNameHint => '例如：妈妈做的扁豆';

  @override
  String get dishIngredients => '食材';

  @override
  String get dishEmptyHint => '按你平时吃的分量，添加里面的东西。';

  @override
  String get dishSave => '保存菜品';

  @override
  String get dishNeedsName => '给它起个名字';

  @override
  String get dishNeedsItems => '至少添加一种食材';

  @override
  String get suppHistory => '最近 14 天';

  @override
  String suppTakenOf(int n, int total) {
    return '已吃 $n/$total';
  }

  @override
  String get suppNoReminder => '不提醒';

  @override
  String get suppMarkTaken => '标记为已吃';

  @override
  String get suppUnmark => '取消标记';

  @override
  String get suppEdit => '编辑';

  @override
  String get mealMoveTo => '移到';

  @override
  String get mealClear => '清空这一餐';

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
  String get mealCleared => '这一餐已清空';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已移动 $count 种食物');
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => '重复一整天';

  @override
  String createFoodNamed(String name) {
    return '创建“$name”';
  }

  @override
  String get entryDay => '日期';

  @override
  String get movedToDay => '已移动';

  @override
  String get favFoodsHint => '点按食物上的 ☆';

  @override
  String get favFoodsEmpty => '点按任意食物上的星标，就能把它留在这里，随手可用。';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 餐');
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty => '从餐次的 ••• 菜单保存，或者自己做一道菜品。';

  @override
  String get sugarLimitLabel => '糖上限';

  @override
  String get sodiumLimitLabel => '钠上限';

  @override
  String get waterOptions => '饮水选项';

  @override
  String get waterNone => '还没有记录饮水。';

  @override
  String get waterDailyGoal => '每日饮水';

  @override
  String get trackersScreen => '屏幕';

  @override
  String get vesselMotion => '晃动的水和摇摇杯';

  @override
  String get vesselMotionHint => '如果屏幕感觉卡顿就关掉：杯子照样会满，只是不再晃动。';

  @override
  String get planFixedWeek => '固定每周';

  @override
  String get planRotation => '轮换';

  @override
  String get rotationTitle => '轮换';

  @override
  String get rotationHint => '不论星期几，下一次就是上次之后的那个。';

  @override
  String get rotationEmpty => '按你要做的顺序添加计划：A、B、C…';

  @override
  String rotationProgress(int done, int total) {
    return '本轮已完成 $done/$total';
  }

  @override
  String get rotationNext => '下一个';

  @override
  String get rotationAdd => '添加计划';

  @override
  String get rotationPickHint => '按点选的顺序加入。';

  @override
  String get rotationSkip => '跳到下一个';

  @override
  String get rotationRestart => '开始新一轮';

  @override
  String get rotationMakeNext => '设为下一个';

  @override
  String get rotationRemove => '移出轮换';

  @override
  String rotationPlace(int n, int total) {
    return '轮换第 $n/$total 个';
  }

  @override
  String get moveToDay => '改到另一天';

  @override
  String get moveToDayHint => '仅此一次；每周计划不变。';

  @override
  String get movedToast => '训练已改期';

  @override
  String get backToPlan => '恢复每周计划';

  @override
  String get tomorrow => '明天';

  @override
  String get untrainedTab => '未练';

  @override
  String get untrainedRecent => '最近';

  @override
  String get untrainedLong => '很久前';

  @override
  String untrainedWaiting(String list) {
    return '最久没练：$list';
  }

  @override
  String get untrainedAllRecent => '本周每块肌肉都练到了，不错。';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 天前', one: '昨天练过', zero: '今天练过');
    return '$_temp0';
  }

  @override
  String get neverTrained => '还没练过';

  @override
  String get layoutSetting => '训练视图';

  @override
  String get layoutCards => '卡片';

  @override
  String get layoutList => '列表';

  @override
  String get layoutHint => '卡片一次显示一个动作；列表把整次训练按组放在一个屏幕上。';

  @override
  String get layoutRowHint => '一次一个动作，或整次训练列表';

  @override
  String get previousCol => '上次';

  @override
  String get usePrevious => '沿用上次的数值';

  @override
  String get skipShort => '跳过';

  @override
  String get moveUp => '上移';

  @override
  String get moveDown => '下移';

  @override
  String get widgetNutritionOff => '在 设置 › 测试版 中打开饮食，才能使用这个小组件。';

  @override
  String get widgetNutritionOffHome => 'Turn on Nutrition in Settings › Home to use this widget.';

  @override
  String get widgetPickShake => '选择你的奶昔';

  @override
  String get heatRangeSetting => '活动日历';

  @override
  String get heatRangeWeeks => '12 周';

  @override
  String get heatRangeYear => '12 个月';

  @override
  String get heatRangeHint => '12 个月显示一整年。左右滑动可一直回看到你的第一次训练。';

  @override
  String get pdfPlan => '计划导出为 PDF';

  @override
  String get pdfPlanHint => '一页清爽的周计划和所有训练，可直接打印或发送。';

  @override
  String get pdfExport => '导出为 PDF';

  @override
  String get pdfFooter => 'Free and open source';

  @override
  String get shakeTag => '这是奶昔';

  @override
  String get shakeTagHint => '会出现在“你的奶昔”里';

  @override
  String get shakeNone => '给你的奶昔做上标记，这里就只显示它们。';

  @override
  String get shakeMarkLabel => '标记为奶昔';

  @override
  String get shakeNew => '新奶昔';

  @override
  String get shakeUntag => '不是奶昔';

  @override
  String get pdfKicker => '训练计划';

  @override
  String get pdfStatDays => '天 / 周';

  @override
  String get pdfStatMinutes => '分钟 / 次';

  @override
  String pdfMinutes(int n) {
    return '约 $n 分钟';
  }

  @override
  String get workoutNotesTitle => '动作备注';

  @override
  String get workoutNoteEvery => '每次';

  @override
  String get workoutNoteNext => '下一次';

  @override
  String get workoutNoteEveryHint => '每次做这个动作都会显示，适合记座椅或滑轮的设置。';

  @override
  String get workoutNoteNextHint => '只在下一次显示，之后自动消失。';

  @override
  String workoutNoteFromLast(String date) {
    return '上次留下 · $date';
  }

  @override
  String get workoutNoteHint => '座椅第 2 孔，滑轮 19…';

  @override
  String get notePinWorkout => '训练时显示';

  @override
  String get assistedSetting => '助力器械';

  @override
  String get assistedSettingHint => '配重在帮你，所以越少越好：纪录和建议会往下走。';

  @override
  String get assistedRecordHint => '最少助力';

  @override
  String get trainAgainLabel => '还没练？再提醒一次';

  @override
  String get trainAgainOff => '不用';

  @override
  String trainAgainAfter(int n) {
    return '+$n 小时';
  }

  @override
  String get trainAgainHint => '只提醒一次，且仅在当天还没记录训练时。';

  @override
  String get notifTrainAgainBody => '今天还来得及练。';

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
    return '减轻：连续 $n 次没做满次数';
  }

  @override
  String get historyTitle => '历史';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 次训练');
    return '$_temp0';
  }

  @override
  String get historyEmpty => '本月没有训练';

  @override
  String get historyEmptyHint => '左右滑动或点箭头查看其他月份。';

  @override
  String historyMore(int n) {
    return '另外 $n 个';
  }

  @override
  String get stopwatch => '秒表';

  @override
  String get proteinSource => '蛋白质来源';

  @override
  String get proteinMixedShort => '混合';

  @override
  String get kcalActive => '活动';

  @override
  String get kcalEstimated => '估算';

  @override
  String get kcalYours => '你的数值';

  @override
  String kcalTotalRest(String value) {
    return '合计 $value，含静息消耗';
  }

  @override
  String get inclineLabel => '坡度';

  @override
  String get kcalUseOwn => '使用我的数值';

  @override
  String get kcalBackToEstimate => '恢复估算';

  @override
  String get kcalNeedsData => '填写距离和时间即可估算热量';

  @override
  String get kcalHowEstimated => '根据距离、时间、坡度和体重估算（ACSM 公式）。';

  @override
  String get kcalOwnTitle => '活动热量';

  @override
  String get planMine => '我的计划';

  @override
  String get planNew => '新计划';

  @override
  String get planSaveWeek => '保存本周';

  @override
  String get planSaveWeekHint => '把当前一周保存为可随时切回的计划';

  @override
  String get planEmptyWeek => '从空白的一周开始';

  @override
  String get planEmptyWeekHint => '当前一周会保存为计划';

  @override
  String get planName => '计划名称';

  @override
  String get planRename => '重命名';

  @override
  String get planDelete => '删除计划';

  @override
  String get plansHint => '对本周的修改会保存到所选计划';

  @override
  String get progression => '渐进方式';

  @override
  String get progManual => '手动';

  @override
  String get progManualHint => '不给建议：每次重量由你决定。';

  @override
  String get progLinear => '线性';

  @override
  String get progLinearHint => '完成所有次数就加重。';

  @override
  String get progDouble => '双重渐进';

  @override
  String get progDoubleHint => '先把次数加到区间上限，再加重量。';

  @override
  String get progVolume => '次数、组数和重量';

  @override
  String get progVolumeHint => '先加次数到上限，再加一组，最后加重量。';

  @override
  String get progAmrap => '最后一组做到力竭';

  @override
  String get progAmrapHint => '最后一组：能做多少做多少。达到目标两倍就加两档。';

  @override
  String get progStep => '加重幅度';

  @override
  String get progRange => '次数区间';

  @override
  String get progSets => '组数';

  @override
  String get progDeload => '失败几次后减重';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 次', one: '1 次');
    return '$_temp0';
  }

  @override
  String get progDeloadPct => '减重幅度';

  @override
  String get progApply => '自动填好下次训练';

  @override
  String get progApplyHint => '关闭时只作为建议显示。';

  @override
  String get nextMoreReps => '同样重量，多做一次';

  @override
  String get nextAddSet => '多一组';

  @override
  String get nextAmrap => '最后一组：能做多少做多少';

  @override
  String leftAfterKcal(String kcal) {
    return '还剩 $kcal';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return '还剩 $kcal 和 $grams g 蛋白质';
  }

  @override
  String leftAfterOver(String kcal) {
    return '超出目标 $kcal';
  }

  @override
  String perDayUnit(String unit) {
    return '每天 $unit';
  }

  @override
  String get byZone => '按部位';

  @override
  String get importAlreadyHave => '你已经有这些计划了，可以作为副本再次添加。';

  @override
  String get importAsCopy => '添加为副本';

  @override
  String get routineExerciseNote => '训练计划备注';

  @override
  String get importRoutineNotes => '添加缺少的训练计划备注';

  @override
  String get routineNotesAdded => '已添加训练计划备注';

  @override
  String get importOwned => '已拥有';

  @override
  String get setDuplicated => '已复制这一组';

  @override
  String get setTypeCluster => '簇组';

  @override
  String get setTypeClusterInfo => '把一组拆成几个小段，中间休息 15–30 秒。记录总次数。';

  @override
  String timesBodyweight(String value) {
    return '体重的 $value 倍';
  }

  @override
  String get archiveRoutine => '归档训练计划';

  @override
  String get routineArchived => '已归档训练计划';

  @override
  String get archivedRoutines => '已归档';

  @override
  String get autoBackup => '自动备份';

  @override
  String get autoBackupHint => '把全部数据打包成 ZIP 保存到你选的文件夹。用 Nextcloud、Syncthing 等同步应用同步这个文件夹，就能在手机之外留一份副本。';

  @override
  String get autoBackupFolder => '选择文件夹';

  @override
  String get autoBackupNoFolder => '尚未选择文件夹';

  @override
  String get autoBackupOff => '关闭';

  @override
  String get autoBackupWorkout => '每次训练后';

  @override
  String get autoBackupDaily => '每天一次';

  @override
  String get autoBackupWeekly => '每周一次';

  @override
  String get autoBackupOnLeave => '离开应用时';

  @override
  String get autoBackupKeep => '保留份数';

  @override
  String get autoBackupNow => '立即备份';

  @override
  String autoBackupLast(String when) {
    return '上次备份 $when';
  }

  @override
  String get autoBackupNever => '还没有备份';

  @override
  String get autoBackupLost => '上次备份没能保存，请重新选择文件夹。';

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
  String get autoBackupSaved => '备份已保存';

  @override
  String get prepPortions => '份数';

  @override
  String get rotationAddRest => '添加休息日';

  @override
  String get rotationRestHint => '第二天会自动跳过';

  @override
  String get rotationRestToday => '今天';

  @override
  String get rotationSkipRest => '跳过这个休息日';

  @override
  String rotationRestUpNext(String name) {
    return '接下来：$name';
  }

  @override
  String get trainAnyway => '照样训练';

  @override
  String get healthTitle => '健康';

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
  String get healthSetting => '健康数据';

  @override
  String get healthSettingHint => '在进度中显示 Health Connect 数据';

  @override
  String get healthPickTitle => '健康数据';

  @override
  String get healthPickHint =>
      'Pick what to bring from Health Connect. Android asks once for each one. It\'s only read. It stays on your phone and in your own backups.';

  @override
  String get healthGroupHeart => '心脏';

  @override
  String get healthGroupVitals => '生命体征';

  @override
  String get healthGroupActivity => '活动';

  @override
  String get healthRestingHr => '静息心率';

  @override
  String get healthHeartRate => '平均心率';

  @override
  String get healthHrv => '心率变异性';

  @override
  String get healthSpo2 => '血氧';

  @override
  String get healthRespiration => '呼吸频率';

  @override
  String get healthBloodPressure => '血压';

  @override
  String get healthTemperature => '体温';

  @override
  String get healthSleep => '睡眠';

  @override
  String get healthDistance => '距离';

  @override
  String get healthFloors => '爬楼层数';

  @override
  String get healthElevation => '累计爬升';

  @override
  String get healthActiveKcal => '活动热量';

  @override
  String get healthNoData => '暂无数据';

  @override
  String get healthReadFailed => '无法读取';

  @override
  String get healthAllow => '点按以允许';

  @override
  String get healthLast7 => '最近 7 天';

  @override
  String get healthAvg30 => '30 天平均';

  @override
  String get healthLow => '最低';

  @override
  String get healthHigh => '最高';

  @override
  String get healthFrom => '来自 Health Connect · 最近 30 天';

  @override
  String get healthBpm => '次/分';

  @override
  String get healthBreaths => '次/分';

  @override
  String get weekTab => '本周';

  @override
  String get muscleSetsList => '各肌群组数';

  @override
  String get fatTrans => '反式';

  @override
  String get fatTypesHint => '可选。标签上没有的留空即可。';

  @override
  String get sessionPhotos => '训练照片';

  @override
  String get sessionPhotosAdd => '添加照片';

  @override
  String get sessionPhotosHint => '也会保存在“你的照片”中。';

  @override
  String get ladderTitle => '进阶';

  @override
  String get ladderHint => '按从易到难排列步骤。连续两次训练完成 3 组 8 次（慢速动作 5 次）后，StrideLift 会建议下一步。';

  @override
  String get ladderBuiltIn => '基于应用自带的进阶。添加、删除或重新排序步骤后，它就属于此计划。';

  @override
  String get ladderNone => '还没有。点按创建。';

  @override
  String ladderStep(int n, int total) {
    return '第 $n 步，共 $total 步';
  }

  @override
  String get ladderAdd => '添加步骤';

  @override
  String get ladderInRoutine => '在计划中';

  @override
  String get ladderClear => '使用应用自带';

  @override
  String get ladderPick => '选择一个步骤';

  @override
  String get periodWeek => '本周';

  @override
  String get periodMonth => '本月';

  @override
  String get periodYear => '今年';

  @override
  String get periodAll => '全部时间';

  @override
  String get settingsSearch => '搜索设置';

  @override
  String get settingsNoResults => '没有这个名称的设置';

  @override
  String get settingsGroupApp => '你的应用';

  @override
  String get settingsGroupHome => '首页与扩展';

  @override
  String get settingsGroupData => '数据与帮助';

  @override
  String get healthAllowAll => '全部开启';

  @override
  String get healthSeeAll => '查看全部';

  @override
  String get healthPinTitle => '显示在卡片上';

  @override
  String get healthPinHint => '为进度卡片最多选 3 项。';

  @override
  String get blurSetting => '模糊效果';

  @override
  String get blurSettingHint => '手机卡顿时关闭';

  @override
  String get lowEndTitle => '你的手机内存较少';

  @override
  String get lowEndBody => '关闭模糊后会更流畅。可在 设置 → 通用 中重新开启。';

  @override
  String get lowEndOff => '关闭模糊';

  @override
  String get lowEndKeep => '保留';

  @override
  String get momentsThisMonth => '本月';

  @override
  String get momentsDays => '有照片的天数';

  @override
  String get awardsPick => '选择显示在个人资料';

  @override
  String get awardsPickHint => '点选你想在个人资料中展示的';

  @override
  String get gymPassPicture => '保存一张二维码/条码照片';

  @override
  String get gymPassPictureHint => '适用于应用读不出的码：以最高亮度显示你的照片';

  @override
  String get gymPassPictureFormat => '照片';

  @override
  String get gymPassUsePicture => '保存照片';

  @override
  String get gymPassChangePicture => '更换照片';

  @override
  String get cropTitle => '裁剪码';

  @override
  String get cropHint => '拖动四角，只留下码';

  @override
  String get rotatePhoto => '旋转';

  @override
  String get cardioNoSets => '有氧不计入每周各肌群组数';

  @override
  String get countsAsWater => '计入饮水';

  @override
  String get countsAsWaterHint => '适用于用水冲的奶昔：记录时也会计入饮水';

  @override
  String get waterPerServing => '每份含水';

  @override
  String get estOneRm => '估算 1RM';

  @override
  String get newInWorkout => '本次训练新增';

  @override
  String newInWorkoutHint(String routine) {
    return '用刚做的组数把它加到$routine。计划的其他部分不变。';
  }

  @override
  String get addedToRoutine => '已添加';

  @override
  String get addShort => '添加';

  @override
  String get allTimeLifted => '总举重量';

  @override
  String get pctBodyweight => '体重占比';

  @override
  String get ofBodyweight => '占你体重';

  @override
  String get recoveryStateMid => '恢复中';

  @override
  String get recoveryStateReady => '已就绪';

  @override
  String recoveringIn(String time) {
    return '$time后进入恢复中';
  }

  @override
  String readyIn(String time) {
    return '$time后就绪';
  }

  @override
  String get recoveryReadyNow => '可以再练了';

  @override
  String get restAfterThisSet => '这一组后的休息';

  @override
  String restUsual(String time) {
    return '平时:$time';
  }

  @override
  String get restJustToday => '只限今天这一组';

  @override
  String get restUseUsual => '恢复平时的休息';

  @override
  String get restChange => '修改';

  @override
  String get noRestTimer => '不计时';

  @override
  String get sessionMuscles => '本次训练的肌肉';

  @override
  String get sessionMusclesHint => '浅色是还没练的,亮色是已完成。按肌肉统计组数,辅助肌算一半。';

  @override
  String get miniBodySetting => '计划上的小肌肉图';

  @override
  String get miniBodySettingHint => '每个计划练到的肌肉';

  @override
  String get balanceTitle => '力量平衡';

  @override
  String get balanceWhy => '原理';

  @override
  String get balanceGood => '你的基础动作很平衡';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift落后了:大约还差$gap';
  }

  @override
  String get balanceHint => '把你最近4个月的估算1RM与经典比例对比:深蹲100%、硬拉120%、卧推75%、划船52%、推举45%。明显低于其他动作的通常是短板。';

  @override
  String get balanceEven => '平衡';

  @override
  String get balanceBehindShort => '落后';

  @override
  String get balanceAheadShort => '领先';

  @override
  String get holdProgress => '按时间进阶';

  @override
  String get holdProgressHint => '每组都撑住时增加秒数';

  @override
  String holdProgressOn(int s) {
    return '每次撑住所有组 +$s 秒';
  }

  @override
  String get paceTitle => '每周速度';

  @override
  String get paceOn => '节奏正好';

  @override
  String get paceTooFast => '比你设定的范围快';

  @override
  String get paceTooSlow => '比你设定的范围慢';

  @override
  String get paceWrongWay => '方向反了';

  @override
  String get paceDrifting => '波动超过保持的范围';

  @override
  String get paceSetAim => '点按设定目标';

  @override
  String get paceBasis => '取最近3周体重的趋势,一顿咸晚饭骗不了它。';

  @override
  String get paceAimTitle => '你的目标是?';

  @override
  String get paceAimHint => '卡片会告诉你每周速度是否合适';

  @override
  String get paceLose => '减重';

  @override
  String get paceHold => '保持';

  @override
  String get paceGain => '增重';

  @override
  String get paceAuto => '自动';

  @override
  String get paceLoseRange => '每周体重的0.5–1%';

  @override
  String get paceHoldRange => '每周0.25%以内';

  @override
  String get paceGainRange => '每周体重的0.25–0.5%';

  @override
  String get paceAutoHint => '根据你的目标体重';

  @override
  String get weekShort => '周';

  @override
  String get weightStack => '配重片';

  @override
  String get weightStackHint => '这台器械真实的重量。+ 和 −、进阶和减载只会落在这些值上。';

  @override
  String get weightStackOff => '关闭:普通重量步进';

  @override
  String get stackFrom => '从';

  @override
  String get stackTo => '到';

  @override
  String get stackEvery => '每隔';

  @override
  String get stackFill => '填充配重';

  @override
  String get stackTapToFix => '点按某个重量可修正特殊值或删除。';

  @override
  String get stackAddWeight => '添加重量';

  @override
  String get stackEditWeight => '插销处重量';

  @override
  String get stackClear => '删除配重';

  @override
  String stackCount(int n) {
    return '$n档';
  }

  @override
  String get healthLinksTitle => '与训练联动';

  @override
  String get healthLinkHeart => '手表心率';

  @override
  String get healthLinkHeartHint => '每次训练的平均和最高心率,不管哪块手表记录';

  @override
  String get healthLinkWorkouts => 'Workouts from your watch';

  @override
  String get healthLinkWorkoutsHint =>
      'Runs, rides, swims and sports from the last 30 days. Never doubles one you logged here.';

  @override
  String get healthLinkWeight => '其他应用的体重';

  @override
  String get healthLinkWeightHint => '体重秤最近30天的数据。绝不覆盖你自己输入的记录。';

  @override
  String get healthLinkDenied => 'Health Connect没有授权';

  @override
  String get healthOpenSettings => '打开';

  @override
  String hrMaxShort(int bpm) {
    return '最高 $bpm';
  }

  @override
  String get setNote => '本组备注';

  @override
  String get setNoteHint => '握法、不适、管用的小技巧…';

  @override
  String setNoteLast(String note) {
    return '上次:$note';
  }

  @override
  String get lastTimeNotes => '上次';

  @override
  String setNoteLine(int n, String note) {
    return '第$n组 · $note';
  }

  @override
  String get newMeasure => '新测量项';

  @override
  String get newMeasureHint => '想跟踪什么都行:手腕、静息心率、体水分…';

  @override
  String get measureKindLength => '长度';

  @override
  String get measureKindLengthHint => '和其他项一样用厘米或英寸';

  @override
  String get measureKindOther => '其他';

  @override
  String get measureKindOtherHint => '用你自己的单位';

  @override
  String get measureUnit => '单位';

  @override
  String get measureUnitHint => '毫米、次/分、公斤…';

  @override
  String get measureNameHint => '手腕、静息心率…';

  @override
  String get measureRename => '重命名';

  @override
  String measureDeleteTitle(String name) {
    return '删除$name?';
  }

  @override
  String get measureDeleteBody => '记录过的数值也会一并删除。';

  @override
  String get measureDelete => '删除此测量项';

  @override
  String get measureEvery => '提醒我测量';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n天后', one: '明天', zero: '今天');
    return '$_temp0';
  }

  @override
  String get measureDueNow => '该测量了';

  @override
  String get notifMeasureChannel => '身体测量';

  @override
  String get notifMeasureChannelWhy => '到了再次测量的时候提醒你。';

  @override
  String get notifMeasureTitle => '该测量了';

  @override
  String notifMeasureBody(int n) {
    return '距上次已过$n天。同一位置,同一时段。';
  }

  @override
  String get healthLinkWrite => '保存你的训练';

  @override
  String get healthLinkWriteHint => '每次完成的训练会带着时间和类型写入 Health Connect,让其他应用也能计入。也会发送最近30天。';

  @override
  String get healthWorkoutTitle => '训练';

  @override
  String get circuits => '计时循环';

  @override
  String get circuitsHint => '按时钟训练和休息,一轮接一轮';

  @override
  String get newCircuit => '新循环';

  @override
  String get editCircuit => '编辑循环';

  @override
  String get circuitDefaultName => '循环';

  @override
  String get circuitNameHint => '名称,如核心收尾';

  @override
  String get circuitRounds => '轮数';

  @override
  String get circuitRoundRest => '轮间休息';

  @override
  String get circuitWork => '训练';

  @override
  String get circuitRest => '休息';

  @override
  String get circuitAdd => '添加动作';

  @override
  String get circuitEmpty => '按你要做的顺序添加动作。同一个动作可以出现两次,比如左右两侧的侧平板。';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(steps, locale: localeName, other: '$steps个动作');
    String _temp1 = intl.Intl.pluralLogic(rounds, locale: localeName, other: '$rounds轮');
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => '开始';

  @override
  String get circuitGetReady => '准备';

  @override
  String circuitRoundOf(int n, int total) {
    return '第$n轮,共$total轮';
  }

  @override
  String circuitNext(String name) {
    return '下一个:$name';
  }

  @override
  String get circuitFinishLine => '最后一个就完成';

  @override
  String get circuitDone => '循环完成';

  @override
  String circuitDoneBody(String time) {
    return '$time · 已保存到历史';
  }

  @override
  String get circuitStopTitle => '停止循环?';

  @override
  String get circuitStopBody => '已完成的部分会保存到历史。';

  @override
  String get circuitStop => '停止';

  @override
  String get circuitKeepGoing => '继续';

  @override
  String circuitDeleteTitle(String name) {
    return '删除$name?';
  }

  @override
  String get circuitDeleteBody => '用它完成的训练会留在历史里。';

  @override
  String get circuitPickExercise => '选择动作';

  @override
  String get circuitNoSteps => '至少添加一个动作';

  @override
  String get circuitPrevious => '上一个';

  @override
  String get circuitUpNext => '接下来';

  @override
  String get foodGroupNew => '新分类';

  @override
  String get foodGroupHint => '即食餐、冷冻…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 种食物', zero: '还没有食物');
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return '删除 $name？';
  }

  @override
  String get foodGroupDeleteBody => '你的食物都会保留，只是不再属于这个分类。';

  @override
  String onbHello(String name) {
    return '你好,$name';
  }

  @override
  String get onbPlaceHero => '个可做的动作';

  @override
  String get settingsRests => '休息';

  @override
  String get settingsDuring => '训练时';

  @override
  String get settingsLook => '外观';

  @override
  String get importCardTitle => '把你的训练记录搬过来';

  @override
  String get importCardBody => '支持 Hevy、Strong、FitNotes 等';

  @override
  String get checkInTitle => '状态怎么样？';

  @override
  String get checkInSleep => '睡眠';

  @override
  String get checkInEnergy => '精力';

  @override
  String get checkInSkip => '可选';

  @override
  String get checkInLevel1 => '很差';

  @override
  String get checkInLevel2 => '较差';

  @override
  String get checkInLevel3 => '一般';

  @override
  String get checkInLevel4 => '不错';

  @override
  String get checkInLevel5 => '很好';

  @override
  String get checkInSetting => '睡眠与精力';

  @override
  String get checkInSettingHint => '每次训练结束时询问';

  @override
  String get readinessTitle => '睡眠与精力';

  @override
  String get readinessWaiting => '继续给训练打分';

  @override
  String get readinessWaitingHint => '经过几天好坏不同的状态后，你会看到它们如何影响你的重量。';

  @override
  String readinessSleepLess(int n) {
    return '睡眠不足的日子你的重量少 $n%';
  }

  @override
  String readinessSleepMore(int n) {
    return '有趣：睡眠不足的日子你的重量反而多 $n%';
  }

  @override
  String get readinessSleepNone => '睡眠几乎不影响你的重量';

  @override
  String readinessEnergyLess(int n) {
    return '精力低的日子你的重量少 $n%';
  }

  @override
  String readinessEnergyMore(int n) {
    return '精力低的日子你的重量仍多 $n%';
  }

  @override
  String get readinessEnergyNone => '精力几乎不影响你的重量';

  @override
  String get readinessHint => '把每个估算 1RM 与前 90 天的最佳成绩比较。';

  @override
  String get readinessLast30 => '最近 30 天平均';

  @override
  String get kindSport => '运动';

  @override
  String get clearWorkouts => '只删除训练';

  @override
  String get clearWorkoutsNone => '没有可删除的训练';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '删除 $n 次训练？');
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody => '历史、纪录和奖章会被删除。训练计划、动作、照片、围度、营养和设置会保留。如果可能想恢复，请先导出备份。';

  @override
  String get clearWorkoutsConfirm => '删除训练';

  @override
  String get clearWorkoutsDone => '已删除训练';

  @override
  String get reportTitle => '报告';

  @override
  String get reportHint => '选择日期，以 PDF 或 CSV 分享';

  @override
  String get reportCustom => '其他';

  @override
  String get reportPickRange => '选择日期';

  @override
  String get reportEmpty => '这段时间没有记录。';

  @override
  String get reportKicker => '训练报告';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 天');
    return '$_temp0';
  }

  @override
  String get reportWorkouts => '训练';

  @override
  String get reportPerWeek => '每周';

  @override
  String get reportHours => '小时';

  @override
  String get reportVsPrev => '百分比与紧邻之前相同天数比较。';

  @override
  String get reportRecords => '新纪录';

  @override
  String get reportLifts => '动作';

  @override
  String get reportSessionsCol => '天数';

  @override
  String get reportBestCol => '最佳 1RM';

  @override
  String get reportChangeCol => '变化';

  @override
  String get reportBestHint => '最佳 1RM 根据你的组数估算。变化比较本报告中该动作的第一天和最后一天。';

  @override
  String get reportMuscles => '每块肌肉的组数';

  @override
  String get reportBody => '身体与恢复';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '营养 · $n 天平均');
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 项新纪录');
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 个动作');
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return '每天 $kcal，蛋白质 $protein g · 已记录 $days 天';
  }

  @override
  String get reportSharePdf => '分享 PDF';

  @override
  String get reportShareCsv => '导出 CSV';

  @override
  String get reportChooseCsv => '选择要分享的 CSV 文件。';

  @override
  String get reportWeighIns => '体重记录';

  @override
  String get reportSessionDetails => '训练详情';

  @override
  String get reportShareCsvBoth => '导出 CSV（训练与营养）';

  @override
  String fastMinutes(int n) {
    return '$n 分钟';
  }

  @override
  String fastHours(int n) {
    return '$n 小时';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h 小时 $m 分钟';
  }

  @override
  String get fastTracker => '间歇性断食';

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
    return '断食 $fast:$eat';
  }

  @override
  String get fastOptions => '断食选项';

  @override
  String get fastWindowOpen => '进食窗口已开启';

  @override
  String get fastLeft => '剩余';

  @override
  String get fastDoneLabel => '目标达成';

  @override
  String get fastIdle => '在最后一餐之后开始';

  @override
  String fastLast(String time) {
    return '上次断食：$time';
  }

  @override
  String fastStreak(int n) {
    return '连续 $n 次';
  }

  @override
  String fastReached(String time) {
    return '超过目标 $time';
  }

  @override
  String fastEndsAt(String time) {
    return '$time 结束';
  }

  @override
  String fastSince(String time) {
    return '自 $time 起';
  }

  @override
  String get fastStartedAt => '你什么时候开始断食的？';

  @override
  String get fastStart => '开始断食';

  @override
  String fastFromMeal(String time) {
    return '从 $time 起';
  }

  @override
  String get fastEnd => '结束断食';

  @override
  String get fastCancel => '取消这次断食';

  @override
  String get fastPlan => '断食计划';

  @override
  String get fastPlanHint => '断食小时数 : 进食小时数';

  @override
  String get fastThisWeek => '最近 7 天';

  @override
  String get fastCount => '断食次数';

  @override
  String get fastReachedCount => '达成';

  @override
  String get fastAverage => '平均';

  @override
  String get fastHistory => '最近的断食';

  @override
  String get notifFastLiveChannel => '断食进行中';

  @override
  String get notifFastLiveChannelWhy => '断食期间安静的倒计时。';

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
  String get notifFastChannel => '断食';

  @override
  String get notifFastChannelWhy => '断食结束时告诉你。';

  @override
  String get notifFastLiveTitle => '断食中';

  @override
  String notifFastLiveBody(String time) {
    return '进食窗口将在 $time 开启';
  }

  @override
  String get notifFastDoneTitle => '断食完成';

  @override
  String notifFastDoneBody(int n) {
    return '$n 小时。进食窗口已开启。';
  }

  @override
  String get newExerciseHint => '只需填写名称。其他信息有帮助，也可以以后再加。';

  @override
  String get supportThanksTitle => '谢谢你在这里 🤍';

  @override
  String get supportThanksBody =>
      'StrideLift 永远免费，没有广告，也没有任何隐藏收费。\n\n如果它对你的训练有帮助，请我喝杯咖啡会让我开心一整天 ☕\n如果不方便也没关系：在 GitHub 上点一颗星也一样 ⭐';

  @override
  String get perfSetting => '性能';

  @override
  String get perfSheetHint => 'StrideLift 占用手机多少性能。下面每一项都可以单独调整。';

  @override
  String get perfLite => '省电';

  @override
  String get perfLiteHint => '没有模糊，动效更平缓。适合吃力的手机。';

  @override
  String get perfBalanced => '均衡';

  @override
  String get perfBalancedHint => '有模糊和动画，又不费电。';

  @override
  String get perfMax => '极致';

  @override
  String perfMaxHint(int hz) {
    return '更细腻的模糊，屏幕 $hz Hz。适合高端手机。';
  }

  @override
  String get perfMaxHintNoHz => '处处更细腻的模糊。适合高端手机。';

  @override
  String get perfCustom => '自定义';

  @override
  String get perfTweak => '微调';

  @override
  String get perfFine => '细腻模糊';

  @override
  String get perfFineHint => '面板后方边缘更柔和、背景更清晰';

  @override
  String perfHz(int hz) {
    return '屏幕 $hz Hz';
  }

  @override
  String get perfHzHint => '滚动全都更流畅，只多费一点电';

  @override
  String get lowEndLiteBody => '省电模式（没有模糊，动效更平缓）在这台手机上会更流畅。可以在 设置 → 通用 → 性能 中更改。';

  @override
  String get lowEndLiteOn => '打开省电';

  @override
  String get dayOffHint => '连续打卡和提醒都不会打扰这一天';

  @override
  String get dayOffTrained => '我练了，只是没记录';

  @override
  String get dayOffSick => '生病';

  @override
  String get dayOffTravel => '旅行';

  @override
  String get dayOffInjury => '受伤';

  @override
  String get dayOffRest => '休息';

  @override
  String get altsTitle => '替代动作';

  @override
  String get altsHint => '以防器械被占用';

  @override
  String altsPickHint(int count) {
    return '最多选 $count 个。器械被占用时，一键换掉。';
  }

  @override
  String get placeDumbbells => '哑铃';

  @override
  String get dumbbellsHint => '单只哑铃的重量。在这里，渐进加重和 + − 按钮只会落在这些数值上。';

  @override
  String get dumbbellOther => '其他重量';

  @override
  String get tuneTitle => '今天的训练量';

  @override
  String get tuneHint => '告诉我每块肌肉的感觉，我会为下次调整组数。';

  @override
  String get tuneLess => '太少';

  @override
  String get tuneRight => '刚好';

  @override
  String get tuneMore => '太多';

  @override
  String tuneNext(String sets, String name) {
    return '下次：$name $sets';
  }

  @override
  String get tuneSame => '下次保持不变';

  @override
  String get tuneSetting => '按肌肉调整组数';

  @override
  String get tuneSettingHint => '练完一个训练计划后给每块肌肉打分，组数会自动调整';

  @override
  String insightLoad(int pct) {
    return '比你平常一周多 $pct % 的组数。注意恢复。';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle：已经 $days 天没练了。';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return '你推多于拉：四周里 $a 组对 $b 组。';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return '你拉多于推：四周里 $a 组对 $b 组。';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name：比上个月强了 $pct %。';
  }

  @override
  String recapPull(String month) {
    return '继续下拉查看你的$month';
  }

  @override
  String get recapRelease => '松手';

  @override
  String recapHi(String name) {
    return '你好，$name';
  }

  @override
  String recapReady(String month) {
    return '看看你在$month都练了什么？';
  }

  @override
  String get recapGo => '开始';

  @override
  String recapEmpty(String month) {
    return '$month还没有训练。完成第一次就能解锁。';
  }

  @override
  String get recapClose => '关闭';

  @override
  String get recapShare => '分享';

  @override
  String get recapWorkoutsKicker => '这个月你训练了';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '次');
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '分布在$n天', one: '只在1天');
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => '杠铃下的时间';

  @override
  String recapLongest(String time, String date) {
    return '最长训练：$time，$date';
  }

  @override
  String get recapVolumeKicker => '你举起了';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '相当于举起$count辆车', one: '相当于举起一辆车');
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return '最多：$name，$volume';
  }

  @override
  String get recapMuscleKicker => '本月肌肉';

  @override
  String get recapRecordsKicker => '新纪录';

  @override
  String recapNoRecords(int n) {
    return '这次没有新纪录，但你完成了$n组。';
  }

  @override
  String get recapHabitKicker => '你的时段';

  @override
  String recapHabitStart(String time) {
    return '你通常在$time开始';
  }

  @override
  String get recapShareKicker => '你的月度回顾，可以分享了';

  @override
  String get recapTickWorkouts => '训练';

  @override
  String get recapTickTime => '时间';

  @override
  String get recapTickVolume => '负重';

  @override
  String get recapTickRecords => '纪录';

  @override
  String recapAvg(int n) {
    return '平均每次$n分钟';
  }

  @override
  String get recapLiftKicker => '本月动作';

  @override
  String get recapBest => '最佳';

  @override
  String get recapTimes => '天数';

  @override
  String get recapDaysLabel => '天数';

  @override
  String get recapAvgLabel => '平均';

  @override
  String recapCalendarLine(int workouts, int days) {
    return '$days天训练$workouts次';
  }

  @override
  String get recapFavLabel => '你的日子';

  @override
  String get recapWatermark => '免费健身日志';

  @override
  String get recapTickSteps => '步数';

  @override
  String get recapTickFood => '饮食';

  @override
  String get recapCardioKicker => '有氧';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n次训练', one: '1次训练');
    return '$_temp0共$minutes分钟';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n次有氧训练');
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return '最常做：$name';
  }

  @override
  String get recapStepsKicker => '你走了';

  @override
  String get recapStepsWord => '步';

  @override
  String recapStepsAvg(String value) {
    return '日均$value';
  }

  @override
  String recapStepsBest(String value, String date) {
    return '最佳一天：$value，$date';
  }

  @override
  String get recapFoodKicker => '你的餐盘';

  @override
  String get recapLiftRest => '紧随其后';

  @override
  String recapSameAs(String month) {
    return '与$month持平';
  }

  @override
  String recapMoreThan(String value, String month) {
    return '比$month多$value';
  }

  @override
  String recapLessThan(String value, String month) {
    return '比$month少$value';
  }

  @override
  String get recapTickMedals => '奖牌';

  @override
  String get recapTickSleep => '睡眠';

  @override
  String get recapMedalsKicker => '获得的奖牌';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '还有$n枚');
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => '你睡了';

  @override
  String get recapSleepAvg => '平均每晚';

  @override
  String recapSleepBest(String value, String date) {
    return '最佳一晚：$value，$date';
  }

  @override
  String get recapCardSummary => '总结';

  @override
  String get recapCardCalendar => '日历';

  @override
  String get recapCardLift => '动作';

  @override
  String get recapPeakKicker => '最艰苦的一次训练';

  @override
  String get recapTickPeak => '训练';

  @override
  String get recapFreshKicker => '本月首次尝试';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '个新动作');
    return '$_temp0';
  }

  @override
  String get recapTickFresh => '新';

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
    return '连续$n天，你的最长连续记录';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n次训练');
    return '一年前：$_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return '本月遗漏：$muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return '每日蛋白质 · 目标 $goal g';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '出现在餐盘$n天');
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => '蛋白质 · g/天';

  @override
  String get recapFoodGoalDays => '达标';

  @override
  String get recapFoodWaterLabel => '饮水/天';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n天');
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => '本月食物';

  @override
  String get onbSpeedTitle => '让它运行流畅';

  @override
  String get onbSpeedWhy => '你的手机好像有点吃力。把这些关掉，一切都会更顺：试一试，看看预览。';

  @override
  String get onbSpeedMotion => '动画';

  @override
  String get onbSpeedBlurHint => '面板和栏后面的磨砂玻璃';

  @override
  String get onbSpeedMotionHint => '滑入的页面和面板';

  @override
  String get onbSpeedLater => '随时可以在 设置 › 通用 › 性能 中更改。';

  @override
  String get notifSoundSetting => '通知声音';

  @override
  String get notifSoundRowHint => '每种提醒的声音';

  @override
  String get notifSoundHint => '为每种提醒选一个声音。“手机铃声”会打开手机里的声音，大多数手机还能在那里添加你自己的歌。';

  @override
  String get notifSoundTrain => '训练';

  @override
  String get notifSoundFood => '饮食、补剂和断食';

  @override
  String get notifSoundFoodOnly => 'Food';

  @override
  String get notifSoundOther => '照片和围度';

  @override
  String get notifSoundNormal => '默认';

  @override
  String get notifSoundPhone => '手机铃声';

  @override
  String get notifSoundSilent => '静音';

  @override
  String get notifSoundPhoneHint => '点按试听，立即保存。';

  @override
  String get notifSoundMore => '其他文件…';

  @override
  String get notifSoundChange => '更改';

  @override
  String get workoutNoteAdd => '置顶备注：座椅、握法、器械…';

  @override
  String get autoProgressSetting => '自动渐进';

  @override
  String get autoProgressRowHint => '它为下次给出的建议';

  @override
  String get autoProgressOff => '关闭';

  @override
  String get autoProgressWeight => '加重量';

  @override
  String get autoProgressReps => '加次数';

  @override
  String get autoProgressHint =>
      '开始训练时，StrideLift 会为每个动作填好下一步。选“加次数”时，每组每次加一次，加到 12 次后加重量，再从 8 次重新开始。每个动作仍可在它自己的页面里调整。';

  @override
  String get noteFolders => '文件夹';

  @override
  String get noteFolderNew => '新文件夹';

  @override
  String get noteFolderEdit => '编辑文件夹';

  @override
  String get noteFolderName => '文件夹名称';

  @override
  String get noteFolderLabel => '文件夹';

  @override
  String get noteFolderNone => '不放入文件夹';

  @override
  String get noteFolderDelete => '删除文件夹？';

  @override
  String get noteFolderDeleteBody => '笔记都会保留，只是移出这个文件夹。';

  @override
  String get foodArchivedToast => '食物已归档';

  @override
  String get planArchivedToast => '计划已归档';

  @override
  String get suppArchivedToast => '补剂已归档';

  @override
  String get voiceSetting => '训练语音';

  @override
  String get voiceSettingHint => '用手机的语音播报下一组，并为休息结束倒数';

  @override
  String get voiceHello => '语音已开启';

  @override
  String voiceRest(String time) {
    return '休息 $time。';
  }

  @override
  String voiceNext(String name, String load) {
    return '下一个：$name，$load。';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$weight 做 $reps 次';
  }

  @override
  String voiceReps(int reps) {
    return '$reps 次';
  }

  @override
  String get voiceGo => '开始！';

  @override
  String get deloadSetting => '减量周';

  @override
  String get deloadOff => '从不';

  @override
  String deloadEvery(int weeks) {
    return '每 $weeks 周';
  }

  @override
  String get deloadHint => '每隔几周安排轻松一周来恢复：组数减半，重量减 10 %。这一周不计入渐进。';

  @override
  String get deloadRowHint => '每隔几周轻松一周';

  @override
  String get deloadNow => '减量周';

  @override
  String get deloadNowHint => '今天组数减半，重量减 10 %';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks 周后',
      one: '下周',
      zero: '本周',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => '照常训练';

  @override
  String get voiceSheetTitle => '语音如何工作';

  @override
  String get voicePointRest => '勾选一组后，它会告诉你休息时间和接下来做什么。';

  @override
  String get voicePointCount => '休息快结束时它会数 3、2、1，叫你回来。';

  @override
  String get voicePointPhone => '它使用手机的语音，在你的音乐上方播放。';

  @override
  String get voiceTry => '试听语音';

  @override
  String get voiceNoEngine => '你的手机没有开启语音引擎。';

  @override
  String get voiceNoLang => '缺少你所用语言的语音。请在手机的语音设置里下载。';

  @override
  String get voiceOpenSettings => '语音设置';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 分钟');
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 秒');
    return '$_temp0';
  }

  @override
  String get voiceAnd => '';

  @override
  String get repRecordsTitle => '各次数的最佳重量';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '粒胶囊');
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '片');
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '勺');
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '滴');
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '份');
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'IU';

  @override
  String get suppLeft => '余量';

  @override
  String get suppLeftHint => '可选';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '还够 $n 天');
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 天');
    return '$_temp0';
  }

  @override
  String get suppRanOut => '已用完';

  @override
  String get lightSession => '轻量训练';

  @override
  String get lightSessionHint => '会保存到历史和统计里，但不会改变你接下来的目标。';

  @override
  String get lightSessionNote => '不计入渐进';

  @override
  String get lightSessionOff => '关闭';

  @override
  String get eachSideRepsHint => '左右两侧的次数分开记录。渐进以较弱的一侧为准。';

  @override
  String get repsLeftCol => '次数 左';

  @override
  String get repsRightCol => '次数 右';

  @override
  String get repsLeftTitle => '左侧次数';

  @override
  String get repsRightTitle => '右侧次数';

  @override
  String sidesReps(int l, int r) {
    return '左$l 右$r';
  }

  @override
  String get progSchemeTitle => '重量渐进';

  @override
  String get groupMoveUp => '组合上移';

  @override
  String get groupMoveDown => '组合下移';

  @override
  String get mealAiRow => '问问 AI';

  @override
  String get mealAiRowHint => '复制请求，粘贴回答';

  @override
  String get mealAiTitle => '用 AI 安排饮食';

  @override
  String get mealAiSubtitle => 'Works with any chatbot. The app itself never contacts one.';

  @override
  String get mealAiStepAsk => '提问';

  @override
  String get mealAiStepPaste => '粘贴';

  @override
  String get mealAiWholeDay => '一整天';

  @override
  String get mealAiTarget => '目标';

  @override
  String mealAiLeft(String kcal, int protein) {
    return '今天你还剩 $kcal 和 $protein g 蛋白质';
  }

  @override
  String get mealAiStyle => '你的口味';

  @override
  String get mealAiTagProtein => '高蛋白';

  @override
  String get mealAiTagVeggie => '素食';

  @override
  String get mealAiTagVegan => '纯素';

  @override
  String get mealAiTagNoGluten => '无麸质';

  @override
  String get mealAiTagNoLactose => '无乳糖';

  @override
  String get mealAiTagQuick => '快手';

  @override
  String get mealAiTagNoCook => '免烹饪';

  @override
  String get mealAiTagCheap => '省钱';

  @override
  String get mealAiNotesHint => '家里有… 我不喜欢… 过敏…';

  @override
  String get mealAiOptions => '方案';

  @override
  String get mealAiCopy => '复制请求';

  @override
  String get mealAiCopied => '请求已复制';

  @override
  String get mealAiCopiedHint => '粘贴到你的 AI 里，拿着回答回到这里';

  @override
  String get mealAiShowText => '查看请求';

  @override
  String get mealAiHideText => '隐藏请求';

  @override
  String get mealAiPasteHint => '把 AI 的回答粘贴到这里';

  @override
  String get mealAiReview => '检查回答';

  @override
  String get mealAiUnreadable => '我在这段文字里没找到任何食物';

  @override
  String get mealAiUnreadableHint => '请 AI 只发送 JSON，放在一个代码块里，并使用请求中的格式。';

  @override
  String get mealAiCopyFix => '复制这句话';

  @override
  String mealAiOption(int n) {
    return '方案 $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return '添加到$meal';
  }

  @override
  String get mealAiAddDay => '添加到今天';

  @override
  String get mealAiAddPick => '添加';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '已添加 $n 种食物');
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => '保存为食谱';

  @override
  String get mealAiSavePlan => '保存为计划';

  @override
  String get mealAiRecipeSaved => '食谱已保存';

  @override
  String get mealAiPlanSaved => '计划已保存';

  @override
  String get mealAiFlagEstimated => 'AI 估算';

  @override
  String get mealAiFlagAdjusted => '已按宏量营养素修正热量';

  @override
  String get mealAiFlagDoubtful => '数字对不上，请检查';

  @override
  String get mealAiFlagNoValues => '没有营养数值';

  @override
  String get mealAiFlagNoAmount => '没有给出分量';

  @override
  String get mealAiTruncated => '回答似乎被截断了。我保留了完整的食物。';

  @override
  String get mealAiAmount => '分量';

  @override
  String mealAiTargetLine(String kcal) {
    return '目标 $kcal';
  }

  @override
  String get mealAiNothingChosen => '至少打开一种食物';

  @override
  String get cholesterolLabel => '胆固醇';

  @override
  String get mealAiFlagMatched => '和你保存的食物相同';

  @override
  String get mealAiNotSame => '不一样';

  @override
  String get homeOrderRow => '板块顺序';

  @override
  String get homeOrderHint => '长按并拖动，调整首页的顺序。';

  @override
  String get homeOrderFolders => '快捷入口';

  @override
  String get equipNew => '新建';

  @override
  String get equipNewTitle => '新器材';

  @override
  String get equipNewHint => '例如：举重腰带';

  @override
  String get homeOrderWeekdays => '本周打卡';

  @override
  String get repsMaxTitle => '次数上限';

  @override
  String get repsRangeHint => '长按次数可设置范围，例如 8-12。';

  @override
  String get repsRangeClear => '移除范围';

  @override
  String get noteLinksLabel => '链接';

  @override
  String get noteLinkAdd => '添加链接';

  @override
  String get noteLinkEdit => '编辑链接';

  @override
  String get noteLinkNameHint => '名称';

  @override
  String get noteLinkUrlHint => '网址';

  @override
  String get noteLinkInvalid => '这个网址看起来不对';

  @override
  String get changeRest => '动作间休息';

  @override
  String get changeRestHint => '最后一组之后，下一个动作之前';

  @override
  String get notifSuppTake => '已吃';

  @override
  String get sideRest => '左右侧之间休息';

  @override
  String get sideRestHint => '单侧动作：第一个 ✓ 结束一侧';

  @override
  String get gfxCompat => '兼容图形';

  @override
  String get gfxCompatHint => '适用于文字显示错乱的手机。模糊保留，部分效果会简化';

  @override
  String get gfxRestartTitle => '重启 StrideLift？';

  @override
  String get gfxRestartBody => '它会关闭再打开，以改变绘制屏幕的方式。你保存的内容都不会丢失。';

  @override
  String get gfxRestart => '重启';

  @override
  String get webSynced => '已同步另一台设备的更改';

  @override
  String get webSyncedPhone => '手机上的更改已同步';

  @override
  String get webWelcomeBlurb => '所有内容都留在你自己的服务器上。没有账号，没有云，不用付费。';

  @override
  String get webOwnServer => '你的服务器，你说了算';

  @override
  String get webOwnServerWhy => '没有账号，也没有第三方云。你的数据就在你运行它的地方。';

  @override
  String get webServerSaved => '已保存到你的服务器';

  @override
  String get webServerOffline => '无法连接到你的服务器';

  @override
  String get webServerLocal => '已保存在此浏览器';

  @override
  String get webServerTitle => '你的服务器';

  @override
  String webPhoneLast(String date) {
    return '手机的最近备份：$date';
  }

  @override
  String get webPhoneNone => '还没有来自手机的备份';

  @override
  String get webPhoneScan => '从手机获取';

  @override
  String get webPhoneExport => '发送到手机';

  @override
  String get webPhoneExportDone => '已放入共享文件夹。手机同步时会取走';

  @override
  String get webPhoneImported => '手机上的更改已同步';

  @override
  String get webPhoneNothing => '手机没有新内容';

  @override
  String get webPhoneHow => '在手机上把自动备份打开到一个用 Syncthing 同步的文件夹。服务器和手机会自动取回对方的更改，合并时绝不会删除任何东西。';

  @override
  String get webPhoneGuide => '如何设置';

  @override
  String get webSignOut => '退出登录';

  @override
  String get wearSyncTitle => '手机';

  @override
  String get wearSyncNever => '尚未同步';

  @override
  String wearSyncLast(String when) {
    return '已于 $when 同步';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 次训练等待发送到手机');
    return '$_temp0';
  }

  @override
  String get wearSyncNow => '立即同步';

  @override
  String get wearSyncHow => '在手机上开启 设置 › Wear OS 手表，并在两边都打开 StrideLift。';

  @override
  String get routinesOrder => '调整训练计划顺序';

  @override
  String get routinesOrderHint => '拖动以更改显示顺序。';

  @override
  String get webPhoneOff => '这台服务器关闭了手机同步';

  @override
  String get toolGroupBody => '身体';

  @override
  String get toolNameProtein => '蛋白质';

  @override
  String get toolTitleProtein => '每日蛋白质';

  @override
  String get toolDescProtein => '每天该吃多少蛋白质';

  @override
  String get toolHintProtein => '每天的克数，分到各餐';

  @override
  String get proteinGoalLabel => '目标';

  @override
  String get proteinExplain => '基于大多数研究对训练人群一致认可的范围：减重时多吃一些，以保住肌肉。超过也很安全，只是额外收益不大。';

  @override
  String protToolWhy(String g) {
    return '$g g for each kg of body weight, the same rule as My plan. More when you lose weight or train for muscle. Extra body fat counts only in part.';
  }

  @override
  String get bmiGrowing =>
      'The usual BMI groups are for adults from 18. Under 18, BMI is read by age and with a parent. A nurse or doctor can help you with it.';

  @override
  String get toolNameWater => '饮水';

  @override
  String get toolTitleWater => '每日饮水';

  @override
  String get toolDescWater => '每天该喝多少';

  @override
  String get toolHintWater => '每天的升数，包含食物';

  @override
  String get waterTrainingLabel => '每天训练时长';

  @override
  String get waterExplain => '每公斤体重约 35 ml，每训练一分钟再多喝一点。天热时多喝。';

  @override
  String get autoBackupSync => '立即同步';

  @override
  String get autoBackupMerged => '其他设备上的更改已同步';

  @override
  String get autoBackupShareHint =>
      'Share this folder with Syncthing and each device brings in what the others leave here.';

  @override
  String get autoBackupKeepSync => 'Keep devices in sync';

  @override
  String get autoBackupKeepSyncHint => 'Saves after each change and checks the folder every few minutes';

  @override
  String get webPhoneFolder => '共享文件夹';

  @override
  String get webPhoneFolderHow => '在安装服务器时选定。要更改，请在服务器的 .env 文件中设置 GYMMANE_SYNC 并重启。';

  @override
  String get webPhoneOffHow => '要开启，请从服务器的 .env 文件中删除 GYMMANE_SYNC=off 并重启。';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '已同步 $n 台手机', zero: '还没有手机同步过');
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return '无法读取文件夹：$error';
  }

  @override
  String get duplicateExercise => '复制';

  @override
  String exerciseCopyName(String name) {
    return '$name（副本）';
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
  String get keepCounting => '继续计时';

  @override
  String get keepCountingHint => '到时间会响，一直走到你停下';

  @override
  String get holdOvertime => '超时';

  @override
  String get pairSetting => '一对哑铃';

  @override
  String get pairSettingHint => '记录一只的重量，训练量按两只算。';

  @override
  String get helpCommon => '常见问题';

  @override
  String get helpQuestions => '问题';

  @override
  String get helpNoResults => '没有匹配的内容，换个词试试';

  @override
  String get helpLbQ => '可以只给一个动作用 lb 吗？';

  @override
  String helpLbA(String option) {
    return '可以。训练时打开该动作的 ⋯ 菜单，选择“$option”。';
  }

  @override
  String get helpSupersetQ => '怎么做超级组？';

  @override
  String get helpSupersetA => '在训练计划编辑器里，点两个动作之间的链接把它们连起来。';

  @override
  String get helpRangeQ => '怎么设置 8-12 这样的次数范围？';

  @override
  String get helpRangeA => '在训练计划编辑器里长按次数。';

  @override
  String get helpRestQ => '每个动作可以有自己的休息时间吗？';

  @override
  String helpRestA(String settings, String rest, String section) {
    return '可以：打开动作 › $settings › $rest。默认休息在 设置 › $section。';
  }

  @override
  String get helpSidesQ => '怎么分开记录左右两边？';

  @override
  String helpSidesA(String settings, String sides) {
    return '打开动作 › $settings › $sides。';
  }

  @override
  String get helpPairQ => '哑铃：记一只还是两只？';

  @override
  String helpPairA(String pair) {
    return '记一只。在动作设置里开启“$pair”，训练量会按两只算。';
  }

  @override
  String get helpKeepQ => '计时组可以超过设定时间吗？';

  @override
  String helpKeepA(String keep) {
    return '可以：在动作设置里开启“$keep”。到时间会响，并继续计时直到你停下。';
  }

  @override
  String get helpDayOffQ => '怎么标记休息日、生病或出行的日子？';

  @override
  String get helpDayOffA => '在首页长按本周里的那一天。连续记录和提醒都不会受影响。';

  @override
  String get helpImportQ => '能从 Hevy、Strong 或其他应用导入训练吗？';

  @override
  String helpImportA(String section, String row) {
    return '可以：设置 › $section › $row。还能读取 FitNotes、Fitbod、JEFIT、StrongLifts、Liftosaur 和 Lyfta。';
  }

  @override
  String get helpPhoneQ => '怎么把数据搬到新手机？';

  @override
  String helpPhoneA(String section, String import) {
    return '在 设置 › $section 导出一份副本，在新手机上用“$import”打开。';
  }

  @override
  String get helpSlowQ => '应用在我的手机上很卡';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return '设置 › $section › $perf › $lite。会关掉最耗性能的模糊效果。';
  }

  @override
  String get helpStreakQ => 'Why did my streak break?';

  @override
  String helpStreakA(String section, String row) {
    return 'With a weekly plan, a planned day without a workout breaks it. Mark the day off with a long press on Home, or set Settings › $section › $row to weeks or your weekly goal.';
  }

  @override
  String get helpPlatesQ => '杠铃上要放几片杠铃片？';

  @override
  String helpPlatesA(String tool, String places) {
    return '用工具里的“$tool”。你健身房的杠铃片和杠铃在“$places”里设置。';
  }

  @override
  String get helpRaceQ => '怎么和上次训练比较？';

  @override
  String helpRaceA(String race) {
    return '训练时点顶部的胶囊：“$race”。';
  }

  @override
  String get helpFastQ => '我忘了结束断食';

  @override
  String helpFastA(String adjust) {
    return '结束它并点通知上的“$adjust”，或在断食面板里点那次断食来修改时间。';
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
  String get helpGo => '带我去';

  @override
  String get helpHomeOrderQ => '可以调整首页的顺序吗？';

  @override
  String helpHomeOrderA(String section, String row) {
    return '可以：设置 › $section › “$row”。按住拖动各个板块，或关掉不用的。';
  }

  @override
  String get helpCustomQ => '可以创建自己的动作吗？';

  @override
  String helpCustomA(String button) {
    return '可以：在动作里点“$button”。选好名称、肌肉和器械，用起来和其他动作一样。';
  }

  @override
  String get helpWarmupQ => '应用能帮我加热身组吗？';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return '可以：打开动作 › $settings › “$warm”。想手动算，用工具里的“$tool”。';
  }

  @override
  String get helpPassQ => '能把健身房会员卡放进应用吗？';

  @override
  String helpPassA(String row, String section) {
    return '可以：设置 › $section 里的“$row”。会显示门口扫描用的条形码或二维码。';
  }

  @override
  String get helpStepsQ => '为什么看不到我的步数？';

  @override
  String helpStepsA(String row, String section) {
    return '步数来自 Health Connect，Android 14 及以上自带。较旧的手机上没有。如果你有，在 设置 › $section 里开启“$row”。';
  }

  @override
  String get helpNfcQ => '能用手机碰一下开始训练吗？';

  @override
  String helpNfcA(String row, String section) {
    return '可以，用 NFC 贴纸：设置 › $section 里的“$row”。贴在健身房，碰一下就打开今天的训练。';
  }

  @override
  String get helpCleanQ => '怎么让营养页面更简洁？';

  @override
  String helpCleanA(String button) {
    return '在营养页面点顶部的滑块按钮（“$button”），关掉你不记录的项目。';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return '也练到 $muscles';
  }

  @override
  String get wearSyncAllow => '允许蓝牙';

  @override
  String get wearSyncSearching => '正在寻找手机…';

  @override
  String get wearSyncNotFound => '未找到手机';

  @override
  String get wearSyncBluetoothOff => '蓝牙已关闭';

  @override
  String get watchRow => 'Wear OS 手表';

  @override
  String get watchTitle => 'Wear OS 手表';

  @override
  String get watchSubtitle => '训练计划戴在手腕上，训练记录回到手机里';

  @override
  String get watchPoint1 => '在手表上安装 StrideLift';

  @override
  String get watchPoint1Body => '和手机上是同一个应用。点击查看安装指南。';

  @override
  String get watchPoint2 => '在两边都打开 StrideLift';

  @override
  String get watchPoint2Body => '它们通过手机和手表之间已有的蓝牙自动同步。无需联网。';

  @override
  String get watchPoint3 => '用手表训练';

  @override
  String get watchPoint3Body => '你在手表上的训练，会在下次两边都打开时传到手机。';

  @override
  String get watchUse => '与手表同步';

  @override
  String get watchUseHint => '有手表才需要。会请求蓝牙权限';

  @override
  String get watchTurnOnBluetooth => '打开蓝牙';

  @override
  String get watchSyncNow => '立即同步';

  @override
  String get watchSearching => '正在寻找手表…';

  @override
  String get watchSearchingHint => '如果还没打开，请在手表上打开 StrideLift。';

  @override
  String get watchBluetoothOff => '蓝牙已关闭。';

  @override
  String get watchNotFound => '未找到手表。请在手表上打开 StrideLift 后重试。';

  @override
  String get watchNever => '尚未同步。';

  @override
  String watchLast(String when) {
    return '已于 $when 同步。';
  }

  @override
  String watchLastWith(String name, String when) {
    return '已于 $when 与 $name 同步。';
  }

  @override
  String get watchTip => '测试版：还没在所有手表上试过。如有问题，请在 GitHub 上告诉我们。';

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
  String get qsRow => '快捷设置磁贴';

  @override
  String get qsRowHint => '从顶部面板打开今天的训练或健身房会员卡';

  @override
  String get qsTitle => '快捷设置磁贴';

  @override
  String get qsSubtitle => '下拉快捷设置，一点就到，不用找应用';

  @override
  String get qsToday => '今天的训练';

  @override
  String get qsTodayHint => '和 NFC 贴纸一样：打开今天的安排';

  @override
  String get qsPass => '健身房会员卡';

  @override
  String qsPassHint(String name) {
    return '打开 $name，方便在门口刷卡';
  }

  @override
  String get qsPassNone => '请先添加健身房会员卡';

  @override
  String get qsRest => '休息日';

  @override
  String get qsAdd => '添加';

  @override
  String get qsAdded => '已添加';

  @override
  String get qsManual => '下拉快捷设置，点铅笔，把 StrideLift 磁贴拖到你的磁贴里。';

  @override
  String get qsPassUse => '从快捷设置打开';

  @override
  String get qsPassUseHint => '快捷设置磁贴会打开这张卡';

  @override
  String get measureAbdomen => '腹围';

  @override
  String get bfNeckBelow => '颈围（喉结下方）';

  @override
  String get bfAbdomen => '腹围（肚脐高度）';

  @override
  String get bfWaistNarrow => '腰围（最细处）';

  @override
  String get bfHipWide => '臀围（最宽处）';

  @override
  String get measureBp => '血压';

  @override
  String get measureLeft => '左';

  @override
  String get measureRight => '右';

  @override
  String get measureLeftShort => '左';

  @override
  String get measureRightShort => '右';

  @override
  String get measureOneValue => '单个数值';

  @override
  String get measureNoteHint => '备注（可选）';

  @override
  String get bpHigh => '收缩压';

  @override
  String get bpLow => '舒张压';

  @override
  String get bpPulse => '脉搏';

  @override
  String get bpPulseAdd => '+ 脉搏';

  @override
  String get autoHold => '计时组连续进行';

  @override
  String get autoHoldHint => '休息结束后，下一个计时组自动开始';

  @override
  String get recoveryTitle => '恢复';

  @override
  String get recoverySettingHint => '桑拿、冷水和呼吸，与力量训练分开';

  @override
  String get recoveryKindSauna => '桑拿';

  @override
  String get recoveryKindCold => '冷水浴';

  @override
  String get recoveryKindContrast => '冷热交替';

  @override
  String get recoveryKindBreath => '呼吸';

  @override
  String get recoveryDescSauna => '时间、温度和轮数';

  @override
  String get recoveryDescCold => '冰浴或冷水淋浴';

  @override
  String get recoveryDescContrast => '冷热交替，一轮接一轮';

  @override
  String get recoveryDescBreath => '有引导，让一切慢下来';

  @override
  String get recoveryThisWeek => '本周';

  @override
  String get recoveryHeat => '热';

  @override
  String get recoveryCold => '冷';

  @override
  String get recoveryLog => '记录';

  @override
  String get recoveryRecent => '最近';

  @override
  String get recoveryEmpty => '还没有记录。记录一次桑拿、冷水浴或几分钟呼吸练习：它与训练分开保存。';

  @override
  String get recoveryMinutes => '分钟';

  @override
  String get recoveryTemp => '温度';

  @override
  String get recoveryRounds => '轮数';

  @override
  String get recoveryAdd => '添加';

  @override
  String get recoveryNoteHint => '感觉如何？（可选）';

  @override
  String get recoveryTimer => '计时';

  @override
  String get recoveryTimerStop => '停止';

  @override
  String get recoveryDeleteTitle => '删除这条记录？';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 轮', one: '1 轮');
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return '本周 $min 分钟';
  }

  @override
  String get breathIn => '吸气';

  @override
  String get breathHold => '屏住';

  @override
  String get breathOut => '呼气';

  @override
  String get breathRest => '休息';

  @override
  String get breathBox => '方块';

  @override
  String get breathRelax => '放松';

  @override
  String get breathEven => '均匀';

  @override
  String get breathStart => '开始';

  @override
  String get breathAgain => '再来';

  @override
  String get breathDone => '完成';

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
  String get recoveryGoal => '目标';

  @override
  String get recoveryRest => '休息';

  @override
  String get recoveryStart => '开始计时';

  @override
  String get recoveryJustLog => '不计时直接记录';

  @override
  String get recoveryWhen => 'When';

  @override
  String get recoveryWhenHelp => 'When was the session?';

  @override
  String get recoveryErrFuture => 'That time hasn\'t come yet';

  @override
  String recoveryRoundOf(int n, int total) {
    return '第 $n 轮，共 $total 轮';
  }

  @override
  String get recoveryPause => '暂停';

  @override
  String get recoveryResume => '继续';

  @override
  String get recoveryNext => '下一步';

  @override
  String get recoveryFinish => '结束';

  @override
  String get recoveryOvertime => '超时';

  @override
  String get recoveryFeel => '感觉如何？';

  @override
  String get recoveryFeelLow => '更差';

  @override
  String get recoveryFeelHigh => '更好';

  @override
  String get recoveryGoalHeat => '热的目标（每周分钟）';

  @override
  String get recoveryGoalCold => '冷的目标（每周分钟）';

  @override
  String recoveryOfGoal(int min) {
    return '本周目标 $min 分钟';
  }

  @override
  String recoveryBestCold(String time) {
    return '最长冷水：$time';
  }

  @override
  String recoveryBestHold(String time) {
    return '最长屏息：$time';
  }

  @override
  String get recoveryMobility => '灵活性与拉伸';

  @override
  String get recoveryMobilityHint => '在动作库中打开拉伸';

  @override
  String get recoveryTipTitle => '开始之前';

  @override
  String get recoveryTipBody => '多喝水，感到头晕就出来，不要独自进行高强度冷水。如果有心脏或血压问题，请先咨询医生。';

  @override
  String get recoveryMinor => 'Under 18? Talk with a parent and your doctor first, and never do this alone.';

  @override
  String get recoveryTipOk => '知道了';

  @override
  String get breathRetention => '屏息';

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
    return '深呼吸 $breaths 次，然后呼气并在舒适的范围内屏住。$rounds 轮。';
  }

  @override
  String get breathRetentionSafe => '坐着或躺着进行，绝不要在水中或开车时进行。';

  @override
  String get breathFast => '深呼吸';

  @override
  String get breathHoldOut => '呼气并屏住';

  @override
  String get breathRelease => '呼吸';

  @override
  String get breathRecover => '吸气并屏住';

  @override
  String get bodyLoadSetting => '计入体重';

  @override
  String get bodyLoadSettingHint => '训练量使用你当天的体重加上额外负重（辅助动作减去辅助）。纪录仍按额外负重计算。';

  @override
  String get lengthUnitsLabel => '身体围度';

  @override
  String get workoutFullView => '完整视图';

  @override
  String routineRepeatTag(int n, int total) {
    return '第 $n 块，共 $total 块';
  }

  @override
  String get routineAddAgain => '再次添加';

  @override
  String get routineAddAgainHint => '在本次训练稍后再做一次，有自己的组';

  @override
  String get routineAddedAgain => '已再次添加到末尾';

  @override
  String get routineAddedAgainHint => '拖到你做它的位置';

  @override
  String get restGlowSetting => '休息结束时亮光';

  @override
  String get restGlowHint => '休息结束时屏幕边缘会发光，即使听不到提示音也能注意到';

  @override
  String bodyweightRatio(String x) {
    return '你的预估 1RM 是体重的 $x×';
  }

  @override
  String get healthAddReading => '添加读数';

  @override
  String get healthFromYours => '来自 Health Connect 和你自己的读数 · 最近 30 天';

  @override
  String get reportKindSummary => '概览';

  @override
  String get reportKindSummaryHint => '一眼看清这段时间：总计、纪录和平均值';

  @override
  String get reportKindTraining => '训练';

  @override
  String get reportKindTrainingHint => '给教练：每次训练及其组数、RPE 和备注';

  @override
  String get reportKindNutrition => '营养';

  @override
  String get reportKindNutritionHint => '给营养师：目标、每日总计和每一餐';

  @override
  String get reportKindFull => '全部';

  @override
  String get reportKindFullHint => '训练、营养、身体和健康，逐日记录';

  @override
  String get reportKindFullNoFoodHint => '训练、身体和健康，逐日记录';

  @override
  String get reportKickerTraining => '详细训练报告';

  @override
  String get reportKickerNutrition => '营养报告';

  @override
  String get reportKickerFull => '完整报告';

  @override
  String get reportWorkoutLog => '训练日志';

  @override
  String get reportFoodLog => '饮食日志';

  @override
  String get reportDayByDay => '逐日';

  @override
  String get reportGoalsLabel => '每日目标';

  @override
  String get reportGoalsRest => '休息日目标';

  @override
  String get reportKcalOnTarget => '热量在目标 10 % 以内的天数';

  @override
  String get reportProteinMet => '达到蛋白质目标的天数';

  @override
  String get reportDailyTotals => '每日总计';

  @override
  String get reportDateCol => '日期';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 次读数', one: '1 次读数');
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => '健康 · 每日平均';

  @override
  String get reportBodyHealth => '身体与健康';

  @override
  String get reportCopyMarkdown => '复制为 Markdown';

  @override
  String reportDetailCap(int n) {
    return '详细报告最多涵盖 $n 天，截至你选择的最后一天。';
  }

  @override
  String get nutritionCopyDay => '复制这一天';

  @override
  String get nutritionCopyFood => '仅饮食';

  @override
  String get nutritionCopyFoodHint => '餐次、食物、热量和宏量营养素';

  @override
  String get nutritionCopyAll => '整天';

  @override
  String get nutritionCopyAllHint => '还包括训练、体重和健康数据';

  @override
  String get routineGroupHint => '分组是整理训练计划的文件夹。动作仍保留在计划中。';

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
  String get trendFullView => '完整视图';

  @override
  String get trendTop => '最重的一组';

  @override
  String get trendTopAssisted => '辅助最少';

  @override
  String get trendReps => '次数最多';

  @override
  String get trendVolume => '训练量';

  @override
  String get trendTotalReps => '总次数';

  @override
  String get trendSlope => '趋势';

  @override
  String get trendFlat => '平稳';

  @override
  String trendUpMonth(String v) {
    return '每月约增加 $v';
  }

  @override
  String trendDownMonth(String v) {
    return '每月约减少 $v';
  }

  @override
  String trendUpWeek(String v) {
    return '每周约增加 $v';
  }

  @override
  String trendDownWeek(String v) {
    return '每周约减少 $v';
  }

  @override
  String get trendFlatLine => '这段时间保持平稳';

  @override
  String trendPerMonth(String v) {
    return '$v/月';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/周';
  }

  @override
  String get trendLineHint => '虚线是你的趋势。在图表上滑动可查看每一天。';

  @override
  String get trendNeedMore => '在这段时间再多记录几次才能看到趋势。';

  @override
  String get muscleGoalsHint => '你希望每块肌肉做多少个高强度组。先为所有肌肉选一个等级，再逐个微调。';

  @override
  String get muscleGoalsAll => '所有肌肉';

  @override
  String get muscleLevelKeep => '维持';

  @override
  String get muscleLevelLight => '轻量';

  @override
  String get muscleLevelStandard => '标准';

  @override
  String get muscleLevelHigh => '较高';

  @override
  String get muscleLevelMax => '很高';

  @override
  String get muscleGoalsWeek => '每周';

  @override
  String get muscleGoalsMonth => '每月';

  @override
  String get muscleGoalOff => '不练';

  @override
  String get muscleGoalReset => '与全部相同';

  @override
  String get muscleGoalsEdit => '目标';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$done/$goal';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$total 块肌肉中 $n 块达标';
  }

  @override
  String get addMusclesWidget => '添加各肌肉组数小组件';

  @override
  String get widgetHintMuscles => '本周每块肌肉的组数，以列表显示';

  @override
  String get bodyShareSetting => '体重占比';

  @override
  String get bodyShareHint => '你移动了多少体重。俯卧撑约 65 %，引体向上和深蹲 100 %。';

  @override
  String bodyShareCustom(int percent) {
    return '自定义值 · 点按恢复为 $percent %';
  }

  @override
  String get recoveryAdjust => '调整';

  @override
  String get recoverySpeedTitle => '你的恢复';

  @override
  String get recoverySpeedHint => '如果图上显示肌肉已恢复但仍然酸痛，请选择慢。';

  @override
  String get recoverySpeedLabel => '你恢复得多快';

  @override
  String get recoverySpeedFast => '快';

  @override
  String get recoverySpeedNormal => '正常';

  @override
  String get recoverySpeedSlow => '慢';

  @override
  String get recoveryHowItWorks =>
      '它会计算每组的次数、这组对你有多重（与你该动作的最佳成绩相比）以及你记录的用力程度：做到力竭的一组比保留 3 次余力的一组更累，长时间的训练也需要更久才能恢复。';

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
  String get trendChange => '这段时间的变化';

  @override
  String get trendCount => '记录数';

  @override
  String get trendLow => '最低';

  @override
  String get dayTapHint => '点按动作或时间即可修改。';

  @override
  String get forgotEndTitle => '忘记结束了？';

  @override
  String forgotEndBody(String time) {
    return '你的最后一组在 $time。如果你在那时就停了，请在那个时间结束训练，这样时长才正确。';
  }

  @override
  String forgotEndAction(String time) {
    return '在 $time 结束';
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

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get languageName => '繁體中文';

  @override
  String vsLastMonthLabel(String pct) {
    return '較上個月 $pct%';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return '等級 $level · $streak';
  }

  @override
  String get save => '儲存';

  @override
  String get cancel => '取消';

  @override
  String get cancelCaps => '取消';

  @override
  String get deleteCaps => '刪除';

  @override
  String get done => '完成';

  @override
  String get set => '設定';

  @override
  String get home => '首頁';

  @override
  String get progress => '進度';

  @override
  String get exercises => '動作';

  @override
  String get settings => '設定';

  @override
  String get today => '今天';

  @override
  String get thisWeek => '本週';

  @override
  String get recommended => '推薦';

  @override
  String get goal => '目標';

  @override
  String get volume => '訓練量';

  @override
  String get setsToday => '今日組數';

  @override
  String get prs => '紀錄';

  @override
  String get todaysFocus => '今日重點';

  @override
  String get todaysRoutine => '今日課表';

  @override
  String get startWorkout => '開始訓練';

  @override
  String get routines => '課表';

  @override
  String get tools => '工具';

  @override
  String get firstSessionHint => '選擇肌群並記錄第一次訓練';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 個動作', one: '$n 個動作');
    return '$_temp0';
  }

  @override
  String get pushDay => '推日';

  @override
  String get pullDay => '拉日';

  @override
  String get legDay => '腿部';

  @override
  String get pushFocus => '胸 · 肩 · 三頭肌';

  @override
  String get pullFocus => '背 · 二頭肌 · 斜方肌';

  @override
  String get legFocus => '股四頭肌 · 腿後肌 · 臀肌';

  @override
  String get train => '訓練';

  @override
  String get step1 => '第 1 步，共 2 步';

  @override
  String get step2 => '第 2 步，共 2 步';

  @override
  String get chooseFocus => '選擇重點';

  @override
  String get buildSession => '建立訓練';

  @override
  String get tapMuscles => '點選你想訓練的肌群，正面與背面。';

  @override
  String get continueBtn => '繼續';

  @override
  String get nothingForFocus => '此重點暫無動作';

  @override
  String get goBackPick => '返回並選擇你的資料庫中有動作的肌群。';

  @override
  String pickedHint(int n) {
    return '我們已為你安排訓練，點選即可新增或移除這 $n 個動作中的任一項。';
  }

  @override
  String get pickAnExercise => '選擇動作';

  @override
  String get searchAllExercises => '搜尋動作…';

  @override
  String get noExercisesMatch => '沒有相符的動作';

  @override
  String get createItInstead => '改為建立自己的動作';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 個動作', one: '$n 個動作');
    return '開始 · $_temp0';
  }

  @override
  String get inProgress => '進行中';

  @override
  String get paused => '已暫停';

  @override
  String get last => '上次';

  @override
  String get rest => '休息';

  @override
  String get skip => '略過';

  @override
  String get addSet => '+ 新增一組';

  @override
  String get finishSession => '結束訓練';

  @override
  String get setDone => '本組完成';

  @override
  String get nextExercise => '下一個動作';

  @override
  String get dropExerciseAction => '移除動作';

  @override
  String get restOff => '關閉';

  @override
  String get miniRest => '休息暫停與簇組休息';

  @override
  String get miniRestHint => '休息暫停或簇組之前';

  @override
  String get gymPass => '健身房通行證';

  @override
  String get gymPassEmpty => '把健身房的條碼存在這裡，進門不用拿卡';

  @override
  String get gymPassAdd => '新增通行證';

  @override
  String get gymPassScan => '拍下這個條碼';

  @override
  String get gymPassScanHint => '用手機相機';

  @override
  String get gymPassPhoto => '從照片或截圖';

  @override
  String get gymPassPhotoHint => '例如健身房 App 裡的截圖';

  @override
  String get gymPassType => '輸入號碼';

  @override
  String get gymPassTypeHint => '條碼：輸入下方印著的號碼';

  @override
  String get gymPassNotFound => '這張圖裡沒有 QR 碼。換一張更清楚的，或直接輸入號碼。';

  @override
  String get gymPassName => '健身房名稱';

  @override
  String get gymPassDefaultName => '我的健身房';

  @override
  String get gymPassCode => '號碼';

  @override
  String get gymPassFormat => '條碼類型';

  @override
  String get gymPassInvalid => '這個號碼不符合此類條碼的格式';

  @override
  String get gymPassShowHint => '對準掃描器即可，亮度會自動調高。';

  @override
  String get gymPassDeleted => '通行證已刪除';

  @override
  String get gymPassEdit => '編輯通行證';

  @override
  String get gymPassShow => '進門時出示';

  @override
  String get gymPassColor => '顏色';

  @override
  String get gymPassRescan => '重新讀取';

  @override
  String get gymPassReading => '正在讀取…';

  @override
  String get gymPassSettingHint => '個人資料裡的健身房會員卡';

  @override
  String get gymPassMember => '會員';

  @override
  String get widgetHintActivity => '你的訓練日分布圖';

  @override
  String get widgetHintStats => '本週連續天數、訓練量與次數';

  @override
  String get widgetHintBody => '你練過的肌肉';

  @override
  String get widgetHintToday => '一眼看清：今天練了嗎？';

  @override
  String get widgetHintWeek => '本週計畫，逐日顯示';

  @override
  String get supportHintBug => '在 GitHub 上告訴我哪裡出了問題';

  @override
  String get supportHintFeature => '為 App 提個想法';

  @override
  String get supportHintStar => '讓更多人找到它';

  @override
  String get supportHintCoffee => '支持開發。免費且無廣告';

  @override
  String get bodyweightNoteHint => '新增備註：感覺如何、在嘗試什麼…（選填）';

  @override
  String exerciseUnitSwitch(String unit) {
    return '此動作使用 $unit';
  }

  @override
  String get setCol => '#';

  @override
  String get repsCol => '次數';

  @override
  String weightCol(String unit) {
    return '重量 ($unit)';
  }

  @override
  String get repsTitle => '次數';

  @override
  String weightTitle(String unit) {
    return '重量 ($unit)';
  }

  @override
  String get sessionComplete => '訓練已記錄';

  @override
  String get finishHeadlinePr => '新的個人紀錄';

  @override
  String get finishHeadlineGoal => '已達成本週目標';

  @override
  String get finishHeadlineStreak => '連續紀錄保持中';

  @override
  String get finishHeadlineDefault => '又完成一次訓練';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(prs, locale: localeName, other: '$prs 個動作', one: '1 個動作');
    return '你在 $_temp0中舉出了新高。已記錄下來。';
  }

  @override
  String get finishBodyGoal => '你已完成本週預定的訓練次數。';

  @override
  String finishBodyStreak(int streak) {
    return '連續 $streak 天。最難的是不要停下來。';
  }

  @override
  String get finishBodyDefault => '已記錄並計入。持續才會帶來進步。';

  @override
  String get vsLastTime => '與上次相比';

  @override
  String get firstTime => '首次記錄';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 個新紀錄', one: '$n 個新紀錄');
    return '$_temp0';
  }

  @override
  String get duration => '時長';

  @override
  String get setsCaps => '組數';

  @override
  String exerciseXofY(int i, int n) {
    return '動作 $i/$n';
  }

  @override
  String get decrease => '減少';

  @override
  String get increase => '增加';

  @override
  String markSet(int n) {
    return '將第 $n 組標記為完成';
  }

  @override
  String get pauseWorkout => '暫停訓練';

  @override
  String get resumeWorkout => '繼續訓練';

  @override
  String get discardTitle => '捨棄這次訓練？';

  @override
  String get discardBody => '這次訓練的組數資料將會遺失。';

  @override
  String get keepTraining => '繼續訓練';

  @override
  String get discard => '捨棄';

  @override
  String get notifRestChannel => '休息計時器';

  @override
  String get notifRestChannelWhy => '在組間休息結束時通知你';

  @override
  String get notifAlertChannel => '休息計時器（提醒）';

  @override
  String get notifAlertChannelWhy => '休息一結束就顯示橫幅提醒';

  @override
  String get restOverTitle => '休息結束';

  @override
  String get restOverBody => '繼續吧，下一組在等你。';

  @override
  String get allTimeSessions => '訓練';

  @override
  String get allTimeTime => '時間';

  @override
  String get allTimeSets => '組數';

  @override
  String get consistency => '持續性';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '已記錄 $n 次訓練', one: '已記錄 $n 次訓練');
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    return '連續 $n 天';
  }

  @override
  String get bodyweight => '體重';

  @override
  String get logBodyweight => '記錄體重';

  @override
  String get trackWeight => '追蹤你的體重變化';

  @override
  String get muscleMap => '肌肉地圖';

  @override
  String get bodyMap => '身體圖';

  @override
  String get days7 => '7 天';

  @override
  String get days30 => '30 天';

  @override
  String get days90 => '90 天';

  @override
  String get days365 => '1 年';

  @override
  String get daysAll => '全部';

  @override
  String get weeklyAvgTitle => '每週平均';

  @override
  String weekOfDate(String date) {
    return '$date 那週';
  }

  @override
  String weightChangeRange(String change) {
    return '這段時間 $change';
  }

  @override
  String get heatLow => '未訓練';

  @override
  String get heatHigh => '最大訓練量';

  @override
  String get muscleMapEmpty => '記錄一次訓練後，你的身體會在這裡開始亮起。';

  @override
  String get muscleMapHint => '點選肌肉查看訓練情況。';

  @override
  String muscleMapBehind(String names) {
    return '落後：$names';
  }

  @override
  String ofTarget(int pct) {
    return '目標的 $pct%';
  }

  @override
  String get muscleSplit => '肌群分布';

  @override
  String get personalRecords => '個人紀錄';

  @override
  String get strength1rm => '力量 · 估算 1RM';

  @override
  String get strengthEmpty => '同一動作記錄兩次後，力量曲線會顯示在這裡。';

  @override
  String oneRmEst(String w) {
    return '估算 1RM：$w';
  }

  @override
  String get restDayShort => '休息日';

  @override
  String get restDay => '休息日，沒有紀錄。';

  @override
  String get delete => '刪除';

  @override
  String get deleteEntry => '刪除此紀錄？';

  @override
  String deleteEntryBody(String name) {
    return '「$name」會從這一天、紀錄與圖表中移除。';
  }

  @override
  String get bodyweightHistory => '歷史';

  @override
  String get exercisesCaps => '動作';

  @override
  String get timeCaps => '時間';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '資料庫中有 $n 個動作', one: '資料庫中有 $n 個動作');
    return '$_temp0';
  }

  @override
  String get searchExercises => '搜尋動作';

  @override
  String get muscleFilter => '肌群';

  @override
  String get levelFilter => '等級';

  @override
  String get kindLabel => '類型';

  @override
  String get kindStrength => '力量';

  @override
  String get kindCalisthenics => '自重訓練';

  @override
  String get kindCardio => '有氧';

  @override
  String get kindStretch => '伸展';

  @override
  String get newExercise => '新增動作';

  @override
  String get exerciseName => '動作名稱';

  @override
  String get equipmentLabel => '器材';

  @override
  String get addExercise => '新增動作';

  @override
  String get advanced => '進階';

  @override
  String get demoMedia => '示範';

  @override
  String get addMedia => '新增媒體';

  @override
  String get mediaHint => '圖片、GIF 或影片';

  @override
  String get changeMedia => '變更';

  @override
  String get videoSelected => '已選擇影片';

  @override
  String get favouritesOnly => '收藏';

  @override
  String get noFavouritesYet => '尚無收藏';

  @override
  String get noFavouritesHint => '點選動作旁的星號即可收藏在這裡。';

  @override
  String get clearFilters => '清除篩選條件';

  @override
  String get quickAddAmount => '吃了多少';

  @override
  String get homeCardsTitle => '首頁卡片';

  @override
  String get homeCardsHint => '開啟的內容會顯示在首頁';

  @override
  String get homeCardFocus => '今天';

  @override
  String get homeCardSteps => '步數';

  @override
  String get homeCardWeek => '本週';

  @override
  String get homeCardRoutines => '訓練計畫';

  @override
  String get homeCardRecommended => '推薦';

  @override
  String get textSizeSetting => '文字大小';

  @override
  String get textSizeSmall => '小';

  @override
  String get textSizeNormal => '標準';

  @override
  String get textSizeLarge => '大';

  @override
  String get textSizeHint => '在手機文字大小之上再調整';

  @override
  String get calmMotionSetting => '減少動畫';

  @override
  String get calmMotionHint => '頁面出現時不再滑入';

  @override
  String get dishArchive => '封存';

  @override
  String get dishUnarchive => '還原';

  @override
  String get dishArchivedToast => '料理已封存';

  @override
  String get filterShowLabel => '顯示';

  @override
  String get noExercisesFound => '找不到動作';

  @override
  String get noExercisesHint => '試試其他搜尋方式或清除篩選條件。';

  @override
  String get personalRecord => '個人紀錄';

  @override
  String get history => '歷史';

  @override
  String get noHistory => '尚無訓練紀錄。進行這個動作以建立歷史資料。';

  @override
  String get notes => '筆記';

  @override
  String get notePlaceholder => '提示、設定、感受…';

  @override
  String notHere(String gear, String place) {
    return '$place 沒有 $gear';
  }

  @override
  String get notHereWhy => '換成你今天真的能使用的器材。';

  @override
  String get altHere => '你在這裡可以做的';

  @override
  String get places => '我的地點';

  @override
  String get placesHint => '設定每個地點有哪些器材，資料庫就只會顯示你實際能做的動作。';

  @override
  String get placeAll => '任何地方';

  @override
  String get placeNew => '新增地點';

  @override
  String get placeNamePlaceholder => '家、健身房、公園…';

  @override
  String get placeGearLabel => '可用器材';

  @override
  String placeExercises(int n) {
    return '這裡有 $n 個動作';
  }

  @override
  String get placeEmptyTitle => '隨時隨地訓練';

  @override
  String get placeEmptyBody => '地點就是你在那裡擁有的器材清單。先選一個開始，之後可再編輯。';

  @override
  String get placeDeleteTitle => '刪除地點';

  @override
  String get placeDeleteBody => '只會刪除地點，你的動作與訓練會保留。';

  @override
  String get placeGym => '健身房';

  @override
  String get placeHome => '家';

  @override
  String get placeOutdoors => '戶外';

  @override
  String get placeFilterLabel => '地點';

  @override
  String get noGearOnly => '無器材';

  @override
  String placeActive(String name) {
    return '在 $name 訓練';
  }

  @override
  String get journal => '日誌';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 則筆記', one: '1 則筆記', zero: '沒有筆記');
    return '$_temp0';
  }

  @override
  String get noteKindNote => '筆記';

  @override
  String get noteKindPlan => '計畫';

  @override
  String get noteKindDone => '成功';

  @override
  String get noteKindPain => '不適';

  @override
  String get noteFilterAll => '全部';

  @override
  String get newNote => '新增筆記';

  @override
  String get editNote => '編輯筆記';

  @override
  String get addNote => '新增筆記';

  @override
  String get noteEmptyTitle => '尚無任何筆記';

  @override
  String get noteEmptyBody => '記錄提示、下次計畫、訓練感受，想的話也可附上照片或影片。';

  @override
  String get noteNoneForExercise => '此動作尚無筆記。';

  @override
  String get noteKindLabel => '類型';

  @override
  String get noteTextLabel => '筆記';

  @override
  String get noteDateLabel => '日期';

  @override
  String get noteExerciseLabel => '動作';

  @override
  String get noteMediaLabel => '照片與影片';

  @override
  String get noteGeneral => '無動作';

  @override
  String get noteAttach => '附加';

  @override
  String get noteRemoveMedia => '移除附件';

  @override
  String get deleteNoteTitle => '刪除筆記';

  @override
  String get deleteNoteBody => '筆記及所有附件將永久刪除。';

  @override
  String get noteToday => '今天';

  @override
  String get noteYesterday => '昨天';

  @override
  String get noteAllNotes => '所有筆記';

  @override
  String get noteCalendar => '日曆';

  @override
  String get noteNoneOnDay => '這一天沒有任何筆記';

  @override
  String get noteAddOnDay => '為這一天新增筆記';

  @override
  String get notePrevMonth => '上個月';

  @override
  String get noteNextMonth => '下個月';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '本月 $n 則筆記',
      one: '本月 1 則筆記',
      zero: '本月沒有筆記',
    );
    return '$_temp0';
  }

  @override
  String get measures => '身體尺寸';

  @override
  String get measuresHint => '從頸部到小腿，不只看槓鈴，也觀察身體的變化。';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 筆測量', one: '1 筆測量', zero: '沒有測量');
    return '$_temp0';
  }

  @override
  String get measureNoneYet => '尚未測量';

  @override
  String get measureHistory => '歷史';

  @override
  String get measureNeck => '頸部';

  @override
  String get measureShoulders => '肩';

  @override
  String get measureChest => '胸圍';

  @override
  String get measureArm => '手臂';

  @override
  String get measureForearm => '前臂';

  @override
  String get measureWaist => '腰圍';

  @override
  String get measureHips => '臀圍';

  @override
  String get measureThigh => '大腿';

  @override
  String get measureCalf => '小腿';

  @override
  String get measureBodyfat => '體脂';

  @override
  String get timeline => '時間軸';

  @override
  String get hidePhotos => '隱藏照片';

  @override
  String get showPhotos => '顯示照片';

  @override
  String get timelineHint => '相同姿勢、相同地點、相同光線。一年後你會難以置信。';

  @override
  String get timelineEmptyTitle => '第一張照片會開始追蹤';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 張照片', one: '1 張照片', zero: '沒有照片');
    return '$_temp0';
  }

  @override
  String get poseFront => '正面';

  @override
  String get poseSide => '側面';

  @override
  String get poseBack => '背面';

  @override
  String get photoEvery => '提醒我';

  @override
  String photoEveryDays(int n) {
    return '每 $n 天';
  }

  @override
  String get photoEveryOff => '永不';

  @override
  String get timelineEvery => '每隔以下天數分組';

  @override
  String get custom => '自訂';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '距下一張照片還有 $n 天', one: '下一張照片是明天');
    return '$_temp0';
  }

  @override
  String get photoDueNow => '該拍照片了，今天拍一張吧';

  @override
  String get addTodayPhotos => '新增今天的照片';

  @override
  String posePhoto(String pose) {
    return '$pose照片';
  }

  @override
  String get compare => '比較';

  @override
  String get compareNeedTwo => '在不同的兩天拍攝相同姿勢，就能在這裡比較。';

  @override
  String dayNumber(int n) {
    return '第 $n 天';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '相隔 $n 天',
      one: '相隔 1 天',
      zero: '同一天',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => '刪除這一天';

  @override
  String get deleteDayBody => '這一天的照片也會永久刪除。';

  @override
  String get timelinePhotos => '照片';

  @override
  String get timelineBody => '肌肉地圖';

  @override
  String get timelineBodyEmpty => '記錄訓練後，肌肉地圖會開始填滿，不需要照片。';

  @override
  String get timelineBodyHint => '由你自己的組數資料建立，不會上傳任何內容。';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 次訓練', one: '1 次訓練', zero: '沒有訓練');
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => '進度照片';

  @override
  String get notifPhotoChannelWhy => '到下一張進度照片時間時提醒你。';

  @override
  String get notifPhotoTitle => '該拍進度照片了';

  @override
  String notifPhotoBody(int n) {
    return '距上一張已 $n 天。相同姿勢、相同光線。';
  }

  @override
  String get share => '分享';

  @override
  String get sharePick => '你想顯示什麼？';

  @override
  String get shareStreak => '連續紀錄與持續性';

  @override
  String get shareBody => '訓練肌群';

  @override
  String get shareCompare => '之前 / 之後';

  @override
  String get shareHint => '卡片在你的手機上建立。直到你選擇傳送位置前，任何內容都不會離開手機。';

  @override
  String get shareFailed => '無法建立卡片';

  @override
  String get shareWeekOf => '最近 7 天';

  @override
  String get shareStreakLabel => '連續天數';

  @override
  String get shareSessionsLabel => '訓練';

  @override
  String get shareVolumeLabel => '訓練量';

  @override
  String get restForExercise => '此動作的休息';

  @override
  String get restUsingDefault => '使用預設時間';

  @override
  String get restCustom => '僅此動作';

  @override
  String get setType => '組別類型';

  @override
  String get setTypeNormal => '正式組';

  @override
  String get setTypeWarmup => '暖身';

  @override
  String get setTypeDrop => '遞減組';

  @override
  String get setTypeFailure => '力竭';

  @override
  String get addWarmup => '暖身';

  @override
  String platesPerSide(String plates) {
    return '每側：$plates';
  }

  @override
  String get howTo => '如何進行';

  @override
  String get similar => '類似';

  @override
  String get primaryLabel => '主要';

  @override
  String get secondaryLabel => '次要';

  @override
  String get none => '無';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 組', one: '$n 組');
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return '訓練量 $v';
  }

  @override
  String get weeklyPlan => '每週計畫';

  @override
  String get yourRoutines => '你的課表';

  @override
  String get noRoutines => '尚無課表。建立一個並加入你的動作。';

  @override
  String get newRoutine => '新增課表';

  @override
  String get routineName => '課表名稱';

  @override
  String get schedule => '排程';

  @override
  String get addFromList => '從下方清單新增動作。';

  @override
  String get addExercises => '新增動作';

  @override
  String get deleteRoutine => '刪除此課表？';

  @override
  String exercisesWithCount(int n) {
    return '動作 · $n';
  }

  @override
  String setDay(String day) {
    return '設定 $day';
  }

  @override
  String get newRoutineName => '新增課表';

  @override
  String get dragToReorder => '拖曳帶點的把手調整順序，這就是你的訓練順序。';

  @override
  String reorderHandle(String name) {
    return '重新排序 $name';
  }

  @override
  String get removeFromRoutine => '從課表移除';

  @override
  String get dropExercise => '移除此動作？';

  @override
  String dropExerciseBody(String name) {
    return '「$name」會從這次訓練移除。已記錄的內容不會遺失。';
  }

  @override
  String get drop => '移除';

  @override
  String get resetData => '刪除我的所有資料';

  @override
  String get resetTitle => '全部刪除？';

  @override
  String get resetBody => '訓練、紀錄、課表、筆記與個人檔案都會刪除。此操作無法復原，如有需要請先匯出備份。';

  @override
  String get resetConfirm => '全部刪除';

  @override
  String get resetDone => '所有資料已刪除';

  @override
  String get support => '支援';

  @override
  String get reportBug => '回報錯誤';

  @override
  String get requestFeature => '建議功能';

  @override
  String get starOnGithub => '在 GitHub 給星';

  @override
  String get buyCoffee => '請我喝咖啡';

  @override
  String get cantOpenLink => '無法開啟連結';

  @override
  String get theme => '主題';

  @override
  String get darkTheme => '深色';

  @override
  String get lightTheme => '淺色';

  @override
  String get amoledTheme => 'AMOLED 純黑';

  @override
  String get editDuration => '訓練時長';

  @override
  String get sessionName => '訓練名稱';

  @override
  String get nameWorkout => '取個名字';

  @override
  String get sessionNameHint => '例如：腿、推、全身';

  @override
  String get secondaryPickHint => '點選這個動作還會鍛鍊到的其他肌肉。';

  @override
  String get languageLabel => '語言';

  @override
  String get unitsLabel => '單位';

  @override
  String get restTimer => '休息計時器';

  @override
  String get alarmBlockedTitle => '通知已關閉';

  @override
  String get alarmBlockedBody => '螢幕鎖定時休息鬧鐘不會響';

  @override
  String get alarmBlockedAction => '開啟';

  @override
  String get alarmSound => '鬧鐘聲音';

  @override
  String get alarmDefaultName => '預設';

  @override
  String get alarmSoundHint => '使用自己的聲音，最長 15 秒';

  @override
  String get alarmChoose => '選擇聲音…';

  @override
  String get alarmPreview => '播放目前聲音';

  @override
  String get alarmReset => '重設為預設聲音';

  @override
  String get alarmTooLong => '這個聲音超過 15 秒';

  @override
  String get alarmInvalid => '無法讀取此音訊檔案';

  @override
  String alarmChanged(String name) {
    return '鬧鐘聲音設為「$name」';
  }

  @override
  String get alarmChangedDefault => '已恢復預設聲音';

  @override
  String get addActivityWidget => '新增活動小工具';

  @override
  String get addStatsWidget => '新增統計小工具';

  @override
  String get pinUnsupported => '請從啟動器的小工具選單加入';

  @override
  String get background => '背景';

  @override
  String get bgNone => '無';

  @override
  String get bgDots => '圓點';

  @override
  String get bgGrid => '格線';

  @override
  String get exportCsv => '匯出訓練（CSV）';

  @override
  String get exportBackup => '匯出備份（ZIP）';

  @override
  String get importBackup => '匯入備份';

  @override
  String get importHint => '選擇從 StrideLift 匯出的 .zip 備份（或舊版 .json）。目前資料（包括媒體）將被取代。';

  @override
  String get import => '匯入';

  @override
  String get chooseFile => '選擇檔案';

  @override
  String get importFromApp => '從其他應用程式匯入';

  @override
  String get importUnknownFormat => '此檔案需要包含日期、動作、次數與重量欄位';

  @override
  String get importZipNoWeights => '此 ZIP 中沒有體重檔案';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '已匯入 $n 筆體重紀錄', one: '已匯入 $n 筆體重紀錄');
    return '$_temp0';
  }

  @override
  String get importReadFailed => '無法讀取此檔案';

  @override
  String get importUnitTitle => '這個檔案使用哪種單位？';

  @override
  String get importUnitBody => '此匯出檔未標示重量單位。';

  @override
  String get importNothing => '沒有新的內容可匯入';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '已匯入 $n 次訓練', one: '已匯入 $n 次訓練');
    return '$_temp0';
  }

  @override
  String get aboutGymmane => '關於 StrideLift';

  @override
  String get yourProfile => '你的個人檔案';

  @override
  String get autofills => '自動填入計算器';

  @override
  String get onbUnitsWhy => '用於重量、圍度與距離。可隨時在設定中變更。';

  @override
  String get nameLabel => '姓名';

  @override
  String get sexLabel => '性別';

  @override
  String get macroProtein => '蛋白質';

  @override
  String get macroCarbs => '碳水化合物';

  @override
  String get macroFat => '脂肪';

  @override
  String get male => '男性';

  @override
  String get female => '女性';

  @override
  String get ageLabel => '年齡';

  @override
  String get heightLabel => '身高';

  @override
  String get weightLabel => '體重';

  @override
  String get weeklyGoal => '每週目標';

  @override
  String get activityLabel => '活動量';

  @override
  String get addPhoto => '新增照片';

  @override
  String get removePhoto => '移除照片';

  @override
  String get takePhoto => '拍照';

  @override
  String get chooseGallery => '從相簿選擇';

  @override
  String get backupImported => '備份已匯入';

  @override
  String get backupFailed => '無法讀取此備份';

  @override
  String get nothingToExport => '尚無可匯出的內容，請先記錄一次訓練';

  @override
  String calculatorsCount(int n) {
    return '$n 個訓練計算器';
  }

  @override
  String get result => '結果';

  @override
  String get weightLifted => '舉起重量';

  @override
  String get repsPerformed => '完成次數';

  @override
  String get neck => '頸部';

  @override
  String get waist => '腰圍';

  @override
  String get hip => '臀圍（女性）';

  @override
  String get targetWeight => '目標體重';

  @override
  String get workingWeight => '訓練重量';

  @override
  String get activityLevel => '活動等級';

  @override
  String get barWeight => '槓鈴重量';

  @override
  String get perSide => '每側';

  @override
  String get justTheBar => '只有槓鈴桿。';

  @override
  String perSideCount(int n) {
    return '每側 × $n';
  }

  @override
  String get toolNameRm => '1RM';

  @override
  String get toolNameBmi => 'BMI';

  @override
  String get toolNameCal => '卡路里';

  @override
  String get toolNameBf => '體脂';

  @override
  String get toolNamePlate => '槓片';

  @override
  String get toolNameWarmup => '暖身';

  @override
  String get toolTitleRm => '1RM 計算器';

  @override
  String get toolTitleBmi => 'BMI 計算器';

  @override
  String get toolTitleCal => '卡路里與宏量營養素';

  @override
  String get toolTitleBf => '體脂率';

  @override
  String get toolTitlePlate => '槓片計算器';

  @override
  String get toolTitleWarmup => '暖身組';

  @override
  String get toolHintRm => '估算單次最大重量（Epley 公式）';

  @override
  String get toolHintCal => '估算每日維持所需熱量';

  @override
  String get toolHintBf => '依美國海軍法估算';

  @override
  String get toolHintPlate => '槓鈴總重量';

  @override
  String get toolHintWarmup => '目標訓練重量';

  @override
  String get toolDescRm => '估算單次最大重量';

  @override
  String get toolDescBmi => '身體質量指數';

  @override
  String get toolDescCal => '卡路里與宏量營養素';

  @override
  String get toolDescBf => '體脂百分比';

  @override
  String get toolDescPlate => '槓片計算器';

  @override
  String get toolDescWarmup => '漸進暖身組';

  @override
  String get bmiUnderweight => '體重過輕';

  @override
  String get bmiNormal => '正常體重';

  @override
  String get bmiOverweight => '過重';

  @override
  String get bmiObese => '肥胖';

  @override
  String get actSedentary => '久坐';

  @override
  String get actLight => '輕度';

  @override
  String get actActive => '活躍';

  @override
  String get actModerate => '中等';

  @override
  String get muscleChest => '胸';

  @override
  String get muscleBack => '背';

  @override
  String get muscleLowerBack => '下背';

  @override
  String get muscleShoulders => '肩';

  @override
  String get muscleBiceps => '二頭肌';

  @override
  String get muscleTriceps => '三頭肌';

  @override
  String get muscleForearm => '前臂';

  @override
  String get muscleTrapezius => '斜方肌';

  @override
  String get muscleAbdomen => '腹肌';

  @override
  String get muscleObliques => '腹斜肌';

  @override
  String get muscleQuads => '股四頭肌';

  @override
  String get muscleHamstrings => '腿後肌';

  @override
  String get muscleGlutes => '臀肌';

  @override
  String get muscleCalves => '小腿';

  @override
  String get mgChest => '胸';

  @override
  String get mgBack => '背';

  @override
  String get mgLegs => '腿部';

  @override
  String get mgShoulders => '肩';

  @override
  String get mgArms => '手臂';

  @override
  String get mgCore => '核心';

  @override
  String get equipBarbell => '槓鈴';

  @override
  String get equipDumbbell => '啞鈴';

  @override
  String get equipCable => '滑輪';

  @override
  String get equipMachine => '機械';

  @override
  String get equipBodyweight => '自體重量';

  @override
  String get equipWeighted => '負重';

  @override
  String get equipBand => '彈力帶';

  @override
  String get equipKettlebell => '壺鈴';

  @override
  String get equipRings => '吊環';

  @override
  String get equipOther => '其他';

  @override
  String get diffBeginner => '初學者';

  @override
  String get diffAdvanced => '進階';

  @override
  String get diffIntermediate => '中階';

  @override
  String get about => '關於';

  @override
  String version(String v) {
    return '版本 $v';
  }

  @override
  String get freeForever => '永久免費';

  @override
  String get freeForeverWhy => '無訂閱、無廣告、沒有付費鎖定功能。';

  @override
  String get yoursToTake => '資料屬於你';

  @override
  String get yoursToTakeWhy => '隨時匯出為 CSV，並可一次刪除所有資料。';

  @override
  String get whatsInside => '內容';

  @override
  String exercisesInside(int n) {
    return '$n 個動作';
  }

  @override
  String get exercisesInsideWhy => '每個動作都有動畫與逐步說明。';

  @override
  String get calculatorsInside => '10 個計算器';

  @override
  String get calculatorsInsideWhy => '1RM、槓片、BMI、卡路里、體脂、FFMI、暖身、RPE 重量與 DOTS、Wilks 力量評分，全都基於公開公式。';

  @override
  String get mathInside => '透明計算';

  @override
  String get mathInsideWhy => '訓練量、紀錄與組數都依你的資料計算，沒有只是裝飾的數字。';

  @override
  String get streakCaps => '連續';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '天', one: '天');
    return '$_temp0';
  }

  @override
  String get reset => '重設';

  @override
  String get welcomeKicker => '歡迎使用';

  @override
  String get welcomeStart => '開始';

  @override
  String onbStep(int i, int n) {
    return '第 $i 步，共 $n 步';
  }

  @override
  String get onbNameTitle => '我們該怎麼稱呼你？';

  @override
  String get onbNameHint => '你的名字';

  @override
  String get onbPhotoAdd => '新增照片';

  @override
  String get onbPhotoChange => '更換照片';

  @override
  String get onbPhotoTitle => '替你的個人檔案配張頭像';

  @override
  String get onbPhotoLater => '稍後';

  @override
  String get onbBodyTitle => '一些數據';

  @override
  String get onbBodyWhy => '這些資料用於計算器，你可以隨時在設定中修改。';

  @override
  String get onbGoalTitle => '你多久訓練一次？';

  @override
  String get onbGoalWhy => '設定每週目標。請務實，不要過度勉強。';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '每週 $n 次訓練', one: '每週 $n 次訓練');
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => '公斤還是磅？';

  @override
  String get next => '下一步';

  @override
  String get back => '返回';

  @override
  String get skip2 => '略過';

  @override
  String get madeWithLoveBy => '用心製作';

  @override
  String get sourceCode => '原始碼';

  @override
  String get suggested => '建議';

  @override
  String get results => '結果';

  @override
  String get noMatches => '沒有符合此搜尋的動作。';

  @override
  String get tapToEdit => '點選鉛筆修正紀錄，或點垃圾桶刪除。';

  @override
  String get editEntry => '編輯';

  @override
  String get editEntryHint => '修正任何一組的次數或重量。';

  @override
  String get removeSet => '刪除本組';

  @override
  String get continueWorkout => '繼續';

  @override
  String get continueWorkoutBody => '訓練會以已勾選的組數繼續。再次完成後，會以原始日期儲存。';

  @override
  String get addBodyWidget => '新增肌肉地圖小工具';

  @override
  String get repsOnly => '僅次數';

  @override
  String get repsOnlyHint => '此動作不記錄重量。';

  @override
  String get eachSide => '左右各一次';

  @override
  String get eachSideHint => '計時器每側各跑一次，兩側都做完後才開始休息。';

  @override
  String get useDefaultArt => '恢復預設插圖';

  @override
  String daysShort(int n) {
    return '$n 天';
  }

  @override
  String get focusCard => '今日重點';

  @override
  String get autoAdvance => '自動前往下一個';

  @override
  String get keepScreenOn => '訓練時保持螢幕開啟';

  @override
  String get lockWorkout => '鎖定螢幕';

  @override
  String get unlockWorkout => '解鎖';

  @override
  String get holdToUnlock => '長按以解鎖';

  @override
  String get liveChannel => '訓練進行中';

  @override
  String get liveChannelWhy => '訓練時顯示目前的動作、組數和休息計時';

  @override
  String liveSet(int n, int total) {
    return '第 $n 組，共 $total 組';
  }

  @override
  String get liveResting => '休息中';

  @override
  String get liveAllDone => '所有組數已完成';

  @override
  String get autoAdvanceHint => '最後一組後進入下一個';

  @override
  String get placePlates => '槓片與槓鈴桿';

  @override
  String get platesAll => '全部可用';

  @override
  String platesOwned(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 種尺寸', one: '$n 種尺寸');
    return '$_temp0';
  }

  @override
  String get platePairs => '對數';

  @override
  String plateAchievable(String w) {
    return '最接近的可用重量：$w';
  }

  @override
  String get autoWarmup => '從暖身組開始';

  @override
  String get autoWarmupHint => '開啟訓練時加入漸進暖身組。';

  @override
  String get trainReminder => '訓練提醒';

  @override
  String get trainReminderHint => '在這個時間提醒你，但只會在課表排定的日子提醒。';

  @override
  String get reminderExactTime => '精確時間';

  @override
  String get toastSoundSetting => '提示音';

  @override
  String get toastSoundHint => '每則提示一聲輕響';

  @override
  String get notifTrainChannel => '訓練提醒';

  @override
  String get notifTrainChannelWhy => '在你安排的日子提醒你訓練。';

  @override
  String get notifTrainTitle => '該訓練了';

  @override
  String get notifTrainBody => '你的課表在等你。';

  @override
  String get planIntro => '請只使用此清單中的動作為我建立訓練課表。';

  @override
  String get planFormat => '只以 JSON 回覆，格式如下：';

  @override
  String get planNothing => '此檔案中的動作都與你的資料庫不符';

  @override
  String get planFailed => '這個檔案不是 StrideLift 能讀取的課表';

  @override
  String get routineGroup => '群組';

  @override
  String get newGroup => '新增群組';

  @override
  String get noGroup => '無群組';

  @override
  String get groupNameHint => '推 / 拉 / 腿、5×5…';

  @override
  String get filters => '篩選條件';

  @override
  String get setsPlannedHint => '為每個動作選擇需要的組數。訓練開啟時會全部準備好。';

  @override
  String get nextTime => '下次';

  @override
  String get nextHold => '維持相同重量，直到完成所有次數';

  @override
  String get bgPhoto => '你的照片';

  @override
  String get bgPhotoPick => '選擇照片';

  @override
  String get bgPhotoChange => '變更照片';

  @override
  String get bgPhotoRemove => '移除照片';

  @override
  String get bgDim => '變暗程度';

  @override
  String get dimSoft => '輕微';

  @override
  String get dimMedium => '中等';

  @override
  String get dimStrong => '強烈';

  @override
  String get bgPhotoHint => '它會顯示在整個介面背後，並加深以保持可讀性。';

  @override
  String get reminderSmart => '智慧';

  @override
  String get reminderFixed => '固定時間';

  @override
  String get reminderSmartHint => '它會使用你實際訓練的日子與時間；如果當天已訓練，就不再提醒。';

  @override
  String get reminderSmartEmpty => '再記錄幾次訓練，讓它學習你的習慣。';

  @override
  String habitFocus(String day) {
    return '你通常在 $day 訓練的內容';
  }

  @override
  String get duplicateRoutine => '複製課表';

  @override
  String copySuffix(String name) {
    return '$name（副本）';
  }

  @override
  String get saveAsRoutine => '儲存為課表';

  @override
  String get savedAsRoutine => '已儲存為課表';

  @override
  String get templates => '現成課表';

  @override
  String get templatesHint => '以你的資料庫建立的經典課表，之後所有內容都可修改。';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '已新增 $n 個課表', one: '已新增 $n 個課表');
    return '$_temp0';
  }

  @override
  String get tplFullbody => '每週三次全身訓練，非常適合入門。';

  @override
  String get tplPpl => '推、拉、腿。每週三天或六天。';

  @override
  String get tplArnold => '胸背、肩臂、腿。經典六天分化。';

  @override
  String get tplUpperlower => '上半身與下半身，每週四天。';

  @override
  String get tplStronglifts => '兩套五組五次的訓練交替進行。';

  @override
  String get tplStartingstrength => '每次訓練都有深蹲，兩套訓練交替進行。';

  @override
  String get tplHome => '只需要引體向上桿與地板。';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 天', one: '$n 天');
    return '$_temp0';
  }

  @override
  String get logRpe => '記錄用力程度（RPE）';

  @override
  String get rpeHint => '10 = 無法再做一次；8 = 約還能做兩次。';

  @override
  String get superset => '超級組';

  @override
  String get supersetLink => '與下一個連接';

  @override
  String get supersetUnlink => '與下一個斷開';

  @override
  String get supersetHint => '連接的動作之間不休息，直接進入下一個動作。';

  @override
  String get jumpSet => '跳組';

  @override
  String get jumpSetHint => '每個串聯動作之後也休息，然後再做下一個。';

  @override
  String get jumpSetLink => '設為跳組';

  @override
  String get aiRoutine => 'AI 課表';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '有 $n 個名稱不在你的資料庫',
      one: '有 1 個名稱不在你的資料庫',
    );
    return '$_temp0';
  }

  @override
  String get importApps => '支援的應用程式';

  @override
  String get importOtherCsv => '任何包含日期、動作、次數與重量的 CSV';

  @override
  String get importAskApp => '需要其他應用程式？請求加入支援';

  @override
  String get awardFirstStepName => '第一步';

  @override
  String get awardFirstStepLine => '歡迎來到 StrideLift。這個送給你。';

  @override
  String get awardFirstWorkoutName => '第一次訓練';

  @override
  String get awardFirstWorkoutLine => '第一次已記錄。這是最難的一次。';

  @override
  String get awardFirstRoutineName => '第一個課表';

  @override
  String get awardFirstRoutineLine => '現在你有一個可以持續回來執行的計畫。';

  @override
  String get awardFirstRecordName => '第一個紀錄';

  @override
  String get awardFirstRecordLine => '你在一個動作中刷新了最佳成績。';

  @override
  String get awardStreak3Name => '連續三天';

  @override
  String get awardStreak3Line => '連續三天。就是這樣開始的。';

  @override
  String get awardTonne1Name => '一噸';

  @override
  String get awardTonne1Line => '所有組數累計舉起一千公斤。';

  @override
  String get awardSets100Name => '一百組';

  @override
  String get awardSets100Line => '完成一百組，一組一組累積而來。';

  @override
  String get awardHours10Name => '十小時';

  @override
  String get awardHours10Line => '累積訓練十小時。';

  @override
  String get awardWorkouts50Name => '五十次訓練';

  @override
  String get awardWorkouts50Line => '你已完成五十次訓練。';

  @override
  String get awardHours50Name => '五十小時';

  @override
  String get awardHours50Line => '花了五十小時訓練。';

  @override
  String get awardsTitle => '獎牌';

  @override
  String get yearTitle => '你的年度';

  @override
  String get yearBestMonth => '最佳月份';

  @override
  String get yearMonths => '個月';

  @override
  String get awardSpinHint => '滑動獎牌讓它旋轉';

  @override
  String get awardUnlocked => '解鎖新成就';

  @override
  String get awardNice => '很棒！';

  @override
  String get awardSaveImage => '儲存圖片';

  @override
  String get awardSaved => '已儲存到相簿';

  @override
  String get awardStreak7Name => '七天';

  @override
  String get awardStreak7Line => '整整一週，一天都沒漏掉。';

  @override
  String get awardStreak30Name => '三十天';

  @override
  String get awardStreak30Line => '連續一個月。現在已成為習慣。';

  @override
  String get awardWorkouts100Name => '一百次訓練';

  @override
  String get awardWorkouts100Line => '從頭到尾記錄一百次訓練。';

  @override
  String get awardTonnes100Name => '一百噸';

  @override
  String get awardTonnes100Line => '你累積舉起的重量達到 100,000 公斤。';

  @override
  String get awardSets1000Name => '一千組';

  @override
  String get awardSets1000Line => '一組一組累積到一千。';

  @override
  String get profile => '個人檔案';

  @override
  String get editProfile => '編輯個人檔案';

  @override
  String get pickBadge => '徽章';

  @override
  String get statWorkouts => '訓練';

  @override
  String get statTrained => '訓練';

  @override
  String get statSets => '組數';

  @override
  String get statLifted => '舉起';

  @override
  String get statStreak => '連續';

  @override
  String get statDays => '天';

  @override
  String get unitHours => '小時';

  @override
  String get unitDays => '天';

  @override
  String get snapshots => '照片';

  @override
  String get snapNow => '現在拍攝';

  @override
  String get addCover => '新增封面';

  @override
  String get addTodayWidget => '今日訓練是否完成';

  @override
  String get photosCard => '你的照片';

  @override
  String get handleLabel => '使用者名稱';

  @override
  String get setupTitle => '填寫這些資料後，頁面其餘內容會自動填入';

  @override
  String get setupHint => '這裡的每個數字都來自你的紀錄。任何資料都不會傳送到其他地方。';

  @override
  String get setupWorkout => '記錄第一次訓練';

  @override
  String get setupWeight => '記錄體重';

  @override
  String get setupMeasures => '測量身體尺寸';

  @override
  String get setupPhoto => '拍第一張進度照片';

  @override
  String get progressTitle => '進度';

  @override
  String get tileVolume30 => '訓練量 · 30 天';

  @override
  String get tileAddWeight => '新增你的數值';

  @override
  String get heatToneTitle => '熱度顏色';

  @override
  String get heatToneHint => '只會改變格線與身體的顏色。';

  @override
  String get thisWeekTitle => '本週';

  @override
  String get momentsEmptyTitle => '這裡目前沒有內容';

  @override
  String get deletePhotoTitle => '刪除這張照片？';

  @override
  String get deletePhotoBody => '它將被永久刪除。';

  @override
  String get awardsEarned => '已獲得';

  @override
  String get awardsLocked => '未解鎖';

  @override
  String get awardStreak100Name => '一百天';

  @override
  String get awardWorkouts10Name => '十次訓練';

  @override
  String get awardWorkouts10Line => '前十次最能帶來改變。';

  @override
  String get awardWorkouts365Name => '三百六十五';

  @override
  String get awardWorkouts365Line => '相當於一年每一天的一次訓練，一次一次記錄下來。';

  @override
  String get awardTonnes10Name => '十噸';

  @override
  String get awardTonnes10Line => '一萬公斤從你手中舉起。';

  @override
  String get awardHours100Name => '一百小時';

  @override
  String get awardHours100Line => '計時器運轉著，在槓鈴下度過一百小時。';

  @override
  String awardWonOn(String date) {
    return '於 $date 獲得';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {'gold': '金色', 'blue': '藍色', 'green': '綠色', 'other': '徽章'});
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return '自 $date 起';
  }

  @override
  String levelShort(int n) {
    return '等級 $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '距等級 $next 還有 $n 次訓練',
      one: '距等級 $next 還有 1 次訓練',
    );
    return '$_temp0';
  }

  @override
  String heightCm(int n) {
    return '$n 公分';
  }

  @override
  String heatToneName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'ember': '餘燼',
      'green': '綠色',
      'blue': '藍色',
      'mono': '灰色',
      'other': '顏色',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$n 組';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return '本週 $n / $goal';
  }

  @override
  String momentCount(int n) {
    return '$n 張照片';
  }

  @override
  String photosSelected(int n) {
    return '已選 $n 張';
  }

  @override
  String deletePhotosTitle(int n) {
    return '刪除 $n 張照片？';
  }

  @override
  String get momentsEmptyHint => '拍下健身房、白板、上好槓片的槓鈴，任何你想記住的東西。照片留在手機上，只有你看得到。';

  @override
  String get awardStreak100Line => '連續一百天。這已不只是動力，而是習慣。';

  @override
  String get coverLabel => '封面';

  @override
  String get removeCover => '移除封面';

  @override
  String get startTitle => '開始訓練';

  @override
  String get logTitle => '記錄訓練';

  @override
  String get logHint => '不使用計時器，只要填入你做了什麼。';

  @override
  String get orStartFrom => '或從這裡開始';

  @override
  String get pickExercisesOption => '選擇動作';

  @override
  String get chooseFocusOption => '選擇重點';

  @override
  String get plannedRoutine => '已排定';

  @override
  String get logWorkoutAction => '記錄訓練';

  @override
  String get logging => '記錄中';

  @override
  String get placesLabel => '我的地點';

  @override
  String get undo => '復原';

  @override
  String get deleteSet => '刪除這一組';

  @override
  String get setDeleted => '已刪除這一組';

  @override
  String get removeWarmup => '移除熱身';

  @override
  String get addWeightAction => '增加重量';

  @override
  String get workoutOverview => '本次訓練';

  @override
  String get allExercisesShort => '全部';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total 組';
  }

  @override
  String get nowLabel => '現在';

  @override
  String get deleteWorkout => '刪除訓練';

  @override
  String get deleteWorkoutBody => '這次訓練及其所有組數都會從紀錄中刪除。';

  @override
  String get themeAuto => '自動';

  @override
  String get themeAutoHint => '跟隨手機';

  @override
  String get demoSizeTitle => '訓練時的動作示範';

  @override
  String get demoLarge => '大';

  @override
  String get demoSmall => '小';

  @override
  String get demoOff => '隱藏';

  @override
  String get demoLoopTitle => '示範動畫';

  @override
  String get demoLoopAlways => '循環';

  @override
  String get demoLoopShort => '10 秒';

  @override
  String get demoLoopHint => '播放約 10 秒後停在起始姿勢。點按示範即可再看一次。';

  @override
  String get alarmStyleTitle => '休息結束時';

  @override
  String get alarmStyleLoud => '一律響鈴';

  @override
  String get alarmStyleQuiet => '遵循靜音模式';

  @override
  String get alarmStyleVibrate => '僅震動';

  @override
  String get alarmStyleHint => '「一律響鈴」使用鬧鐘音量，靜音時也會響。「遵循靜音模式」使用通知音量，手機靜音時只會震動。';

  @override
  String get suggestedPicks => '為你推薦';

  @override
  String get moreOptions => '更多選項';

  @override
  String get suggestInWorkouts => '在快速訓練中推薦';

  @override
  String get suggestInWorkoutsHint => '關閉後不會出現在推薦中，但仍可手動加入。';

  @override
  String get onbPlaceTitle => '你在哪裡訓練？';

  @override
  String get onbPlaceWhy => '選出你訓練的所有地點。我們只會推薦你在每個地點能做的動作。';

  @override
  String get onbPlaceGear => '那裡有什麼器材？';

  @override
  String distanceCol(String unit) {
    return '距離（$unit）';
  }

  @override
  String get timeCol => '時間';

  @override
  String get timePerSideCol => '時間/每側';

  @override
  String get timeMinutesTitle => '時間（分鐘）';

  @override
  String get timeSecondsTitle => '時間（秒）';

  @override
  String distanceTitle(String unit) {
    return '距離（$unit）';
  }

  @override
  String get holdLabel => '撐住';

  @override
  String get stopLabel => '停止';

  @override
  String startHold(String time) {
    return '開始 · $time';
  }

  @override
  String get exerciseTypeLabel => '記錄方式';

  @override
  String get typeReps => '次數和重量';

  @override
  String get typeTime => '時間';

  @override
  String get typeCardio => '距離和時間';

  @override
  String get exerciseTypeHint => '跑步或游泳等有氧運動記錄距離和時間。平板支撐等靜態動作記錄時間。';

  @override
  String get howToLabel => '做法（選填）';

  @override
  String get howToHint => '每行一個步驟';

  @override
  String get editExercise => '編輯動作';

  @override
  String get saveChanges => '儲存變更';

  @override
  String get noStepsYet => '還沒有步驟。寫下你自己的做法，免得忘記。';

  @override
  String get addSteps => '寫下步驟';

  @override
  String get setTypeRestPause => '休息暫停';

  @override
  String get setTypeNormalInfo => '一般組，計入訓練量和個人紀錄。';

  @override
  String get setTypeWarmupInfo => '用於熱身的輕重量組，不計入訓練量和個人紀錄。';

  @override
  String get setTypeDropInfo => '一組結束後立刻降低重量，不休息繼續做。';

  @override
  String get setTypeFailureInfo => '做到無法再以標準動作完成一次為止。記錄實際完成的次數。';

  @override
  String get setTypeRestPauseInfo => '一組後休息 10 到 20 秒，再擠出幾次。';

  @override
  String get planFormatNotes =>
      '動作名稱請完全照清單上的寫。\"sets\"、\"reps\"、\"weight\"（使用指定單位）、以秒計的 \"rest\" 和 \"days\" 都是選填。\"superset\": true 會把動作和下一個連起來。多週計畫請像第二個範例一樣，把課表放在 \"weeks\" 裡。';

  @override
  String get planSets => '規劃組數';

  @override
  String get planSetsHint => '選擇每一組的類型、次數和重量。重量設為自動就會從上次訓練開始。';

  @override
  String get planHintReps => '選擇每組的類型和次數。「自動」會從上次訓練開始。';

  @override
  String get planHintTime => '選擇每組的類型和時長。「自動」會從上次訓練開始。';

  @override
  String get planHintTimeWeight => '選擇每組的類型、時長和重量。「自動」會從上次訓練開始。';

  @override
  String get planHintCardio => '選擇每組的距離和時長。「自動」會從上次訓練開始。';

  @override
  String get timeOnly => '僅計時';

  @override
  String get autoValue => '自動';

  @override
  String get clearPlan => '清除規劃';

  @override
  String get shareRoutine => '分享課表';

  @override
  String get shareWeek => '分享我的一週';

  @override
  String get shareWeekHint => '你所有的課表和各自的日子。';

  @override
  String shareMessage(String name) {
    return '$name，用 StrideLift 開啟檔案即可加入。';
  }

  @override
  String get importRoutines => '匯入課表';

  @override
  String get importPasteHint => '在這裡貼上課表：從 StrideLift 分享的、AI 的回答、JSON 或 CSV。';

  @override
  String get pasteAction => '貼上';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 個課表');
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => '也使用它的每週安排';

  @override
  String get useTheirScheduleHint => '它帶來的日子會取代你在那幾天的安排。';

  @override
  String get addToMyRoutines => '加入我的課表';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '已加入 $n 個課表');
    return '$_temp0';
  }

  @override
  String get nothingToImport => '這裡沒有 StrideLift 能匯入的內容';

  @override
  String get aiStepCopy => '複製這段請求。裡面有你的動作清單和 StrideLift 讀得懂的格式。';

  @override
  String get aiStepAsk => '貼到任何 AI，說出你的需求：每週幾天、目標、幾週。';

  @override
  String get aiStepPaste => '把它的回答貼在下方並匯入，不需要檔案。';

  @override
  String get copyForAi => '複製給 AI';

  @override
  String get copiedDone => '已複製';

  @override
  String get aiPasteHint => '在這裡貼上 AI 的回答';

  @override
  String get importAction => '匯入';

  @override
  String get showFormat => '查看格式';

  @override
  String get shareAsFile => '以檔案分享';

  @override
  String get recoveryTab => '恢復';

  @override
  String recoveryOverall(int pct) {
    return '身體恢復 $pct%';
  }

  @override
  String get recoveryAllFresh => '全部都恢復了。今天練什麼都可以。';

  @override
  String recoveryStill(String muscles) {
    return '仍在恢復：$muscles';
  }

  @override
  String get recoveryTired => '疲勞';

  @override
  String get recoveryFresh => '恢復';

  @override
  String get recoveryHint => '點一下肌肉看它恢復了多少。越近的組數影響越大，越吃力的組數（依 RPE）影響更大。';

  @override
  String recoveryPct(int pct) {
    return '已恢復 $pct%';
  }

  @override
  String readyInHours(int h) {
    return '約 $h 小時後可練';
  }

  @override
  String get tplAbcd => '四天：胸和三頭、背和二頭、腿、肩和腹。';

  @override
  String get tplAbcde => '五天，每天一個部位：胸、背、腿、肩、手臂。';

  @override
  String get elapsedCaps => '已經過';

  @override
  String get tapToChange => '點一下更改';

  @override
  String get swipeToSkipHint => '將計時器往旁邊滑即可略過休息。';

  @override
  String get screenLocked => '螢幕已鎖定';

  @override
  String get lockedHint => '長按上方的指紋圖示即可解鎖';

  @override
  String get liveDoneSet => '完成這一組';

  @override
  String get liveSkipRest => '略過休息';

  @override
  String get livePause => '暫停';

  @override
  String get liveResume => '繼續';

  @override
  String get liveNext => '下一個';

  @override
  String liveUpNext(String name) {
    return '接下來：$name';
  }

  @override
  String get stickerOpen => '分享到照片上';

  @override
  String get stickerNoPhoto => '不用照片';

  @override
  String get stickerWorkout => '訓練';

  @override
  String get stickerStreak => '連續';

  @override
  String get stickerDate => '日期';

  @override
  String get stickerHint => '拖曳移動，雙指縮放或旋轉';

  @override
  String get stickerSaved => '已儲存到相簿';

  @override
  String get stickerWeek => '本週';

  @override
  String get getReady => '準備';

  @override
  String sideOfTwo(String n) {
    return '第 $n/2 側';
  }

  @override
  String get switchSides => '換另一側';

  @override
  String get stickerGallery => '相簿';

  @override
  String get stickerCamera => '相機';

  @override
  String get shareIntroTitle => '分享這個課表';

  @override
  String get shareIntroBody => '傳給你的伴侶、朋友或家人。他們會收到一個小檔案，用 StrideLift 開啟，一點就能加入，組數和重量都在。';

  @override
  String get removedFromRoutine => '已從課表移除';

  @override
  String get radarTitle => '最近 30 天';

  @override
  String get radarHint => '看看哪些部位需要多練';

  @override
  String get radarEmpty => '練幾天就能看到你的均衡情況';

  @override
  String get radarBalanced => '目前很均衡';

  @override
  String radarFocus(String list) {
    return '需要多練：$list';
  }

  @override
  String get countdownReady => '準備';

  @override
  String get countdownSkip => '點一下立即開始';

  @override
  String get countdownSetting => '開始前倒數';

  @override
  String get effortSetting => '記錄每組強度';

  @override
  String get effortHint => 'RPE：10 表示一次都做不動了，8 表示還能再做兩次。RIR 表示還剩幾次。記錄後，估算 1RM 會使用 RPE 表。';

  @override
  String get rirHint => '0 表示一次都做不動了，2 表示還能再做兩次。';

  @override
  String get addWeekWidget => '新增本週小工具';

  @override
  String get gamificationSetting => '獎牌和等級';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 次', one: '$n 次');
    return '$_temp0';
  }

  @override
  String get prBestSet => '最佳一組';

  @override
  String get weekStartSetting => '每週開始於';

  @override
  String get stepOutOfWorkout => '暫停並離開';

  @override
  String get saveToRoutine => '將變更儲存到課表';

  @override
  String get routineUpdated => '課表已更新';

  @override
  String saveChangesTitle(String name) {
    return '將變更儲存到$name？';
  }

  @override
  String get saveChangesBody => '下次開始時，課表會包含這些變更。';

  @override
  String get routineOrderChanged => '新的動作順序';

  @override
  String get mineOnly => '我建立的';

  @override
  String createNamed(String name) {
    return '沒有？建立「$name」';
  }

  @override
  String get orStartWith => '或者從這裡開始';

  @override
  String get warmupFocus => '熱身';

  @override
  String get warmupFocusHint => '有無器材都能做的靈活度與啟動';

  @override
  String get cardioFocus => '有氧';

  @override
  String get cardioFocusHint => '跑步、騎車、划船或跳繩，按距離和時間記錄';

  @override
  String get homeRecommended => '首頁推薦';

  @override
  String get homeRoutines => '首頁的課表';

  @override
  String get homeRoutinesHint => '最近練過的在前';

  @override
  String get homeWeekStats => '首頁的本週';

  @override
  String get homeWeekStatsHint => '本週的訓練量、組數和紀錄';

  @override
  String get stepsSetting => '來自 Health Connect 的步數';

  @override
  String get stepsSettingHint => '首頁顯示今日步數';

  @override
  String get stepsToday => '今日步數';

  @override
  String stepsOfGoal(String goal) {
    return '/ $goal';
  }

  @override
  String stepsTodayCount(String count) {
    return '今天 $count 步';
  }

  @override
  String get stepsGoal => '每日步數目標';

  @override
  String get stepsNoAccess => '無法讀取步數';

  @override
  String get stepsGrant => '點按以在 Health Connect 中允許';

  @override
  String get stepsInfoRead => '只讀取步數。不讀取其他任何內容，也不會寫入 Health Connect。';

  @override
  String get stepsInfoOff => '可隨時在設定或 Health Connect 中關閉。';

  @override
  String get stepsManage => '管理權限';

  @override
  String get routineDoneToday => '今天完成了 · 做得好';

  @override
  String get trainAgain => '再練一次';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 天前', one: '昨天完成', zero: '今天完成');
    return '$_temp0';
  }

  @override
  String get archivedFilter => '已封存';

  @override
  String get archiveExercise => '封存動作';

  @override
  String get restoreExercise => '還原';

  @override
  String get archivedToast => '動作已封存';

  @override
  String get archivedToastHint => '可在 動作 › 已封存 中找到';

  @override
  String get archivedBanner => '已封存：不會出現在清單和推薦中，訓練紀錄會保留。';

  @override
  String get videoMarksHint => '在某一步暫停並點圖釘，下次可直接跳到這裡。';

  @override
  String get videoMarkHere => '把這一步標記在這裡';

  @override
  String get sectionGeneral => '一般';

  @override
  String get sectionTraining => '訓練';

  @override
  String get sectionAlerts => '提醒與鬧鐘';

  @override
  String get sectionHome => '首頁';

  @override
  String get sectionWidgets => '小工具';

  @override
  String get sectionData => '資料與備份';

  @override
  String get multiPlanSetting => '一天多個課表';

  @override
  String get multiPlanHint => '點選這一天的每個課表，依加入順序進行。';

  @override
  String routineOfDay(int n, int total) {
    return '今天第 $n/$total 個';
  }

  @override
  String get nextToday => '今天的下一個';

  @override
  String get planAboutMe => '關於我：';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex，$age 歲，身高 $height，體重 $weight。';
  }

  @override
  String planDays(int n) {
    return '我想每週訓練 $n 天。';
  }

  @override
  String get planNoHistory => '還沒有訓練紀錄：請把我當作新手，訓練量和重量要保守。';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '最近 30 天訓練了 $n 次。',
      one: '最近 30 天訓練了 1 次。',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => '最近的最佳組';

  @override
  String get planAskFirst => '如果你不知道我的目標（力量、增肌、減脂或一般體能）或每次能練多久，請先用一則簡短訊息問我。知道後只用 JSON 回答。';

  @override
  String get backToTop => '回到頂端';

  @override
  String get deleteExerciseTitle => '刪除這個動作？';

  @override
  String deleteExerciseBody(String name) {
    return '「$name」將從動作庫和課表中移除，之前的訓練紀錄會保留。';
  }

  @override
  String get exportForStravaHint => '請在瀏覽器中開啟 strava.com/upload/select 上傳（Strava App 無法匯入檔案），會顯示為含組數的重量訓練。';

  @override
  String get manualStartTime => '開始時間';

  @override
  String get manualDuration => '時長';

  @override
  String get manualDurationUnset => '新增時長';

  @override
  String get stravaRow => '匯出到 Strava（測試版）';

  @override
  String get stravaBeta => '測試版';

  @override
  String get stravaIntro =>
      '選擇一次訓練匯出到 Strava。你會得到一個 .fit 檔：在瀏覽器中開啟 strava.com/upload/select 上傳，會顯示為含組數的重量訓練。';

  @override
  String get stravaEmpty => '還沒有可匯出的訓練。';

  @override
  String get tapToPause => '點按暫停';

  @override
  String get holdPausedHint => '已暫停 · 點按繼續';

  @override
  String get finishHoldNow => '現在完成這組';

  @override
  String get barWeightExercise => '槓鈴桿或滑車重量';

  @override
  String get barWeightHint => '槓片計算器會用到';

  @override
  String get barWeightCustom => '自訂 · 點按重設';

  @override
  String get groupRename => '重新命名群組';

  @override
  String get groupUngroup => '取消群組,保留課表';

  @override
  String get groupDeleteAll => '刪除群組及其課表';

  @override
  String groupDeleteTitle(String name) {
    return '刪除「$name」?';
  }

  @override
  String groupDeleteBody(String count) {
    return '將刪除$count。訓練紀錄會保留。';
  }

  @override
  String get tplRr => 'r/bodyweightfitness 的經典計畫:每週三天全身訓練。變輕鬆了就進階到下一級。';

  @override
  String get levelUpKicker => '下一步';

  @override
  String levelUpBody(int reps, String name) {
    return '$name 連續兩次訓練完成 3×$reps。準備好進階了嗎?';
  }

  @override
  String levelUpSwap(String routine) {
    return '在$routine中替換';
  }

  @override
  String get levelUpSee => '看看怎麼做';

  @override
  String get levelUpLater => '以後再說';

  @override
  String get levelUpStay => '繼續做這個';

  @override
  String levelUpSwapped(String name, String routine) {
    return '$name 已加入$routine';
  }

  @override
  String get levelUpStayed => '不再為這個動作提示進階';

  @override
  String get levelHintsSetting => '提示下一步進階';

  @override
  String get heatmapLabelsSetting => '在活動圖上顯示星期和月份';

  @override
  String get rmPercent => '百分比';

  @override
  String rmAtPercent(String pct) {
    return '最大重量的 $pct';
  }

  @override
  String get copyWorkout => '複製為文字';

  @override
  String get goalSet => '設定目標';

  @override
  String get goalTargetReps => '目標次數';

  @override
  String goalToGo(String value) {
    return '還差 $value';
  }

  @override
  String get goalReached => '目標達成';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '還剩 $n 天');
    return '$_temp0';
  }

  @override
  String get goalOverdue => '已過期限';

  @override
  String get goalDeadline => '截止日期';

  @override
  String get goalNoDeadline => '無截止日期';

  @override
  String get goalRemove => '刪除目標';

  @override
  String get exerciseNameMissing => '請輸入名稱';

  @override
  String get aliasesLabel => '別名（選填）';

  @override
  String get aliasesHint => '其他叫法，用逗號分隔';

  @override
  String alsoCalled(String names) {
    return '又稱：$names';
  }

  @override
  String get addToRoutine => '加入課表';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '已在 $n 個課表中', zero: '還沒加入任何課表');
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => '已在其中';

  @override
  String get restInRoutine => '本課表中的休息';

  @override
  String get restInRoutineHint => '與動作設定相同';

  @override
  String get restInRoutineReset => '僅此處 · 點按還原';

  @override
  String get swapExercise => '更換動作';

  @override
  String get swapShort => '更換';

  @override
  String swapHint(String name) {
    return '今天用它代替$name。結束時可以保留到課表中。';
  }

  @override
  String get swapKeepsDone => '已完成的組會保留，新動作接著做剩下的。';

  @override
  String swapSameMuscle(String muscle) {
    return '同一肌群 · $muscle';
  }

  @override
  String get swapDoneBefore => '做過';

  @override
  String get multiPlanSettingHint => '同一天安排多個課表';

  @override
  String get levelHintsHint => '推薦更難的版本';

  @override
  String get focusCardHint => '今天的課表，顯示在首頁頂部';

  @override
  String get gamificationHint => '獎牌、等級和慶祝';

  @override
  String get exerciseSettings => '此動作的設定';

  @override
  String get exerciseSettingsHint => '休息、漸進、熱身等';

  @override
  String get appIcon => '應用程式圖示';

  @override
  String get appIconHint => 'StrideLift 在主畫面上的樣子';

  @override
  String get appIconColors => '顏色';

  @override
  String get appIconDesigns => '設計';

  @override
  String get appIconNote => '主畫面可能需要幾秒鐘才會顯示變更。';

  @override
  String get appIconDefault => '原版';

  @override
  String get appIconLight => '淺色';

  @override
  String get appIconSand => '沙色';

  @override
  String get appIconGraphite => '石墨';

  @override
  String get appIconSage => '鼠尾草';

  @override
  String get appIconNight => '夜色';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => '獎牌';

  @override
  String get appIconGlass => '玻璃';

  @override
  String get appIconStopwatch => '碼錶';

  @override
  String get appIconMarble => '大理石';

  @override
  String get nfcRow => 'NFC 貼紙';

  @override
  String get nfcRowHint => '手機靠近即可查看今天的訓練';

  @override
  String get nfcTitle => 'NFC 貼紙';

  @override
  String get nfcSubtitle => '一張貼紙管一整週';

  @override
  String get nfcPoint1 => '今天的訓練，馬上就緒';

  @override
  String get nfcPoint1Body => '把手機靠近，今天的訓練計畫就會連同動作一起開啟。準備好了再開始。';

  @override
  String get nfcPoint2 => '休息日會告訴你';

  @override
  String get nfcPoint2Body => '如果今天是休息日你會看到，想練也照樣可以練。';

  @override
  String get nfcPoint3 => '只需寫入一次';

  @override
  String get nfcPoint3Body => '隨時修改計畫：貼紙總會開啟當天安排的內容。';

  @override
  String get nfcUse => '使用貼紙';

  @override
  String get nfcUseHint => '關閉時，靠近貼紙不會有任何反應';

  @override
  String get nfcWrite => '寫入貼紙';

  @override
  String get nfcOn => '開啟';

  @override
  String get nfcOff => '關閉';

  @override
  String get todayRestBody => '休息也是計畫的一部分。肌肉在你恢復時生長。';

  @override
  String get todayNotNow => '以後再說';

  @override
  String get nfcWaitTitle => '把貼紙靠近手機';

  @override
  String get nfcWaitBody => '貼在手機背面靠近相機的位置，直到手機震動。';

  @override
  String get nfcTip => '任何 NTAG213、215 或 216 貼紙都可以。它們最常見，價格也很便宜。';

  @override
  String get nfcDoneTitle => '貼紙已就緒';

  @override
  String get nfcDoneBody => '貼在你抵達時看得到的地方：健身包、水瓶或置物櫃。';

  @override
  String get nfcOffTitle => 'NFC 已關閉';

  @override
  String get nfcOffBody => '請在手機設定中開啟 NFC 以寫入貼紙。';

  @override
  String get nfcOpenSettings => '開啟設定';

  @override
  String get nfcFailTitle => '無法寫入';

  @override
  String get nfcErrLocked => '這張貼紙已鎖定，無法寫入。';

  @override
  String get nfcErrSmall => '這張貼紙放不下。請使用 NTAG213 或更大的貼紙。';

  @override
  String get nfcErrLost => '貼紙在完成前移動了。請保持不動再試一次。';

  @override
  String get nfcErrUnsupported => '不支援這張貼紙。請使用 NTAG213、215 或 216。';

  @override
  String get nfcRetry => '再試一次';

  @override
  String get raceTitle => '與上次訓練相比';

  @override
  String raceSince(String date) {
    return '與 $date 相比';
  }

  @override
  String get raceAhead => '你領先了';

  @override
  String get raceBehind => '還在追趕';

  @override
  String get raceEven => '不相上下';

  @override
  String get raceToday => '今天';

  @override
  String get raceThen => '當時';

  @override
  String get raceHint => '只比較相同的組：如果你做了 2 組，就和那天的前 2 組比較。';

  @override
  String get placeActiveNow => '你在這裡';

  @override
  String get placeTapToUse => '點按在這裡訓練';

  @override
  String get intervalDays => '天';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target 天';
  }

  @override
  String get toolNameRpe => '按 RPE 算重量';

  @override
  String get toolTitleRpe => '按 RPE 算重量';

  @override
  String get toolDescRpe => '想要的強度該用多重';

  @override
  String get toolNameDots => '力量水準';

  @override
  String get toolTitleDots => '力量水準（DOTS）';

  @override
  String get toolDescDots => '相對體重的力量';

  @override
  String rpeResultHint(int reps, String rpe) {
    return '$reps 次 · RPE $rpe';
  }

  @override
  String get rpeYourSet => '剛做完的一組';

  @override
  String get rpeGoal => '你想做的';

  @override
  String rpeOneRmLine(String value) {
    return '預估 1RM：$value';
  }

  @override
  String get rpeExplain => 'RPE 10 表示一次也做不了了；8 表示還剩兩次。';

  @override
  String get dotsBestLifts => '你的最佳成績';

  @override
  String get dotsSquat => '深蹲';

  @override
  String get dotsBench => '臥推';

  @override
  String get dotsDeadlift => '硬舉';

  @override
  String dotsTotalLine(String value) {
    return '總計：$value';
  }

  @override
  String get dotsExplain => '不論體重，都能和任何人比較力量。用你的單次最佳成績或預估 1RM。';

  @override
  String get dotsLevel0 => '新手';

  @override
  String get dotsLevel1 => '中級';

  @override
  String get dotsLevel2 => '高級';

  @override
  String get dotsLevel3 => '很高級';

  @override
  String get dotsLevel4 => '菁英';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Wilks 係數';

  @override
  String get toolDescWilks => '健力的經典評分';

  @override
  String get wilksExplain => '健力的經典公式。2020 年被 DOTS 取代，但許多比賽和排名仍在使用。';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => '去脂體重指數';

  @override
  String get toolDescFfmi => '相對身高的肌肉量';

  @override
  String get ffmiBodyFat => '體脂';

  @override
  String ffmiLeanLine(String value) {
    return '去脂體重：$value';
  }

  @override
  String get ffmiExplain => '類似 BMI，但不算脂肪：只計算去脂體重，並依身高校正，讓高個子和矮個子能公平比較。';

  @override
  String get ffmiLevel0 => '低於平均';

  @override
  String get ffmiLevel1 => '平均';

  @override
  String get ffmiLevel2 => '高於平均';

  @override
  String get ffmiLevel3 => '優秀';

  @override
  String get ffmiLevel4 => '卓越';

  @override
  String get rpeEffortLabel => '強度（RPE）';

  @override
  String get restRowHint => '組間休息，動作沒有單獨設定時使用';

  @override
  String get effortRowHint => '每組記錄 RPE 或 RIR';

  @override
  String get countdownHint => '第一組前 3、2、1 倒數';

  @override
  String get keepScreenOnHint => '訓練時螢幕保持常亮';

  @override
  String get demoSizeRowHint => '訓練時顯示的動作圖';

  @override
  String get demoLoopRowHint => '動畫循環還是停止';

  @override
  String get trainReminderRowHint => '訓練日提醒你';

  @override
  String get alarmSoundRowHint => '休息結束時的聲音';

  @override
  String get alarmStyleRowHint => '靜音模式下是否響鈴';

  @override
  String get recommendedRowHint => '首頁推薦的動作';

  @override
  String get weightStepSetting => '重量步長';

  @override
  String get weightStepHint => '− 和 + 按鈕每次增減的量';

  @override
  String get prBestWorkout => '最佳訓練';

  @override
  String get mergeExercise => '合併';

  @override
  String mergeExerciseInto(String name) {
    return '將 $name 合併到…';
  }

  @override
  String get mergeExerciseTitle => '合併動作？';

  @override
  String mergeExerciseBody(String from, String to) {
    return '「$from」的全部紀錄將轉到「$to」。「$from」仍保留在你的動作庫中。此操作無法復原。';
  }

  @override
  String get mergedToast => '紀錄已合併';

  @override
  String get nutrition => '飲食';

  @override
  String get nutritionHomeEmpty => '飲水、蛋白質和熱量';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · 蛋白質 $protein 克';
  }

  @override
  String get nutritionToday => '今天';

  @override
  String get nutritionYesterday => '昨天';

  @override
  String get nutritionGoals => '每日目標';

  @override
  String get kcalLabel => '熱量';

  @override
  String get kcalOver => '超出';

  @override
  String get waterLabel => '飲水';

  @override
  String get waterDone => '已達成目標';

  @override
  String get waterCustom => '其他份量';

  @override
  String get glassSize => '杯子容量';

  @override
  String get supplementsLabel => '補充品';

  @override
  String get supplementsEmpty => '點一下加入，或點 + 加入自己的。';

  @override
  String get addSupplement => '新補充品';

  @override
  String get supplementNameHint => '肌酸、維生素 D…';

  @override
  String removeSupplementTitle(String name) {
    return '刪除$name？';
  }

  @override
  String get removeSupplementBody => '標記過的日子也會一起刪除。';

  @override
  String get suppCreatine => '肌酸';

  @override
  String get suppVitaminD => '維生素 D';

  @override
  String get suppOmega3 => 'Omega-3';

  @override
  String get suppMagnesium => '鎂';

  @override
  String get suppMultivitamin => '綜合維他命';

  @override
  String get suppCaffeine => '咖啡因';

  @override
  String get myFoods => '我的食物';

  @override
  String get newFood => '新食物';

  @override
  String get editFood => '編輯食物';

  @override
  String get foodNameHint => '乳清蛋白、燕麥、麵包…';

  @override
  String get servingLabel => '份量';

  @override
  String get servingHint => '1 勺 · 30 克';

  @override
  String get perServing => '每份';

  @override
  String get servingsLabel => '份';

  @override
  String get foodPhotoHint => '純色背景下會變成貼紙。';

  @override
  String get cutoutWorking => '去背中…';

  @override
  String get cutoutTry => '去背';

  @override
  String get cutoutKeep => '整張照片';

  @override
  String deleteFoodTitle(String name) {
    return '刪除$name？';
  }

  @override
  String get deleteFoodBody => '會從你的食物中移除，已記錄的內容保留。';

  @override
  String get mealBreakfast => '早餐';

  @override
  String get mealLunch => '午餐';

  @override
  String get mealDinner => '晚餐';

  @override
  String get mealSnacks => '點心';

  @override
  String get nothingLogged => '還沒有記錄。';

  @override
  String addToMeal(String meal) {
    return '加到$meal';
  }

  @override
  String get quickAdd => '快速加入';

  @override
  String get quickAddHint => '只記數字，不儲存食物。';

  @override
  String get quickAddName => '吃了什麼？（選填）';

  @override
  String get logFood => '加入';

  @override
  String loggedToast(String meal) {
    return '已加到$meal';
  }

  @override
  String get entryRemoved => '已刪除';

  @override
  String get goalsFromProfile => '依我的資料計算';

  @override
  String get goalsFromProfileHint => '熱量來自你的資料，每公斤體重 1.8 克蛋白質和 35 毫升水。';

  @override
  String get kcalEaten => '已吃';

  @override
  String get kcalRemaining => '剩餘';

  @override
  String waterTapHint(String amount) {
    return '點杯子：+ $amount';
  }

  @override
  String get shakeEmpty => '點一下選擇你的奶昔';

  @override
  String shakeTapHint(String name) {
    return '點一下：+ $name';
  }

  @override
  String get shakePick => '你的奶昔';

  @override
  String get shakePickHint => '點杯子就能一次記錄。';

  @override
  String get proteinLetter => '蛋';

  @override
  String get carbsLetter => '碳';

  @override
  String get fatLetter => '脂';

  @override
  String get addBurnedLabel => '加上消耗的熱量';

  @override
  String get addBurnedHint => '消耗的熱量依訓練時長和體重估算。';

  @override
  String get amountLabel => '數量';

  @override
  String amountIn(String unit) {
    return '數量（$unit）';
  }

  @override
  String get bodyweightLabel => '體重';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已複製 $count 種食物');
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => '已記錄的內容維持不變。';

  @override
  String get fiberLabel => '膳食纖維';

  @override
  String get sugarLabel => '糖';

  @override
  String get sodiumLabel => '鈉';

  @override
  String get foodDatabase => '食物庫';

  @override
  String get kcalBurned => '消耗';

  @override
  String get mealOptions => '餐次選項';

  @override
  String get moreNutrients => '膳食纖維、糖和鈉';

  @override
  String ofGoal(String goal, String unit) {
    return '/ $goal $unit';
  }

  @override
  String per100(String unit) {
    return '每 100 $unit';
  }

  @override
  String get perServingShort => '每份';

  @override
  String get foodCategory => '分類';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 個');
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 片');
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 勺');
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 湯匙');
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 茶匙');
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 杯');
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 杯');
    return '$_temp0';
  }

  @override
  String get recentFoods => '最近';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 種食物');
    return '$_temp0';
  }

  @override
  String get renameLabel => '重新命名';

  @override
  String get repeatFrom => '從這裡沿用';

  @override
  String get repeatNone => '其他日子這一餐還沒有記錄。';

  @override
  String get restDayGoals => '休息日使用不同目標';

  @override
  String get trainingDays => '訓練日';

  @override
  String get restDays => '休息日';

  @override
  String get trainingDay => '訓練日';

  @override
  String get saveAsMeal => '儲存為一餐';

  @override
  String get savedMealNameHint => '例如：常吃的早餐';

  @override
  String get savedMealToast => '已儲存';

  @override
  String get savedMeals => '已儲存的餐';

  @override
  String get searchFoodsHint => '搜尋食物';

  @override
  String get searchFoodsEmpty => '在 500 多種附照片的食物中搜尋，或建立你自己的。';

  @override
  String searchFoodsNone(String query) {
    return '找不到「$query」。把它建立成你的食物吧。';
  }

  @override
  String get servingWeight => '克';

  @override
  String get weekAverage => '本週';

  @override
  String get weekAvgEnergy => '每日平均';

  @override
  String get weekAvgProtein => '每日蛋白質';

  @override
  String get weekEnergyOnTarget => '熱量達標';

  @override
  String get weekProteinOnTarget => '蛋白質達標';

  @override
  String weekProteinAvg(int grams) {
    return '每天蛋白質 $grams 克';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$days 天中 $met 天達標';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已記錄 $count 天');
    return '$_temp0';
  }

  @override
  String get weekNoData => '還沒有記錄';

  @override
  String get weekOnTargetHint => '達標：熱量在目標 ±10% 以內，且蛋白質至少達到 90%。';

  @override
  String get weightGoalLabel => '目標體重';

  @override
  String weightGoalTitle(String unit) {
    return '目標體重（$unit）';
  }

  @override
  String weightGoalLine(String weight) {
    return '目標 $weight';
  }

  @override
  String get weightGoalNone => '長按設定目標';

  @override
  String get weightGoalReached => '已達成目標';

  @override
  String weightToLose(String weight) {
    return '還要減 $weight';
  }

  @override
  String weightToGain(String weight) {
    return '還要增 $weight';
  }

  @override
  String get aminoHis => '組胺酸';

  @override
  String get aminoIle => '異白胺酸';

  @override
  String get aminoLeu => '白胺酸';

  @override
  String get aminoLys => '離胺酸';

  @override
  String get aminoSaa => '甲硫胺酸';

  @override
  String get aminoAaa => '苯丙胺酸';

  @override
  String get aminoThr => '蘇胺酸';

  @override
  String get aminoTrp => '色胺酸';

  @override
  String get aminoVal => '纈胺酸';

  @override
  String get animalProtein => '動物性蛋白質';

  @override
  String get proteinQuality => '蛋白質品質';

  @override
  String get qualityComplete => '完全';

  @override
  String get qualityAlmost => '接近完全';

  @override
  String get qualityIncomplete => '不完全';

  @override
  String get qualityNoData => '尚無資料';

  @override
  String get qualityNoDataHint => '記錄食物庫裡的食物就能看到胺基酸。';

  @override
  String get qualityAllCovered => '九種必需胺基酸都已滿足。';

  @override
  String qualityLimiting(String amino) {
    return '缺少$amino。搭配富含它的食物吧。';
  }

  @override
  String qualityCoverage(int pct) {
    return '以你 $pct% 的蛋白質計算：自己建立的食物沒有胺基酸資料。';
  }

  @override
  String get fatTypes => '脂肪種類';

  @override
  String get fatSaturated => '飽和';

  @override
  String get fatMono => '單元不飽和';

  @override
  String get fatPoly => '多元不飽和';

  @override
  String satLimitLine(String grams, int limit) {
    return '飽和脂肪 $grams 克，上限 $limit 克（熱量的 10%）';
  }

  @override
  String get sugarSodium => '糖和鈉';

  @override
  String get shakeCard => '蛋白奶昔';

  @override
  String get mealOther => '餐';

  @override
  String get mealAdd => '新增一餐';

  @override
  String get mealAddHint => '例如：訓練前';

  @override
  String get mealsOfDay => '一天的餐次';

  @override
  String get mealsHint => '想建幾餐都可以。刪除一餐後，它的記錄會移到上一餐。';

  @override
  String get trackersTitle => '自訂';

  @override
  String get trackersHint => '只留下你想追蹤的項目。';

  @override
  String get trackersDaily => '當日概覽';

  @override
  String get trackersDetail => '詳細';

  @override
  String get trackersCards => '卡片';

  @override
  String get prepTitle => '備餐';

  @override
  String get prepNewShort => '新備餐';

  @override
  String get prepNew => '新備餐';

  @override
  String get prepEdit => '編輯備餐';

  @override
  String get prepHint => '整鍋記錄一次，然後一點一點吃。';

  @override
  String get prepEmpty => '煮了好幾天的份量？記錄一次，之後只要說吃了剩下的多少。';

  @override
  String get prepNameHint => '例如：雞肉飯';

  @override
  String get prepDefaultName => '備餐';

  @override
  String get prepIngredients => '食材';

  @override
  String get prepAddIngredient => '新增食材';

  @override
  String get prepCookedWeight => '熟重';

  @override
  String prepCookedHint(String grams) {
    return '煮好後連鍋秤重更準確。留空則用生重總和（$grams 克）。';
  }

  @override
  String get prepNeedWeight => '請填寫熟重：有些食材沒有克數。';

  @override
  String prepLeftOf(String left, String total) {
    return '剩 $left，共 $total';
  }

  @override
  String get prepOfWhatsLeft => '剩餘的 %';

  @override
  String get prepAll => '全部';

  @override
  String prepLogAmount(String grams) {
    return '記錄 $grams';
  }

  @override
  String get prepWeighLeft => '秤一下剩餘';

  @override
  String get prepFinished => '這份備餐已吃完。';

  @override
  String get approxValues => '約略值';

  @override
  String get editValues => '編輯數值';

  @override
  String get editValuesHint => '只修改這一筆記錄。若要之後都更正，請在「我的食物」中編輯。';

  @override
  String get editLibraryHint => '會以相同照片儲存為你的食物';

  @override
  String per100Line(String energy, String unit) {
    return '每 100 $unit $energy';
  }

  @override
  String get rawLabel => '生';

  @override
  String get cookedLabel => '熟';

  @override
  String get rawHint => '烹調前重量';

  @override
  String cookedHint(String factor) {
    return '烹調後重量（生重 ×$factor）';
  }

  @override
  String get servingsUnit => '份';

  @override
  String logAmount(String energy) {
    return '記錄 · $energy';
  }

  @override
  String get catFruit => '水果';

  @override
  String get catVeg => '蔬菜';

  @override
  String get catMeat => '肉類';

  @override
  String get catFish => '魚類';

  @override
  String get catEgg => '蛋類';

  @override
  String get catDairy => '乳製品';

  @override
  String get catGrain => '穀物';

  @override
  String get catBakery => '麵包';

  @override
  String get catLegume => '豆類';

  @override
  String get catNut => '堅果';

  @override
  String get catOil => '油';

  @override
  String get catPantry => '乾貨';

  @override
  String get catDrink => '飲品';

  @override
  String get catSauce => '醬料';

  @override
  String get catSpice => '香料';

  @override
  String get searchFoodsPrompt => '你吃了什麼？';

  @override
  String get shelfEmpty => '搜尋食物或幫你的食物拍照：最常記錄的會出現在這裡。';

  @override
  String get repeatEntry => '再記一次';

  @override
  String get notifSuppChannel => '補充品';

  @override
  String get notifSuppChannelWhy => '每日服用補充品提醒';

  @override
  String get energySplit => '熱量來源';

  @override
  String get typicalServing => '常見份量';

  @override
  String cookedYieldLine(String factor) {
    return '重量為生重的 $factor 倍';
  }

  @override
  String get readyDishes => '料理';

  @override
  String weightLastLine(String weight) {
    return '上次量體重 $weight';
  }

  @override
  String get proteinAnimalShort => '動物性';

  @override
  String get proteinPlantShort => '植物性';

  @override
  String kcalFromMacros(String value) {
    return '這些巨量營養素約為 $value';
  }

  @override
  String get useValue => '使用';

  @override
  String get suppRowHint => '點一下打勾 · 長按看詳細資訊';

  @override
  String get suppPhoto => '相片';

  @override
  String get suppDose => '劑量';

  @override
  String get suppDoseHint => '5 g、2 顆膠囊…';

  @override
  String get suppRemind => '提醒我';

  @override
  String mealPlanDefault(int n) {
    return '計畫 $n';
  }

  @override
  String get mealPlansTitle => '飲食計畫';

  @override
  String get mealPlanNew => '新計畫';

  @override
  String fromPlan(String name) {
    return '來自 $name';
  }

  @override
  String get logPlan => '記錄';

  @override
  String get planFromDay => '複製這一天';

  @override
  String get planNewHint => '像排課表一樣規劃每一天，再一鍵記錄整餐。';

  @override
  String get planLogDay => '記錄空著的餐';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '已記錄 $n 種食物');
    return '$_temp0';
  }

  @override
  String get planNoPlan => '沒有計畫';

  @override
  String get planWeekHint => '點一下某天，替它安排計畫。';

  @override
  String get planDuplicate => '複製';

  @override
  String planDeleteTitle(String name) {
    return '要刪除 $name 嗎？';
  }

  @override
  String get planDeleteBody => '你的訓練安排都會保留，只刪除這份儲存的週計畫。';

  @override
  String get sectionBeta => '測試版';

  @override
  String get nutritionBeta => '飲食';

  @override
  String get nutritionBetaHint => '餐食、飲水和補劑';

  @override
  String get nutritionAboutTitle => '關於飲食';

  @override
  String get nutritionAboutSub => '它是什麼，以及它永遠不會是什麼。';

  @override
  String get nutritionAboutWhatTitle => '訓練的一部分';

  @override
  String get nutritionAboutWhat =>
      '一種在訓練旁邊記錄飲食、飲水、蛋白質和補充品的簡單方式。StrideLift 首先是一款健身房 App：飲食功能是為了讓你把一切放在同一個地方，而不是取代專門的飲食 App。';

  @override
  String get nutritionAboutScanTitle => '沒有掃描，永遠不會有';

  @override
  String get nutritionAboutScan =>
      '掃一下條碼就自動填好所有資訊會很方便。但這需要連網和一個龐大的線上食物資料庫，你吃的東西會進到別人的伺服器。這些資料會顯示你什麼時候吃、吃什麼、如何照顧自己的身體，可能被用於廣告或落入大公司手中。所以沒有掃描功能，以後也不會有。';

  @override
  String get nutritionAboutLocalTitle => '一切都在你的手機上';

  @override
  String get nutritionAboutBetaTitle => '仍是測試版';

  @override
  String get nutritionAboutBeta =>
      '如果缺少什麼，請在 GitHub 上提出。只是別要掃描或更大的食物資料庫：除了隱私問題，這還會讓 App 變得重很多。不需要飲食功能？在設定中關閉即可，你的資料會保留。';

  @override
  String get nutritionAboutSuggest => '提個建議';

  @override
  String get nutritionAboutOk => '知道了';

  @override
  String get planShare => '分享';

  @override
  String get planImport => '匯入計畫';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '已匯入 $n 個計畫');
    return '$_temp0';
  }

  @override
  String get planImportNone => '這個檔案裡沒有飲食計畫。';

  @override
  String get planMoveUp => '上移';

  @override
  String get planMoveDown => '下移';

  @override
  String get cutoutEdit => '修整去背';

  @override
  String get cutoutEditHint => '拖曳來擦除或還原。點一下某個區域可整塊移除或還原。用兩指縮放。';

  @override
  String get cutoutErase => '擦除';

  @override
  String get cutoutRestore => '還原';

  @override
  String get cutoutReset => '回到自動';

  @override
  String get cutoutByHand => '手動去背';

  @override
  String notifSuppTitleFor(String names) {
    return '該吃了：$names';
  }

  @override
  String get notifSuppTap => '吃完後在 StrideLift 裡打勾。';

  @override
  String get suppNoneToday => '今天沒有要吃的。';

  @override
  String get suppOtherDays => '其他日子';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '每 $n 天', one: '每天');
    return '$_temp0';
  }

  @override
  String get suppDaily => '每天';

  @override
  String suppFromDate(String date) {
    return '從 $date 起';
  }

  @override
  String suppUntilDate(String date) {
    return '到 $date 為止';
  }

  @override
  String get suppSomeDays => '部分日子';

  @override
  String get suppEveryShort => '每 X 天';

  @override
  String get suppWhen => '時間';

  @override
  String get suppEveryLead => '每';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '天');
    return '$_temp0';
  }

  @override
  String get suppStarts => '開始';

  @override
  String get suppEnds => '結束';

  @override
  String get suppTomorrow => '明天';

  @override
  String get suppPickDate => '選擇日期';

  @override
  String get suppNever => '永不';

  @override
  String get suppOneWeek => '1 週後';

  @override
  String get suppOneMonth => '1 個月後';

  @override
  String get planPickHint => '替這一天挑個計畫，或建立新的。';

  @override
  String planSetForDay(String day) {
    return '已替$day設定計畫';
  }

  @override
  String get planSaved => '計畫已儲存';

  @override
  String get planDiscardTitle => '要捨棄變更嗎？';

  @override
  String get planDiscardBody => '你做的變更不會儲存。';

  @override
  String get planDiscard => '捨棄';

  @override
  String get planEdit => '編輯計畫';

  @override
  String get planNameHint => '夏天、旅行…';

  @override
  String get planDaysQuestion => '哪幾天？';

  @override
  String get planDaysHint => '這幾天它會出現在飲食裡，一鍵就能記錄。';

  @override
  String get planDaysNone => '至少選一天，不然它不會出現在任何地方。';

  @override
  String get planNothingToLog => '這些餐已經記錄過了';

  @override
  String get planSave => '儲存計畫';

  @override
  String get planToday => '今天的計畫';

  @override
  String get planLogRest => '記錄其餘的';

  @override
  String get dishNew => '建立我的料理';

  @override
  String get dishNewHint => '選好食材和份量，儲存後一鍵記錄。';

  @override
  String get dishEdit => '編輯料理';

  @override
  String get dishNameHint => '例如：媽媽煮的扁豆';

  @override
  String get dishIngredients => '食材';

  @override
  String get dishEmptyHint => '依你平常吃的份量，加入裡面的東西。';

  @override
  String get dishSave => '儲存料理';

  @override
  String get dishNeedsName => '替它取個名字';

  @override
  String get dishNeedsItems => '至少加入一種食材';

  @override
  String get suppHistory => '最近 14 天';

  @override
  String suppTakenOf(int n, int total) {
    return '已吃 $n/$total';
  }

  @override
  String get suppNoReminder => '不提醒';

  @override
  String get suppMarkTaken => '標記為已吃';

  @override
  String get suppUnmark => '取消標記';

  @override
  String get suppEdit => '編輯';

  @override
  String get mealMoveTo => '移到';

  @override
  String get mealClear => '清空這一餐';

  @override
  String get mealCleared => '這一餐已清空';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已移動 $count 種食物');
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => '重複一整天';

  @override
  String createFoodNamed(String name) {
    return '建立「$name」';
  }

  @override
  String get entryDay => '日期';

  @override
  String get movedToDay => '已移動';

  @override
  String get favFoodsHint => '點一下食物上的 ☆';

  @override
  String get favFoodsEmpty => '點一下任何食物的星號，就能把它留在這裡，隨手可用。';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 餐');
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty => '從餐的 ••• 選單儲存，或自己組一道料理。';

  @override
  String get sugarLimitLabel => '糖上限';

  @override
  String get sodiumLimitLabel => '鈉上限';

  @override
  String get waterOptions => '喝水選項';

  @override
  String get waterNone => '還沒有記錄喝水。';

  @override
  String get waterDailyGoal => '每日喝水';

  @override
  String get trackersScreen => '螢幕';

  @override
  String get vesselMotion => '晃動的水和搖搖杯';

  @override
  String get vesselMotionHint => '如果螢幕感覺卡卡的就關掉：杯子一樣會裝滿，只是不再晃動。';

  @override
  String get planFixedWeek => '固定每週';

  @override
  String get planRotation => '輪換';

  @override
  String get rotationTitle => '輪換';

  @override
  String get rotationHint => '不論星期幾，下一次就是上次之後的那個。';

  @override
  String get rotationEmpty => '按你要做的順序加入計畫：A、B、C…';

  @override
  String rotationProgress(int done, int total) {
    return '本輪已完成 $done/$total';
  }

  @override
  String get rotationNext => '下一個';

  @override
  String get rotationAdd => '加入計畫';

  @override
  String get rotationPickHint => '依點選的順序加入。';

  @override
  String get rotationSkip => '跳到下一個';

  @override
  String get rotationRestart => '開始新一輪';

  @override
  String get rotationMakeNext => '設為下一個';

  @override
  String get rotationRemove => '移出輪換';

  @override
  String rotationPlace(int n, int total) {
    return '輪換第 $n/$total 個';
  }

  @override
  String get moveToDay => '改到另一天';

  @override
  String get moveToDayHint => '僅此一次；每週計畫不變。';

  @override
  String get movedToast => '訓練已改期';

  @override
  String get backToPlan => '恢復每週計畫';

  @override
  String get tomorrow => '明天';

  @override
  String get untrainedTab => '未練';

  @override
  String get untrainedRecent => '最近';

  @override
  String get untrainedLong => '很久前';

  @override
  String untrainedWaiting(String list) {
    return '最久沒練：$list';
  }

  @override
  String get untrainedAllRecent => '本週每塊肌肉都練到了，不錯。';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 天前', one: '昨天練過', zero: '今天練過');
    return '$_temp0';
  }

  @override
  String get neverTrained => '還沒練過';

  @override
  String get layoutSetting => '訓練檢視';

  @override
  String get layoutCards => '卡片';

  @override
  String get layoutList => '清單';

  @override
  String get layoutHint => '卡片一次顯示一個動作；清單把整次訓練按組放在一個畫面上。';

  @override
  String get layoutRowHint => '一次一個動作，或整次訓練清單';

  @override
  String get previousCol => '上次';

  @override
  String get usePrevious => '沿用上次的數值';

  @override
  String get skipShort => '略過';

  @override
  String get moveUp => '上移';

  @override
  String get moveDown => '下移';

  @override
  String get widgetNutritionOff => '在 設定 › 測試版 開啟飲食，才能使用這個小工具。';

  @override
  String get widgetPickShake => '選擇你的奶昔';

  @override
  String get heatRangeSetting => '活動日曆';

  @override
  String get heatRangeWeeks => '12 週';

  @override
  String get heatRangeYear => '12 個月';

  @override
  String get heatRangeHint => '12 個月顯示一整年。左右滑動可一路回看到你的第一次訓練。';

  @override
  String get pdfPlan => '計畫匯出為 PDF';

  @override
  String get pdfPlanHint => '一頁清爽的週計畫和所有訓練，可直接列印或傳送。';

  @override
  String get pdfExport => '匯出為 PDF';

  @override
  String get shakeTag => '這是奶昔';

  @override
  String get shakeTagHint => '會出現在「你的奶昔」';

  @override
  String get shakeNone => '替你的奶昔加上標記，這裡就只顯示它們。';

  @override
  String get shakeMarkLabel => '標記為奶昔';

  @override
  String get shakeNew => '新奶昔';

  @override
  String get shakeUntag => '不是奶昔';

  @override
  String get pdfKicker => '訓練計畫';

  @override
  String get pdfStatDays => '天 / 週';

  @override
  String get pdfStatMinutes => '分鐘 / 次';

  @override
  String pdfMinutes(int n) {
    return '約 $n 分鐘';
  }

  @override
  String get workoutNotesTitle => '動作備註';

  @override
  String get workoutNoteEvery => '每次';

  @override
  String get workoutNoteNext => '下一次';

  @override
  String get workoutNoteEveryHint => '每次做這個動作都會顯示，適合記座椅或滑輪的設定。';

  @override
  String get workoutNoteNextHint => '只在下一次顯示，之後自動消失。';

  @override
  String workoutNoteFromLast(String date) {
    return '上次留下 · $date';
  }

  @override
  String get workoutNoteHint => '座椅第 2 孔，滑輪 19…';

  @override
  String get notePinWorkout => '訓練時顯示';

  @override
  String get assistedSetting => '助力器械';

  @override
  String get assistedSettingHint => '配重在幫你，所以越少越好：紀錄和建議會往下走。';

  @override
  String get assistedRecordHint => '最少助力';

  @override
  String get trainAgainLabel => '還沒練？再提醒一次';

  @override
  String get trainAgainOff => '不用';

  @override
  String trainAgainAfter(int n) {
    return '+$n 小時';
  }

  @override
  String get trainAgainHint => '只提醒一次，且僅在當天還沒記錄訓練時。';

  @override
  String get notifTrainAgainBody => '今天還來得及練。';

  @override
  String nextDeload(int n) {
    return '減輕：連續 $n 次沒做滿次數';
  }

  @override
  String get historyTitle => '歷史';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 次訓練');
    return '$_temp0';
  }

  @override
  String get historyEmpty => '本月沒有訓練';

  @override
  String get historyEmptyHint => '左右滑動或點箭頭查看其他月份。';

  @override
  String historyMore(int n) {
    return '另外 $n 個';
  }

  @override
  String get stopwatch => '碼錶';

  @override
  String get proteinSource => '蛋白質來源';

  @override
  String get proteinMixedShort => '混合';

  @override
  String get kcalActive => '活動';

  @override
  String get kcalEstimated => '估算';

  @override
  String get kcalYours => '你的數值';

  @override
  String kcalTotalRest(String value) {
    return '合計 $value，含靜息消耗';
  }

  @override
  String get inclineLabel => '坡度';

  @override
  String get kcalUseOwn => '使用我的數值';

  @override
  String get kcalBackToEstimate => '恢復估算';

  @override
  String get kcalNeedsData => '填寫距離和時間即可估算熱量';

  @override
  String get kcalHowEstimated => '根據距離、時間、坡度和體重估算（ACSM 公式）。';

  @override
  String get kcalOwnTitle => '活動熱量';

  @override
  String get planMine => '我的計畫';

  @override
  String get planNew => '新計畫';

  @override
  String get planSaveWeek => '儲存本週';

  @override
  String get planSaveWeekHint => '把目前這週儲存為可隨時切回的計畫';

  @override
  String get planEmptyWeek => '從空白的一週開始';

  @override
  String get planEmptyWeekHint => '目前這週會儲存為計畫';

  @override
  String get planName => '計畫名稱';

  @override
  String get planRename => '重新命名';

  @override
  String get planDelete => '刪除計畫';

  @override
  String get plansHint => '對本週的修改會儲存到所選計畫';

  @override
  String get progression => '漸進方式';

  @override
  String get progManual => '手動';

  @override
  String get progManualHint => '不給建議：每次重量由你決定。';

  @override
  String get progLinear => '線性';

  @override
  String get progLinearHint => '完成所有次數就加重。';

  @override
  String get progDouble => '雙重漸進';

  @override
  String get progDoubleHint => '先把次數加到區間上限，再加重量。';

  @override
  String get progVolume => '次數、組數和重量';

  @override
  String get progVolumeHint => '先加次數到上限，再加一組，最後加重量。';

  @override
  String get progAmrap => '最後一組做到力竭';

  @override
  String get progAmrapHint => '最後一組：能做多少做多少。達到目標兩倍就加兩檔。';

  @override
  String get progStep => '加重幅度';

  @override
  String get progRange => '次數區間';

  @override
  String get progSets => '組數';

  @override
  String get progDeload => '失敗幾次後減重';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 次', one: '1 次');
    return '$_temp0';
  }

  @override
  String get progDeloadPct => '減重幅度';

  @override
  String get progApply => '自動填好下次訓練';

  @override
  String get progApplyHint => '關閉時只作為建議顯示。';

  @override
  String get nextMoreReps => '同樣重量，多做一次';

  @override
  String get nextAddSet => '多一組';

  @override
  String get nextAmrap => '最後一組：能做多少做多少';

  @override
  String leftAfterKcal(String kcal) {
    return '還剩 $kcal';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return '還剩 $kcal 和 $grams g 蛋白質';
  }

  @override
  String leftAfterOver(String kcal) {
    return '超出目標 $kcal';
  }

  @override
  String perDayUnit(String unit) {
    return '每天 $unit';
  }

  @override
  String get byZone => '按部位';

  @override
  String get importAlreadyHave => '你已經有這些課表了，可以作為副本再次新增。';

  @override
  String get importAsCopy => '新增為副本';

  @override
  String get routineExerciseNote => '訓練計畫備註';

  @override
  String get importRoutineNotes => '新增缺少的訓練計畫備註';

  @override
  String get routineNotesAdded => '已新增訓練計畫備註';

  @override
  String get importOwned => '已擁有';

  @override
  String get setDuplicated => '已複製這一組';

  @override
  String get setTypeCluster => '簇組';

  @override
  String get setTypeClusterInfo => '把一組拆成幾個小段，中間休息 15–30 秒。記錄總次數。';

  @override
  String timesBodyweight(String value) {
    return '體重的 $value 倍';
  }

  @override
  String get archiveRoutine => '封存課表';

  @override
  String get routineArchived => '已封存課表';

  @override
  String get archivedRoutines => '已封存';

  @override
  String get autoBackup => '自動備份';

  @override
  String get autoBackupHint => '把所有資料打包成 ZIP 存到你選的資料夾。用 Nextcloud、Syncthing 等同步 App 同步這個資料夾，就能在手機之外留一份副本。';

  @override
  String get autoBackupFolder => '選擇資料夾';

  @override
  String get autoBackupNoFolder => '尚未選擇資料夾';

  @override
  String get autoBackupOff => '關閉';

  @override
  String get autoBackupWorkout => '每次訓練後';

  @override
  String get autoBackupDaily => '每天一次';

  @override
  String get autoBackupWeekly => '每週一次';

  @override
  String get autoBackupOnLeave => '離開 App 時';

  @override
  String get autoBackupKeep => '保留份數';

  @override
  String get autoBackupNow => '立即備份';

  @override
  String autoBackupLast(String when) {
    return '上次備份 $when';
  }

  @override
  String get autoBackupNever => '還沒有備份';

  @override
  String get autoBackupLost => '上次備份沒能儲存，請重新選擇資料夾。';

  @override
  String get autoBackupSaved => '備份已儲存';

  @override
  String get prepPortions => '份數';

  @override
  String get rotationAddRest => '新增休息日';

  @override
  String get rotationRestHint => '隔天會自動跳過';

  @override
  String get rotationRestToday => '今天';

  @override
  String get rotationSkipRest => '跳過這個休息日';

  @override
  String rotationRestUpNext(String name) {
    return '接下來：$name';
  }

  @override
  String get trainAnyway => '照樣訓練';

  @override
  String get healthTitle => '健康';

  @override
  String get healthSetting => '健康資料';

  @override
  String get healthSettingHint => '在進度中顯示 Health Connect 資料';

  @override
  String get healthPickTitle => '健康資料';

  @override
  String get healthGroupHeart => '心臟';

  @override
  String get healthGroupVitals => '生命徵象';

  @override
  String get healthGroupActivity => '活動';

  @override
  String get healthRestingHr => '靜止心率';

  @override
  String get healthHeartRate => '平均心率';

  @override
  String get healthHrv => '心率變異度';

  @override
  String get healthSpo2 => '血氧';

  @override
  String get healthRespiration => '呼吸頻率';

  @override
  String get healthBloodPressure => '血壓';

  @override
  String get healthTemperature => '體溫';

  @override
  String get healthSleep => '睡眠';

  @override
  String get healthDistance => '距離';

  @override
  String get healthFloors => '爬升樓層';

  @override
  String get healthElevation => '累計爬升';

  @override
  String get healthActiveKcal => '活動熱量';

  @override
  String get healthNoData => '尚無資料';

  @override
  String get healthReadFailed => '無法讀取';

  @override
  String get healthAllow => '輕觸以允許';

  @override
  String get healthLast7 => '最近 7 天';

  @override
  String get healthAvg30 => '30 天平均';

  @override
  String get healthLow => '最低';

  @override
  String get healthHigh => '最高';

  @override
  String get healthFrom => '來自 Health Connect · 最近 30 天';

  @override
  String get healthBpm => '次/分';

  @override
  String get healthBreaths => '次/分';

  @override
  String get weekTab => '本週';

  @override
  String get muscleSetsList => '各肌群組數';

  @override
  String get fatTrans => '反式';

  @override
  String get fatTypesHint => '可選。標籤上沒有的留空即可。';

  @override
  String get sessionPhotos => '訓練照片';

  @override
  String get sessionPhotosAdd => '新增照片';

  @override
  String get sessionPhotosHint => '也會保存在「你的照片」中。';

  @override
  String get ladderTitle => '進階';

  @override
  String get ladderHint => '依由易到難排列步驟。連續兩次訓練完成 3 組 8 次（慢速動作 5 次）後，StrideLift 會建議下一步。';

  @override
  String get ladderBuiltIn => '以應用程式內建的進階為基礎。新增、刪除或重新排序步驟後，就屬於此課表。';

  @override
  String get ladderNone => '還沒有。輕觸以建立。';

  @override
  String ladderStep(int n, int total) {
    return '第 $n 步，共 $total 步';
  }

  @override
  String get ladderAdd => '新增步驟';

  @override
  String get ladderInRoutine => '在課表中';

  @override
  String get ladderClear => '使用內建的';

  @override
  String get ladderPick => '選擇一個步驟';

  @override
  String get periodWeek => '本週';

  @override
  String get periodMonth => '本月';

  @override
  String get periodYear => '今年';

  @override
  String get periodAll => '全部時間';

  @override
  String get settingsSearch => '搜尋設定';

  @override
  String get settingsNoResults => '沒有這個名稱的設定';

  @override
  String get settingsGroupApp => '你的 App';

  @override
  String get settingsGroupHome => '首頁與延伸功能';

  @override
  String get settingsGroupData => '資料與說明';

  @override
  String get healthAllowAll => '全部開啟';

  @override
  String get healthSeeAll => '查看全部';

  @override
  String get healthPinTitle => '顯示在卡片上';

  @override
  String get healthPinHint => '為進度卡片最多選 3 項。';

  @override
  String get blurSetting => '模糊效果';

  @override
  String get blurSettingHint => '手機卡頓時關閉';

  @override
  String get lowEndTitle => '你的手機記憶體較少';

  @override
  String get lowEndBody => '關閉模糊後會更流暢。可在 設定 → 一般 重新開啟。';

  @override
  String get lowEndOff => '關閉模糊';

  @override
  String get lowEndKeep => '保留';

  @override
  String get momentsThisMonth => '本月';

  @override
  String get momentsDays => '有照片的天數';

  @override
  String get awardsPick => '選擇顯示在個人檔案';

  @override
  String get awardsPickHint => '點選你想在個人檔案展示的';

  @override
  String get gymPassPicture => '儲存一張條碼照片';

  @override
  String get gymPassPictureHint => '適用於應用程式讀不出的條碼：以最高亮度顯示你的照片';

  @override
  String get gymPassPictureFormat => '照片';

  @override
  String get gymPassUsePicture => '儲存照片';

  @override
  String get gymPassChangePicture => '更換照片';

  @override
  String get cropTitle => '裁切條碼';

  @override
  String get cropHint => '拖動四角，只留下條碼';

  @override
  String get rotatePhoto => '旋轉';

  @override
  String get cardioNoSets => '有氧不計入每週各肌群組數';

  @override
  String get countsAsWater => '計入喝水';

  @override
  String get countsAsWaterHint => '適用於用水沖泡的奶昔：記錄時也會計入喝水';

  @override
  String get waterPerServing => '每份含水';

  @override
  String get estOneRm => '估算 1RM';

  @override
  String get newInWorkout => '本次訓練新增';

  @override
  String newInWorkoutHint(String routine) {
    return '用剛做的組數把它加到$routine。計畫的其他部分不變。';
  }

  @override
  String get addedToRoutine => '已加入';

  @override
  String get addShort => '加入';

  @override
  String get allTimeLifted => '總舉重量';

  @override
  String get pctBodyweight => '體重占比';

  @override
  String get ofBodyweight => '占你體重';

  @override
  String get recoveryStateMid => '恢復中';

  @override
  String get recoveryStateReady => '已就緒';

  @override
  String recoveringIn(String time) {
    return '$time後進入恢復中';
  }

  @override
  String readyIn(String time) {
    return '$time後就緒';
  }

  @override
  String get recoveryReadyNow => '可以再練了';

  @override
  String get restAfterThisSet => '這一組後的休息';

  @override
  String restUsual(String time) {
    return '平時:$time';
  }

  @override
  String get restJustToday => '只限今天這一組';

  @override
  String get restUseUsual => '恢復平時的休息';

  @override
  String get restChange => '修改';

  @override
  String get noRestTimer => '不計時';

  @override
  String get sessionMuscles => '本次訓練的肌肉';

  @override
  String get sessionMusclesHint => '淺色是還沒練的,亮色是已完成。按肌肉統計組數,輔助肌算一半。';

  @override
  String get miniBodySetting => '計畫上的小肌肉圖';

  @override
  String get miniBodySettingHint => '每個計畫練到的肌肉';

  @override
  String get balanceTitle => '力量平衡';

  @override
  String get balanceWhy => '原理';

  @override
  String get balanceGood => '你的基礎動作很平衡';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift落後了:大約還差$gap';
  }

  @override
  String get balanceHint => '把你最近4個月的估算1RM與經典比例對比:深蹲100%、硬舉120%、臥推75%、划船52%、肩推45%。明顯低於其他動作的通常是弱點。';

  @override
  String get balanceEven => '平衡';

  @override
  String get balanceBehindShort => '落後';

  @override
  String get balanceAheadShort => '領先';

  @override
  String get holdProgress => '按時間進階';

  @override
  String get holdProgressHint => '每組都撐住時增加秒數';

  @override
  String holdProgressOn(int s) {
    return '每次撐住所有組 +$s 秒';
  }

  @override
  String get paceTitle => '每週速度';

  @override
  String get paceOn => '節奏正好';

  @override
  String get paceTooFast => '比你設定的範圍快';

  @override
  String get paceTooSlow => '比你設定的範圍慢';

  @override
  String get paceWrongWay => '方向反了';

  @override
  String get paceDrifting => '波動超過維持的範圍';

  @override
  String get paceSetAim => '點按設定目標';

  @override
  String get paceBasis => '取最近3週體重的趨勢,一頓鹹晚餐騙不了它。';

  @override
  String get paceAimTitle => '你的目標是?';

  @override
  String get paceAimHint => '卡片會告訴你每週速度是否合適';

  @override
  String get paceLose => '減重';

  @override
  String get paceHold => '維持';

  @override
  String get paceGain => '增重';

  @override
  String get paceAuto => '自動';

  @override
  String get paceLoseRange => '每週體重的0.5–1%';

  @override
  String get paceHoldRange => '每週0.25%以內';

  @override
  String get paceGainRange => '每週體重的0.25–0.5%';

  @override
  String get paceAutoHint => '根據你的目標體重';

  @override
  String get weekShort => '週';

  @override
  String get weightStack => '配重片';

  @override
  String get weightStackHint => '這台器材真實的重量。+ 和 −、進階和減量只會落在這些值上。';

  @override
  String get weightStackOff => '關閉:一般重量級距';

  @override
  String get stackFrom => '從';

  @override
  String get stackTo => '到';

  @override
  String get stackEvery => '每隔';

  @override
  String get stackFill => '填入配重';

  @override
  String get stackTapToFix => '點按某個重量可修正特殊值或刪除。';

  @override
  String get stackAddWeight => '加入重量';

  @override
  String get stackEditWeight => '插銷處重量';

  @override
  String get stackClear => '刪除配重';

  @override
  String stackCount(int n) {
    return '$n格';
  }

  @override
  String get healthLinksTitle => '與訓練連動';

  @override
  String get healthLinkHeart => '手錶心率';

  @override
  String get healthLinkHeartHint => '每次訓練的平均與最高心率,不論哪支手錶記錄';

  @override
  String get healthLinkWeight => '其他 App 的體重';

  @override
  String get healthLinkWeightHint => '體重計最近30天的資料。絕不覆蓋你自己輸入的紀錄。';

  @override
  String get healthLinkDenied => 'Health Connect沒有授權';

  @override
  String get healthOpenSettings => '開啟';

  @override
  String hrMaxShort(int bpm) {
    return '最高 $bpm';
  }

  @override
  String get setNote => '本組備註';

  @override
  String get setNoteHint => '握法、不適、有用的小技巧…';

  @override
  String setNoteLast(String note) {
    return '上次:$note';
  }

  @override
  String get lastTimeNotes => '上次';

  @override
  String setNoteLine(int n, String note) {
    return '第$n組 · $note';
  }

  @override
  String get newMeasure => '新測量項';

  @override
  String get newMeasureHint => '想追蹤什麼都行:手腕、靜息心率、體水分…';

  @override
  String get measureKindLength => '長度';

  @override
  String get measureKindLengthHint => '和其他項一樣用公分或英吋';

  @override
  String get measureKindOther => '其他';

  @override
  String get measureKindOtherHint => '用你自己的單位';

  @override
  String get measureUnit => '單位';

  @override
  String get measureUnitHint => '毫米、次/分、公斤…';

  @override
  String get measureNameHint => '手腕、靜息心率…';

  @override
  String get measureRename => '重新命名';

  @override
  String measureDeleteTitle(String name) {
    return '刪除$name?';
  }

  @override
  String get measureDeleteBody => '記錄過的數值也會一併刪除。';

  @override
  String get measureDelete => '刪除此測量項';

  @override
  String get measureEvery => '提醒我測量';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n天後', one: '明天', zero: '今天');
    return '$_temp0';
  }

  @override
  String get measureDueNow => '該測量了';

  @override
  String get notifMeasureChannel => '身體測量';

  @override
  String get notifMeasureChannelWhy => '到了再次測量的時候提醒你。';

  @override
  String get notifMeasureTitle => '該測量了';

  @override
  String notifMeasureBody(int n) {
    return '距上次已過$n天。同一位置,同一時段。';
  }

  @override
  String get healthLinkWrite => '儲存你的訓練';

  @override
  String get healthLinkWriteHint => '每次完成的訓練會帶著時間和類型寫入 Health Connect,讓其他 App 也能計入。也會傳送最近30天。';

  @override
  String get healthWorkoutTitle => '訓練';

  @override
  String get circuits => '計時循環';

  @override
  String get circuitsHint => '照時鐘訓練和休息,一輪接一輪';

  @override
  String get newCircuit => '新循環';

  @override
  String get editCircuit => '編輯循環';

  @override
  String get circuitDefaultName => '循環';

  @override
  String get circuitNameHint => '名稱,如核心收尾';

  @override
  String get circuitRounds => '輪數';

  @override
  String get circuitRoundRest => '輪間休息';

  @override
  String get circuitWork => '訓練';

  @override
  String get circuitRest => '休息';

  @override
  String get circuitAdd => '新增動作';

  @override
  String get circuitEmpty => '按你要做的順序新增動作。同一個動作可以出現兩次,例如左右兩側的側棒式。';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(steps, locale: localeName, other: '$steps個動作');
    String _temp1 = intl.Intl.pluralLogic(rounds, locale: localeName, other: '$rounds輪');
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => '開始';

  @override
  String get circuitGetReady => '準備';

  @override
  String circuitRoundOf(int n, int total) {
    return '第$n輪,共$total輪';
  }

  @override
  String circuitNext(String name) {
    return '下一個:$name';
  }

  @override
  String get circuitFinishLine => '最後一個就完成';

  @override
  String get circuitDone => '循環完成';

  @override
  String circuitDoneBody(String time) {
    return '$time · 已儲存到紀錄';
  }

  @override
  String get circuitStopTitle => '停止循環?';

  @override
  String get circuitStopBody => '已完成的部分會儲存到紀錄。';

  @override
  String get circuitStop => '停止';

  @override
  String get circuitKeepGoing => '繼續';

  @override
  String circuitDeleteTitle(String name) {
    return '刪除$name?';
  }

  @override
  String get circuitDeleteBody => '用它完成的訓練會留在紀錄裡。';

  @override
  String get circuitPickExercise => '選擇動作';

  @override
  String get circuitNoSteps => '至少新增一個動作';

  @override
  String get circuitPrevious => '上一個';

  @override
  String get circuitUpNext => '接下來';

  @override
  String get foodGroupNew => '新分類';

  @override
  String get foodGroupHint => '即食餐、冷凍…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 種食物', zero: '還沒有食物');
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return '要刪除 $name 嗎？';
  }

  @override
  String get foodGroupDeleteBody => '你的食物都會保留，只是不再屬於這個分類。';

  @override
  String onbHello(String name) {
    return '你好,$name';
  }

  @override
  String get onbPlaceHero => '個可做的動作';

  @override
  String get settingsRests => '休息';

  @override
  String get settingsDuring => '訓練時';

  @override
  String get settingsLook => '外觀';

  @override
  String get importCardTitle => '把你的訓練紀錄搬過來';

  @override
  String get importCardBody => '支援 Hevy、Strong、FitNotes 等';

  @override
  String get checkInTitle => '狀態如何？';

  @override
  String get checkInSleep => '睡眠';

  @override
  String get checkInEnergy => '精神';

  @override
  String get checkInSkip => '選填';

  @override
  String get checkInLevel1 => '很差';

  @override
  String get checkInLevel2 => '不太好';

  @override
  String get checkInLevel3 => '普通';

  @override
  String get checkInLevel4 => '不錯';

  @override
  String get checkInLevel5 => '很好';

  @override
  String get checkInSetting => '睡眠與精神';

  @override
  String get checkInSettingHint => '每次訓練結束時詢問';

  @override
  String get readinessTitle => '睡眠與精神';

  @override
  String get readinessWaiting => '繼續替訓練評分';

  @override
  String get readinessWaitingHint => '經過幾天好壞不同的狀態後，你會看到它們如何影響你的重量。';

  @override
  String readinessSleepLess(int n) {
    return '睡眠不足的日子你的重量少 $n%';
  }

  @override
  String readinessSleepMore(int n) {
    return '有趣：睡眠不足的日子你的重量反而多 $n%';
  }

  @override
  String get readinessSleepNone => '睡眠幾乎不影響你的重量';

  @override
  String readinessEnergyLess(int n) {
    return '精神差的日子你的重量少 $n%';
  }

  @override
  String readinessEnergyMore(int n) {
    return '精神差的日子你的重量仍多 $n%';
  }

  @override
  String get readinessEnergyNone => '精神幾乎不影響你的重量';

  @override
  String get readinessHint => '把每個估算 1RM 與前 90 天的最佳成績比較。';

  @override
  String get readinessLast30 => '最近 30 天平均';

  @override
  String get kindSport => '運動';

  @override
  String get clearWorkouts => '只刪除訓練';

  @override
  String get clearWorkoutsNone => '沒有可刪除的訓練';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '刪除 $n 次訓練？');
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody => '紀錄、最佳成績和獎章會被刪除。訓練計畫、動作、照片、圍度、營養和設定會保留。如果可能想復原，請先匯出備份。';

  @override
  String get clearWorkoutsConfirm => '刪除訓練';

  @override
  String get clearWorkoutsDone => '已刪除訓練';

  @override
  String get reportTitle => '報告';

  @override
  String get reportHint => '選擇日期，以 PDF 或 CSV 分享';

  @override
  String get reportCustom => '其他';

  @override
  String get reportPickRange => '選擇日期';

  @override
  String get reportEmpty => '這段期間沒有紀錄。';

  @override
  String get reportKicker => '訓練報告';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 天');
    return '$_temp0';
  }

  @override
  String get reportWorkouts => '訓練';

  @override
  String get reportPerWeek => '每週';

  @override
  String get reportHours => '小時';

  @override
  String get reportVsPrev => '百分比與緊接在前的相同天數比較。';

  @override
  String get reportRecords => '新紀錄';

  @override
  String get reportLifts => '動作';

  @override
  String get reportSessionsCol => '天數';

  @override
  String get reportBestCol => '最佳 1RM';

  @override
  String get reportChangeCol => '變化';

  @override
  String get reportBestHint => '最佳 1RM 根據你的組數估算。變化比較本報告中該動作的第一天和最後一天。';

  @override
  String get reportMuscles => '每塊肌肉的組數';

  @override
  String get reportBody => '身體與恢復';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '營養 · $n 天平均');
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 項新紀錄');
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 個動作');
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return '每天 $kcal，蛋白質 $protein g · 已記錄 $days 天';
  }

  @override
  String get reportSharePdf => '分享 PDF';

  @override
  String get reportShareCsv => '匯出 CSV';

  @override
  String get reportChooseCsv => '選擇要分享的 CSV 檔案。';

  @override
  String get reportWeighIns => '體重紀錄';

  @override
  String get reportSessionDetails => '訓練詳情';

  @override
  String get reportShareCsvBoth => '匯出 CSV（訓練與營養）';

  @override
  String fastMinutes(int n) {
    return '$n 分鐘';
  }

  @override
  String fastHours(int n) {
    return '$n 小時';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h 小時 $m 分鐘';
  }

  @override
  String get fastTracker => '間歇性斷食';

  @override
  String fastTitle(int fast, int eat) {
    return '斷食 $fast:$eat';
  }

  @override
  String get fastOptions => '斷食選項';

  @override
  String get fastWindowOpen => '進食窗口已開啟';

  @override
  String get fastLeft => '剩餘';

  @override
  String get fastDoneLabel => '達成目標';

  @override
  String get fastIdle => '在最後一餐之後開始';

  @override
  String fastLast(String time) {
    return '上次斷食：$time';
  }

  @override
  String fastStreak(int n) {
    return '連續 $n 次';
  }

  @override
  String fastReached(String time) {
    return '超過目標 $time';
  }

  @override
  String fastEndsAt(String time) {
    return '$time 結束';
  }

  @override
  String fastSince(String time) {
    return '自 $time 起';
  }

  @override
  String get fastStartedAt => '你什麼時候開始斷食的？';

  @override
  String get fastStart => '開始斷食';

  @override
  String fastFromMeal(String time) {
    return '從 $time 起';
  }

  @override
  String get fastEnd => '結束斷食';

  @override
  String get fastCancel => '取消這次斷食';

  @override
  String get fastPlan => '斷食計畫';

  @override
  String get fastPlanHint => '斷食時數 : 進食時數';

  @override
  String get fastThisWeek => '最近 7 天';

  @override
  String get fastCount => '斷食次數';

  @override
  String get fastReachedCount => '達成';

  @override
  String get fastAverage => '平均';

  @override
  String get fastHistory => '最近的斷食';

  @override
  String get notifFastLiveChannel => '斷食進行中';

  @override
  String get notifFastLiveChannelWhy => '斷食期間安靜的倒數計時。';

  @override
  String get notifFastChannel => '斷食';

  @override
  String get notifFastChannelWhy => '斷食結束時通知你。';

  @override
  String get notifFastLiveTitle => '斷食中';

  @override
  String notifFastLiveBody(String time) {
    return '進食窗口將在 $time 開啟';
  }

  @override
  String get notifFastDoneTitle => '斷食完成';

  @override
  String notifFastDoneBody(int n) {
    return '$n 小時。進食窗口已開啟。';
  }

  @override
  String get newExerciseHint => '只需填寫名稱。其他資訊有幫助，也可以之後再加。';

  @override
  String get supportThanksTitle => '謝謝你在這裡 🤍';

  @override
  String get supportThanksBody =>
      'StrideLift 永遠免費，沒有廣告，也沒有任何隱藏收費。\n\n如果它對你的訓練有幫助，請我喝杯咖啡會讓我開心一整天 ☕\n如果不方便也沒關係：在 GitHub 上點一顆星也一樣 ⭐';

  @override
  String get perfSetting => '效能';

  @override
  String get perfSheetHint => 'StrideLift 要用掉手機多少效能。下面每一項都能分開調整。';

  @override
  String get perfLite => '省電';

  @override
  String get perfLiteHint => '沒有模糊，動態更平緩。適合跑不太動的手機。';

  @override
  String get perfBalanced => '平衡';

  @override
  String get perfBalancedHint => '有模糊和動畫，又不耗電。';

  @override
  String get perfMax => '極致';

  @override
  String perfMaxHint(int hz) {
    return '更細緻的模糊，螢幕 $hz Hz。適合高階手機。';
  }

  @override
  String get perfMaxHintNoHz => '處處更細緻的模糊。適合高階手機。';

  @override
  String get perfCustom => '自訂';

  @override
  String get perfTweak => '微調';

  @override
  String get perfFine => '細緻模糊';

  @override
  String get perfFineHint => '面板後方邊緣更柔和、背景更清晰';

  @override
  String perfHz(int hz) {
    return '螢幕 $hz Hz';
  }

  @override
  String get perfHzHint => '捲動全都更順，只多耗一點電';

  @override
  String get lowEndLiteBody => '省電模式（沒有模糊，動態更平緩）在這支手機上會更順。可以在 設定 → 一般 → 效能 更改。';

  @override
  String get lowEndLiteOn => '開啟省電';

  @override
  String get dayOffHint => '連續紀錄和提醒都不會打擾這一天';

  @override
  String get dayOffTrained => '我有練，只是沒記錄';

  @override
  String get dayOffSick => '生病';

  @override
  String get dayOffTravel => '旅行';

  @override
  String get dayOffInjury => '受傷';

  @override
  String get dayOffRest => '休息';

  @override
  String get altsTitle => '替代動作';

  @override
  String get altsHint => '以防器材有人在用';

  @override
  String altsPickHint(int count) {
    return '最多選 $count 個。器材有人在用時，一鍵換掉。';
  }

  @override
  String get placeDumbbells => '啞鈴';

  @override
  String get dumbbellsHint => '單支啞鈴的重量。在這裡，漸進加重和 + − 按鈕只會落在這些數值上。';

  @override
  String get dumbbellOther => '其他重量';

  @override
  String get tuneTitle => '今天的訓練量';

  @override
  String get tuneHint => '告訴我每塊肌肉的感覺，我會替下次調整組數。';

  @override
  String get tuneLess => '太少';

  @override
  String get tuneRight => '剛好';

  @override
  String get tuneMore => '太多';

  @override
  String tuneNext(String sets, String name) {
    return '下次：$name $sets';
  }

  @override
  String get tuneSame => '下次維持不變';

  @override
  String get tuneSetting => '依肌肉調整組數';

  @override
  String get tuneSettingHint => '練完一份課表後替每塊肌肉評分，組數會自動調整';

  @override
  String insightLoad(int pct) {
    return '比你平常一週多 $pct % 的組數。注意恢復。';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle：已經 $days 天沒練了。';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return '你推多於拉：四週內 $a 組對 $b 組。';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return '你拉多於推：四週內 $a 組對 $b 組。';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name：比上個月強了 $pct %。';
  }

  @override
  String recapPull(String month) {
    return '繼續下拉查看你的$month';
  }

  @override
  String get recapRelease => '放開';

  @override
  String recapHi(String name) {
    return '你好，$name';
  }

  @override
  String recapReady(String month) {
    return '看看你在$month都練了什麼？';
  }

  @override
  String get recapGo => '開始';

  @override
  String recapEmpty(String month) {
    return '$month還沒有訓練。完成第一次就能解鎖。';
  }

  @override
  String get recapClose => '關閉';

  @override
  String get recapShare => '分享';

  @override
  String get recapWorkoutsKicker => '這個月你訓練了';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '次');
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '分布在$n天', one: '只在1天');
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => '槓鈴下的時間';

  @override
  String recapLongest(String time, String date) {
    return '最長訓練：$time，$date';
  }

  @override
  String get recapVolumeKicker => '你舉起了';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '相當於舉起$count輛車', one: '相當於舉起一輛車');
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return '最多：$name，$volume';
  }

  @override
  String get recapMuscleKicker => '本月肌肉';

  @override
  String get recapRecordsKicker => '新紀錄';

  @override
  String recapNoRecords(int n) {
    return '這次沒有新紀錄，但你完成了$n組。';
  }

  @override
  String get recapHabitKicker => '你的時段';

  @override
  String recapHabitStart(String time) {
    return '你通常在$time開始';
  }

  @override
  String get recapShareKicker => '你的月度回顧，可以分享了';

  @override
  String get recapTickWorkouts => '訓練';

  @override
  String get recapTickTime => '時間';

  @override
  String get recapTickVolume => '負重';

  @override
  String get recapTickRecords => '紀錄';

  @override
  String recapAvg(int n) {
    return '平均每次$n分鐘';
  }

  @override
  String get recapLiftKicker => '本月動作';

  @override
  String get recapBest => '最佳';

  @override
  String get recapTimes => '天數';

  @override
  String get recapDaysLabel => '天數';

  @override
  String get recapAvgLabel => '平均';

  @override
  String recapCalendarLine(int workouts, int days) {
    return '$days天訓練$workouts次';
  }

  @override
  String get recapFavLabel => '你的日子';

  @override
  String get recapWatermark => '免費健身日誌';

  @override
  String get recapTickSteps => '步數';

  @override
  String get recapTickFood => '飲食';

  @override
  String get recapCardioKicker => '有氧';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n次訓練', one: '1次訓練');
    return '$_temp0共$minutes分鐘';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n次有氧訓練');
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return '最常做：$name';
  }

  @override
  String get recapStepsKicker => '你走了';

  @override
  String get recapStepsWord => '步';

  @override
  String recapStepsAvg(String value) {
    return '日均$value';
  }

  @override
  String recapStepsBest(String value, String date) {
    return '最佳一天：$value，$date';
  }

  @override
  String get recapFoodKicker => '你的餐盤';

  @override
  String get recapLiftRest => '緊隨其後';

  @override
  String recapSameAs(String month) {
    return '與$month持平';
  }

  @override
  String recapMoreThan(String value, String month) {
    return '比$month多$value';
  }

  @override
  String recapLessThan(String value, String month) {
    return '比$month少$value';
  }

  @override
  String get recapTickMedals => '獎牌';

  @override
  String get recapTickSleep => '睡眠';

  @override
  String get recapMedalsKicker => '獲得的獎牌';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '還有$n枚');
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => '你睡了';

  @override
  String get recapSleepAvg => '平均每晚';

  @override
  String recapSleepBest(String value, String date) {
    return '最佳一晚：$value，$date';
  }

  @override
  String get recapCardSummary => '總結';

  @override
  String get recapCardCalendar => '日曆';

  @override
  String get recapCardLift => '動作';

  @override
  String get recapPeakKicker => '最艱苦的一次訓練';

  @override
  String get recapTickPeak => '訓練';

  @override
  String get recapFreshKicker => '本月首次嘗試';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '個新動作');
    return '$_temp0';
  }

  @override
  String get recapTickFresh => '新';

  @override
  String recapStreak(int n) {
    return '連續$n天，你的最長連續紀錄';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n次訓練');
    return '一年前：$_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return '本月遺漏：$muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return '每日蛋白質 · 目標 $goal g';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '出現在餐盤$n天');
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => '蛋白質 · g/天';

  @override
  String get recapFoodGoalDays => '達標';

  @override
  String get recapFoodWaterLabel => '飲水/天';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n天');
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => '本月食物';

  @override
  String get onbSpeedTitle => '讓它跑得順';

  @override
  String get onbSpeedWhy => '你的手機好像有點吃力。把這些關掉，一切都會更順：試試看，再看看預覽。';

  @override
  String get onbSpeedMotion => '動畫';

  @override
  String get onbSpeedBlurHint => '面板和列後方的毛玻璃';

  @override
  String get onbSpeedMotionHint => '滑入的畫面和面板';

  @override
  String get onbSpeedLater => '隨時都能在 設定 › 一般 › 效能 更改。';

  @override
  String get notifSoundSetting => '通知音效';

  @override
  String get notifSoundRowHint => '每種提醒的音效';

  @override
  String get notifSoundHint => '替每種提醒選一個音效。「手機音效」會開啟手機裡的音效，大多數手機還能在那裡加入你自己的歌。';

  @override
  String get notifSoundTrain => '訓練';

  @override
  String get notifSoundFood => '飲食、補充品和斷食';

  @override
  String get notifSoundOther => '相片和身體圍度';

  @override
  String get notifSoundNormal => '預設';

  @override
  String get notifSoundPhone => '手機音效';

  @override
  String get notifSoundSilent => '靜音';

  @override
  String get notifSoundPhoneHint => '點一下試聽，會立即儲存。';

  @override
  String get notifSoundMore => '其他檔案…';

  @override
  String get notifSoundChange => '更改';

  @override
  String get workoutNoteAdd => '置頂備註：座椅、握法、器材…';

  @override
  String get autoProgressSetting => '自動漸進';

  @override
  String get autoProgressRowHint => '它替下次給的建議';

  @override
  String get autoProgressOff => '關閉';

  @override
  String get autoProgressWeight => '加重量';

  @override
  String get autoProgressReps => '加次數';

  @override
  String get autoProgressHint =>
      '開始訓練時，StrideLift 會替每個動作填好下一步。選「加次數」時，每組每次加一下，加到 12 下後加重量，再從 8 下重新開始。每個動作仍可在它自己的頁面調整。';

  @override
  String get noteFolders => '資料夾';

  @override
  String get noteFolderNew => '新資料夾';

  @override
  String get noteFolderEdit => '編輯資料夾';

  @override
  String get noteFolderName => '資料夾名稱';

  @override
  String get noteFolderLabel => '資料夾';

  @override
  String get noteFolderNone => '不放進資料夾';

  @override
  String get noteFolderDelete => '要刪除資料夾嗎？';

  @override
  String get noteFolderDeleteBody => '筆記都會保留，只是移出這個資料夾。';

  @override
  String get foodArchivedToast => '食物已封存';

  @override
  String get planArchivedToast => '計畫已封存';

  @override
  String get suppArchivedToast => '補充品已封存';

  @override
  String get voiceSetting => '訓練語音';

  @override
  String get voiceSettingHint => '用手機的語音播報下一組，並替休息結束倒數';

  @override
  String get voiceHello => '語音已開啟';

  @override
  String voiceRest(String time) {
    return '休息 $time。';
  }

  @override
  String voiceNext(String name, String load) {
    return '下一個：$name，$load。';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$weight 做 $reps 下';
  }

  @override
  String voiceReps(int reps) {
    return '$reps 下';
  }

  @override
  String get voiceGo => '開始！';

  @override
  String get deloadSetting => '減量週';

  @override
  String get deloadOff => '永不';

  @override
  String deloadEvery(int weeks) {
    return '每 $weeks 週';
  }

  @override
  String get deloadHint => '每隔幾週安排輕鬆的一週來恢復：組數減半，重量減 10 %。這一週不計入漸進。';

  @override
  String get deloadRowHint => '每隔幾週輕鬆一週';

  @override
  String get deloadNow => '減量週';

  @override
  String get deloadNowHint => '今天組數減半，重量減 10 %';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks 週後',
      one: '下週',
      zero: '本週',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => '照常訓練';

  @override
  String get voiceSheetTitle => '語音怎麼運作';

  @override
  String get voicePointRest => '勾選一組後，它會告訴你休息時間和接下來要做什麼。';

  @override
  String get voicePointCount => '休息快結束時它會數 3、2、1，叫你回來。';

  @override
  String get voicePointPhone => '它使用手機的語音，在你的音樂上方播放。';

  @override
  String get voiceTry => '試聽語音';

  @override
  String get voiceNoEngine => '你的手機沒有開啟語音引擎。';

  @override
  String get voiceNoLang => '缺少你所用語言的語音。請在手機的語音設定裡下載。';

  @override
  String get voiceOpenSettings => '語音設定';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 分鐘');
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 秒');
    return '$_temp0';
  }

  @override
  String get voiceAnd => '';

  @override
  String get repRecordsTitle => '各次數的最佳重量';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '顆膠囊');
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '錠');
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '匙');
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '滴');
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '份');
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'IU';

  @override
  String get suppLeft => '剩餘量';

  @override
  String get suppLeftHint => '選填';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '還夠 $n 天');
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 天');
    return '$_temp0';
  }

  @override
  String get suppRanOut => '已用完';

  @override
  String get lightSession => '輕量訓練';

  @override
  String get lightSessionHint => '會存到歷史和統計，但不會改變你接下來的目標。';

  @override
  String get lightSessionNote => '不計入漸進';

  @override
  String get lightSessionOff => '關閉';

  @override
  String get eachSideRepsHint => '左右兩側的次數分開記錄。漸進以較弱的一側為準。';

  @override
  String get repsLeftCol => '次數 左';

  @override
  String get repsRightCol => '次數 右';

  @override
  String get repsLeftTitle => '左側次數';

  @override
  String get repsRightTitle => '右側次數';

  @override
  String sidesReps(int l, int r) {
    return '左$l 右$r';
  }

  @override
  String get progSchemeTitle => '重量漸進';

  @override
  String get groupMoveUp => '群組上移';

  @override
  String get groupMoveDown => '群組下移';

  @override
  String get mealAiRow => '問問 AI';

  @override
  String get mealAiRowHint => '複製請求，貼上回答';

  @override
  String get mealAiTitle => '用 AI 安排飲食';

  @override
  String get mealAiStepAsk => '提問';

  @override
  String get mealAiStepPaste => '貼上';

  @override
  String get mealAiWholeDay => '一整天';

  @override
  String get mealAiTarget => '目標';

  @override
  String mealAiLeft(String kcal, int protein) {
    return '今天你還剩 $kcal 和 $protein g 蛋白質';
  }

  @override
  String get mealAiStyle => '你的口味';

  @override
  String get mealAiTagProtein => '高蛋白';

  @override
  String get mealAiTagVeggie => '素食';

  @override
  String get mealAiTagVegan => '全素';

  @override
  String get mealAiTagNoGluten => '無麩質';

  @override
  String get mealAiTagNoLactose => '無乳糖';

  @override
  String get mealAiTagQuick => '快速';

  @override
  String get mealAiTagNoCook => '免開火';

  @override
  String get mealAiTagCheap => '省錢';

  @override
  String get mealAiNotesHint => '家裡有… 我不喜歡… 過敏…';

  @override
  String get mealAiOptions => '方案';

  @override
  String get mealAiCopy => '複製請求';

  @override
  String get mealAiCopied => '請求已複製';

  @override
  String get mealAiCopiedHint => '貼到你的 AI，再帶著回答回到這裡';

  @override
  String get mealAiShowText => '查看請求';

  @override
  String get mealAiHideText => '隱藏請求';

  @override
  String get mealAiPasteHint => '把 AI 的回答貼在這裡';

  @override
  String get mealAiReview => '檢查回答';

  @override
  String get mealAiUnreadable => '我在這段文字裡找不到任何食物';

  @override
  String get mealAiUnreadableHint => '請 AI 只傳 JSON，放在一個程式碼區塊裡，並使用請求中的格式。';

  @override
  String get mealAiCopyFix => '複製這句話';

  @override
  String mealAiOption(int n) {
    return '方案 $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return '加到$meal';
  }

  @override
  String get mealAiAddDay => '加到今天';

  @override
  String get mealAiAddPick => '加入';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '已加入 $n 種食物');
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => '存成食譜';

  @override
  String get mealAiSavePlan => '存成計畫';

  @override
  String get mealAiRecipeSaved => '食譜已儲存';

  @override
  String get mealAiPlanSaved => '計畫已儲存';

  @override
  String get mealAiFlagEstimated => 'AI 估算';

  @override
  String get mealAiFlagAdjusted => '已依巨量營養素修正熱量';

  @override
  String get mealAiFlagDoubtful => '數字對不起來，請檢查';

  @override
  String get mealAiFlagNoValues => '沒有營養數值';

  @override
  String get mealAiFlagNoAmount => '沒有提供份量';

  @override
  String get mealAiTruncated => '回答似乎被截斷了。我保留了完整的食物。';

  @override
  String get mealAiAmount => '份量';

  @override
  String mealAiTargetLine(String kcal) {
    return '目標 $kcal';
  }

  @override
  String get mealAiNothingChosen => '至少開啟一種食物';

  @override
  String get cholesterolLabel => '膽固醇';

  @override
  String get mealAiFlagMatched => '和你儲存的食物相同';

  @override
  String get mealAiNotSame => '不一樣';

  @override
  String get homeOrderRow => '區塊順序';

  @override
  String get homeOrderHint => '長按並拖曳，調整首頁的順序。';

  @override
  String get homeOrderFolders => '捷徑';

  @override
  String get equipNew => '新增';

  @override
  String get equipNewTitle => '新器材';

  @override
  String get equipNewHint => '例如：舉重腰帶';

  @override
  String get homeOrderWeekdays => '本週打勾';

  @override
  String get repsMaxTitle => '次數上限';

  @override
  String get repsRangeHint => '長按次數可設定範圍，例如 8-12。';

  @override
  String get repsRangeClear => '移除範圍';

  @override
  String get noteLinksLabel => '連結';

  @override
  String get noteLinkAdd => '加入連結';

  @override
  String get noteLinkEdit => '編輯連結';

  @override
  String get noteLinkNameHint => '名稱';

  @override
  String get noteLinkUrlHint => '網址';

  @override
  String get noteLinkInvalid => '這個網址看起來不對';

  @override
  String get changeRest => '動作之間休息';

  @override
  String get changeRestHint => '最後一組之後，下一個動作之前';

  @override
  String get notifSuppTake => '已吃';

  @override
  String get sideRest => '左右側之間休息';

  @override
  String get sideRestHint => '單側動作：第一個 ✓ 結束一側';

  @override
  String get gfxCompat => '相容圖形';

  @override
  String get gfxCompatHint => '適用於文字顯示錯亂的手機。模糊保留，部分效果會簡化';

  @override
  String get gfxRestartTitle => '要重新啟動 StrideLift 嗎？';

  @override
  String get gfxRestartBody => '它會關閉再開啟，以改變繪製螢幕的方式。你儲存的內容都不會遺失。';

  @override
  String get gfxRestart => '重新啟動';

  @override
  String get webSynced => '已同步另一台裝置的變更';

  @override
  String get webSyncedPhone => '手機上的變更已同步';

  @override
  String get webWelcomeBlurb => '所有內容都留在你自己的伺服器上。沒有帳號，沒有雲端，不用付費。';

  @override
  String get webOwnServer => '你的伺服器，你說了算';

  @override
  String get webOwnServerWhy => '沒有帳號，也沒有第三方雲端。你的資料就在你執行它的地方。';

  @override
  String get webServerSaved => '已儲存到你的伺服器';

  @override
  String get webServerOffline => '無法連上你的伺服器';

  @override
  String get webServerLocal => '已儲存在這個瀏覽器';

  @override
  String get webServerTitle => '你的伺服器';

  @override
  String webPhoneLast(String date) {
    return '手機最近一次的備份：$date';
  }

  @override
  String get webPhoneNone => '還沒有來自手機的備份';

  @override
  String get webPhoneScan => '從手機取得';

  @override
  String get webPhoneExport => '傳送到手機';

  @override
  String get webPhoneExportDone => '已放進共用資料夾。手機同步時會取走';

  @override
  String get webPhoneImported => '手機上的變更已同步';

  @override
  String get webPhoneNothing => '手機沒有新內容';

  @override
  String get webPhoneHow => '在手機上把自動備份開到一個用 Syncthing 同步的資料夾。伺服器和手機會自動取回彼此的變更，合併時絕不會刪除任何東西。';

  @override
  String get webPhoneGuide => '如何設定';

  @override
  String get webSignOut => '登出';

  @override
  String get wearSyncTitle => '手機';

  @override
  String get wearSyncNever => '尚未同步';

  @override
  String wearSyncLast(String when) {
    return '已於 $when 同步';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 次訓練等待傳到手機');
    return '$_temp0';
  }

  @override
  String get wearSyncNow => '立即同步';

  @override
  String get wearSyncHow => '在手機上開啟 設定 › Wear OS 手錶，並在兩邊都開啟 StrideLift。';

  @override
  String get routinesOrder => '調整課表順序';

  @override
  String get routinesOrderHint => '拖曳以變更顯示順序。';

  @override
  String get webPhoneOff => '這台伺服器關閉了手機同步';

  @override
  String get toolGroupBody => '身體';

  @override
  String get toolNameProtein => '蛋白質';

  @override
  String get toolTitleProtein => '每日蛋白質';

  @override
  String get toolDescProtein => '每天該吃多少蛋白質';

  @override
  String get toolHintProtein => '每天的公克數，分到各餐';

  @override
  String get proteinGoalLabel => '目標';

  @override
  String get proteinExplain => '依據大多數研究對訓練族群一致認同的範圍：減重時多吃一些，以保住肌肉。超過也很安全，只是額外好處不大。';

  @override
  String get toolNameWater => '喝水';

  @override
  String get toolTitleWater => '每日喝水';

  @override
  String get toolDescWater => '每天該喝多少';

  @override
  String get toolHintWater => '每天的公升數，包含食物';

  @override
  String get waterTrainingLabel => '每天訓練時間';

  @override
  String get waterExplain => '每公斤體重約 35 ml，每訓練一分鐘再多喝一點。天氣熱時多喝。';

  @override
  String get autoBackupSync => '立即同步';

  @override
  String get autoBackupMerged => '其他裝置上的變更已同步';

  @override
  String get webPhoneFolder => '共用資料夾';

  @override
  String get webPhoneFolderHow => '在安裝伺服器時選定。要更改，請在伺服器的 .env 檔案中設定 GYMMANE_SYNC 並重新啟動。';

  @override
  String get webPhoneOffHow => '要開啟，請從伺服器的 .env 檔案中刪除 GYMMANE_SYNC=off 並重新啟動。';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '已同步 $n 支手機', zero: '還沒有手機同步過');
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return '無法讀取資料夾：$error';
  }

  @override
  String get duplicateExercise => '複製';

  @override
  String exerciseCopyName(String name) {
    return '$name（副本）';
  }

  @override
  String get keepCounting => '繼續計時';

  @override
  String get keepCountingHint => '時間到會響，一直走到你停下';

  @override
  String get holdOvertime => '超時';

  @override
  String get pairSetting => '一對啞鈴';

  @override
  String get pairSettingHint => '記錄一支的重量，訓練量算兩支。';

  @override
  String get helpCommon => '常見問題';

  @override
  String get helpQuestions => '問題';

  @override
  String get helpNoResults => '沒有符合的內容，換個詞試試';

  @override
  String get helpLbQ => '可以只讓一個動作用 lb 嗎？';

  @override
  String helpLbA(String option) {
    return '可以。訓練時打開該動作的 ⋯ 選單，選擇「$option」。';
  }

  @override
  String get helpSupersetQ => '怎麼做超級組？';

  @override
  String get helpSupersetA => '在課表編輯器裡，點兩個動作之間的連結把它們串起來。';

  @override
  String get helpRangeQ => '怎麼設定 8-12 這種次數範圍？';

  @override
  String get helpRangeA => '在課表編輯器裡長按次數。';

  @override
  String get helpRestQ => '每個動作可以有自己的休息時間嗎？';

  @override
  String helpRestA(String settings, String rest, String section) {
    return '可以：打開動作 › $settings › $rest。預設休息在 設定 › $section。';
  }

  @override
  String get helpSidesQ => '怎麼分開記錄左右兩邊？';

  @override
  String helpSidesA(String settings, String sides) {
    return '打開動作 › $settings › $sides。';
  }

  @override
  String get helpPairQ => '啞鈴：記一支還是兩支？';

  @override
  String helpPairA(String pair) {
    return '記一支。在動作設定裡開啟「$pair」，訓練量會算兩支。';
  }

  @override
  String get helpKeepQ => '計時組可以超過設定時間嗎？';

  @override
  String helpKeepA(String keep) {
    return '可以：在動作設定裡開啟「$keep」。時間到會響，並繼續計時直到你停下。';
  }

  @override
  String get helpDayOffQ => '怎麼標記休息日、生病或旅行的日子？';

  @override
  String get helpDayOffA => '在首頁長按本週的那一天。連續紀錄和提醒都不會受影響。';

  @override
  String get helpImportQ => '能從 Hevy、Strong 或其他 App 匯入訓練嗎？';

  @override
  String helpImportA(String section, String row) {
    return '可以：設定 › $section › $row。也能讀取 FitNotes、Fitbod、JEFIT、StrongLifts、Liftosaur 和 Lyfta。';
  }

  @override
  String get helpPhoneQ => '怎麼把資料搬到新手機？';

  @override
  String helpPhoneA(String section, String import) {
    return '在 設定 › $section 匯出一份副本，在新手機上用「$import」打開。';
  }

  @override
  String get helpSlowQ => 'App 在我的手機上很卡';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return '設定 › $section › $perf › $lite。會關掉最吃效能的模糊效果。';
  }

  @override
  String get helpPlatesQ => '槓上要放幾片槓片？';

  @override
  String helpPlatesA(String tool, String places) {
    return '用工具裡的「$tool」。你健身房的槓片和槓在「$places」裡設定。';
  }

  @override
  String get helpRaceQ => '怎麼跟上次訓練比較？';

  @override
  String helpRaceA(String race) {
    return '訓練時點上方的膠囊：「$race」。';
  }

  @override
  String get helpFastQ => '我忘了結束斷食';

  @override
  String helpFastA(String adjust) {
    return '結束它並點通知上的「$adjust」，或在斷食面板裡點那次斷食來修改時間。';
  }

  @override
  String get helpGo => '帶我去';

  @override
  String get helpHomeOrderQ => '可以調整首頁的順序嗎？';

  @override
  String helpHomeOrderA(String section, String row) {
    return '可以：設定 › $section › 「$row」。按住拖曳各區塊，或關掉不用的。';
  }

  @override
  String get helpCustomQ => '可以建立自己的動作嗎？';

  @override
  String helpCustomA(String button) {
    return '可以：在動作裡點「$button」。選好名稱、肌肉和器材，用起來跟其他動作一樣。';
  }

  @override
  String get helpWarmupQ => 'App 能幫我加熱身組嗎？';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return '可以：打開動作 › $settings › 「$warm」。想自己算，用工具裡的「$tool」。';
  }

  @override
  String get helpPassQ => '能把健身房會員卡放進 App 嗎？';

  @override
  String helpPassA(String row, String section) {
    return '可以：設定 › $section 裡的「$row」。會顯示門口掃描用的條碼或 QR 碼。';
  }

  @override
  String get helpStepsQ => '為什麼看不到我的步數？';

  @override
  String helpStepsA(String row, String section) {
    return '步數來自 Health Connect，Android 14 以上內建。較舊的手機沒有。如果你有，在 設定 › $section 裡開啟「$row」。';
  }

  @override
  String get helpNfcQ => '能用手機碰一下開始訓練嗎？';

  @override
  String helpNfcA(String row, String section) {
    return '可以，用 NFC 貼紙：設定 › $section 裡的「$row」。貼在健身房，碰一下就打開今天的訓練。';
  }

  @override
  String get helpCleanQ => '怎麼讓營養頁面更簡潔？';

  @override
  String helpCleanA(String button) {
    return '在營養頁面點上方的滑桿按鈕（「$button」），關掉你不記錄的項目。';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return '也練到 $muscles';
  }

  @override
  String get wearSyncAllow => '允許藍牙';

  @override
  String get wearSyncSearching => '正在尋找手機…';

  @override
  String get wearSyncNotFound => '找不到手機';

  @override
  String get wearSyncBluetoothOff => '藍牙已關閉';

  @override
  String get watchRow => 'Wear OS 手錶';

  @override
  String get watchTitle => 'Wear OS 手錶';

  @override
  String get watchSubtitle => '課表戴在手腕上，訓練紀錄回到手機裡';

  @override
  String get watchPoint1 => '在手錶上安裝 StrideLift';

  @override
  String get watchPoint1Body => '跟手機上是同一個 App。點一下查看安裝指南。';

  @override
  String get watchPoint2 => '在兩邊都開啟 StrideLift';

  @override
  String get watchPoint2Body => '它們透過手機和手錶之間既有的藍牙自動同步。不需要網路。';

  @override
  String get watchPoint3 => '用手錶訓練';

  @override
  String get watchPoint3Body => '你在手錶上的訓練，會在下次兩邊都開啟時傳到手機。';

  @override
  String get watchUse => '與手錶同步';

  @override
  String get watchUseHint => '有手錶才需要。會要求藍牙權限';

  @override
  String get watchTurnOnBluetooth => '開啟藍牙';

  @override
  String get watchSyncNow => '立即同步';

  @override
  String get watchSearching => '正在尋找手錶…';

  @override
  String get watchSearchingHint => '如果還沒開，請在手錶上開啟 StrideLift。';

  @override
  String get watchBluetoothOff => '藍牙已關閉。';

  @override
  String get watchNotFound => '找不到手錶。請在手錶上開啟 StrideLift 後再試一次。';

  @override
  String get watchNever => '尚未同步。';

  @override
  String watchLast(String when) {
    return '已於 $when 同步。';
  }

  @override
  String watchLastWith(String name, String when) {
    return '已於 $when 與 $name 同步。';
  }

  @override
  String get watchTip => '測試版：還沒在所有手錶上試過。如有問題，請在 GitHub 上告訴我們。';

  @override
  String get qsRow => '快速設定圖塊';

  @override
  String get qsRowHint => '從上方面板開啟今天的訓練或健身房會員卡';

  @override
  String get qsTitle => '快速設定圖塊';

  @override
  String get qsSubtitle => '下拉快速設定，一點就到，不用找 App';

  @override
  String get qsToday => '今天的訓練';

  @override
  String get qsTodayHint => '和 NFC 貼紙一樣：開啟今天的安排';

  @override
  String get qsPass => '健身房會員卡';

  @override
  String qsPassHint(String name) {
    return '開啟 $name，方便在門口刷卡';
  }

  @override
  String get qsPassNone => '請先新增健身房會員卡';

  @override
  String get qsRest => '休息日';

  @override
  String get qsAdd => '新增';

  @override
  String get qsAdded => '已新增';

  @override
  String get qsManual => '下拉快速設定，點鉛筆，把 StrideLift 圖塊拖到你的圖塊裡。';

  @override
  String get qsPassUse => '從快速設定開啟';

  @override
  String get qsPassUseHint => '快速設定圖塊會開啟這張卡';

  @override
  String get measureAbdomen => '腹圍';

  @override
  String get bfNeckBelow => '頸圍（喉結下方）';

  @override
  String get bfAbdomen => '腹圍（肚臍高度）';

  @override
  String get bfWaistNarrow => '腰圍（最細處）';

  @override
  String get bfHipWide => '臀圍（最寬處）';

  @override
  String get measureBp => '血壓';

  @override
  String get measureLeft => '左';

  @override
  String get measureRight => '右';

  @override
  String get measureLeftShort => '左';

  @override
  String get measureRightShort => '右';

  @override
  String get measureOneValue => '單一數值';

  @override
  String get measureNoteHint => '備註（可選）';

  @override
  String get bpHigh => '收縮壓';

  @override
  String get bpLow => '舒張壓';

  @override
  String get bpPulse => '脈搏';

  @override
  String get bpPulseAdd => '+ 脈搏';

  @override
  String get autoHold => '計時組連續進行';

  @override
  String get autoHoldHint => '休息結束後，下一個計時組自動開始';

  @override
  String get recoveryTitle => '恢復';

  @override
  String get recoverySettingHint => '桑拿、冷水和呼吸，與重量訓練分開';

  @override
  String get recoveryKindSauna => '桑拿';

  @override
  String get recoveryKindCold => '冷水浴';

  @override
  String get recoveryKindContrast => '冷熱交替';

  @override
  String get recoveryKindBreath => '呼吸';

  @override
  String get recoveryDescSauna => '時間、溫度和輪數';

  @override
  String get recoveryDescCold => '冰浴或冷水淋浴';

  @override
  String get recoveryDescContrast => '冷熱交替，一輪接一輪';

  @override
  String get recoveryDescBreath => '有引導，讓一切慢下來';

  @override
  String get recoveryThisWeek => '本週';

  @override
  String get recoveryHeat => '熱';

  @override
  String get recoveryCold => '冷';

  @override
  String get recoveryLog => '記錄';

  @override
  String get recoveryRecent => '最近';

  @override
  String get recoveryEmpty => '還沒有記錄。記錄一次桑拿、冷水浴或幾分鐘呼吸練習：它與訓練分開保存。';

  @override
  String get recoveryMinutes => '分鐘';

  @override
  String get recoveryTemp => '溫度';

  @override
  String get recoveryRounds => '輪數';

  @override
  String get recoveryAdd => '新增';

  @override
  String get recoveryNoteHint => '感覺如何？（選填）';

  @override
  String get recoveryTimer => '計時';

  @override
  String get recoveryTimerStop => '停止';

  @override
  String get recoveryDeleteTitle => '刪除這筆記錄？';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 輪', one: '1 輪');
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return '本週 $min 分鐘';
  }

  @override
  String get breathIn => '吸氣';

  @override
  String get breathHold => '屏住';

  @override
  String get breathOut => '呼氣';

  @override
  String get breathRest => '休息';

  @override
  String get breathBox => '方塊';

  @override
  String get breathRelax => '放鬆';

  @override
  String get breathEven => '均勻';

  @override
  String get breathStart => '開始';

  @override
  String get breathAgain => '再來';

  @override
  String get breathDone => '完成';

  @override
  String get recoveryGoal => '目標';

  @override
  String get recoveryRest => '休息';

  @override
  String get recoveryStart => '開始計時';

  @override
  String get recoveryJustLog => '不計時直接記錄';

  @override
  String recoveryRoundOf(int n, int total) {
    return '第 $n 輪，共 $total 輪';
  }

  @override
  String get recoveryPause => '暫停';

  @override
  String get recoveryResume => '繼續';

  @override
  String get recoveryNext => '下一步';

  @override
  String get recoveryFinish => '結束';

  @override
  String get recoveryOvertime => '超時';

  @override
  String get recoveryFeel => '感覺如何？';

  @override
  String get recoveryFeelLow => '更差';

  @override
  String get recoveryFeelHigh => '更好';

  @override
  String get recoveryGoalHeat => '熱的目標（每週分鐘）';

  @override
  String get recoveryGoalCold => '冷的目標（每週分鐘）';

  @override
  String recoveryOfGoal(int min) {
    return '本週目標 $min 分鐘';
  }

  @override
  String recoveryBestCold(String time) {
    return '最長冷水：$time';
  }

  @override
  String recoveryBestHold(String time) {
    return '最長屏息：$time';
  }

  @override
  String get recoveryMobility => '活動度與伸展';

  @override
  String get recoveryMobilityHint => '在動作庫中開啟伸展';

  @override
  String get recoveryTipTitle => '開始之前';

  @override
  String get recoveryTipBody => '多喝水，感到頭暈就出來，不要獨自進行高強度冷水。如果有心臟或血壓問題，請先諮詢醫師。';

  @override
  String get recoveryTipOk => '知道了';

  @override
  String get breathRetention => '屏息';

  @override
  String breathRetentionHow(int breaths, int rounds) {
    return '深呼吸 $breaths 次，然後呼氣並在舒適的範圍內屏住。$rounds 輪。';
  }

  @override
  String get breathRetentionSafe => '坐著或躺著進行，絕不要在水中或開車時進行。';

  @override
  String get breathFast => '深呼吸';

  @override
  String get breathHoldOut => '呼氣並屏住';

  @override
  String get breathRelease => '呼吸';

  @override
  String get breathRecover => '吸氣並屏住';

  @override
  String get bodyLoadSetting => '計入體重';

  @override
  String get bodyLoadSettingHint => '訓練量使用你當天的體重加上額外負重（輔助動作減去輔助）。紀錄仍按額外負重計算。';

  @override
  String get lengthUnitsLabel => '身體圍度';

  @override
  String get workoutFullView => '完整檢視';

  @override
  String routineRepeatTag(int n, int total) {
    return '第 $n 塊，共 $total 塊';
  }

  @override
  String get routineAddAgain => '再次新增';

  @override
  String get routineAddAgainHint => '在本次訓練稍後再做一次，有自己的組';

  @override
  String get routineAddedAgain => '已再次新增到最後';

  @override
  String get routineAddedAgainHint => '拖到你做它的位置';

  @override
  String get restGlowSetting => '休息結束時亮光';

  @override
  String get restGlowHint => '休息結束時螢幕邊緣會發光，即使聽不到提示音也能注意到';

  @override
  String bodyweightRatio(String x) {
    return '你的預估 1RM 是體重的 $x×';
  }

  @override
  String get healthAddReading => '新增讀數';

  @override
  String get healthFromYours => '來自 Health Connect 和你自己的讀數 · 最近 30 天';

  @override
  String get reportKindSummary => '概覽';

  @override
  String get reportKindSummaryHint => '一眼看清這段時間：總計、紀錄和平均值';

  @override
  String get reportKindTraining => '訓練';

  @override
  String get reportKindTrainingHint => '給教練：每次訓練及其組數、RPE 和備註';

  @override
  String get reportKindNutrition => '營養';

  @override
  String get reportKindNutritionHint => '給營養師：目標、每日總計和每一餐';

  @override
  String get reportKindFull => '全部';

  @override
  String get reportKindFullHint => '訓練、營養、身體和健康，逐日記錄';

  @override
  String get reportKindFullNoFoodHint => '訓練、身體和健康，逐日記錄';

  @override
  String get reportKickerTraining => '詳細訓練報告';

  @override
  String get reportKickerNutrition => '營養報告';

  @override
  String get reportKickerFull => '完整報告';

  @override
  String get reportWorkoutLog => '訓練日誌';

  @override
  String get reportFoodLog => '飲食日誌';

  @override
  String get reportDayByDay => '逐日';

  @override
  String get reportGoalsLabel => '每日目標';

  @override
  String get reportGoalsRest => '休息日目標';

  @override
  String get reportKcalOnTarget => '熱量在目標 10 % 以內的天數';

  @override
  String get reportProteinMet => '達到蛋白質目標的天數';

  @override
  String get reportDailyTotals => '每日總計';

  @override
  String get reportDateCol => '日期';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 次讀數', one: '1 次讀數');
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => '健康 · 每日平均';

  @override
  String get reportBodyHealth => '身體與健康';

  @override
  String get reportCopyMarkdown => '複製為 Markdown';

  @override
  String reportDetailCap(int n) {
    return '詳細報告最多涵蓋 $n 天，截至你選擇的最後一天。';
  }

  @override
  String get nutritionCopyDay => '複製這一天';

  @override
  String get nutritionCopyFood => '僅飲食';

  @override
  String get nutritionCopyFoodHint => '餐次、食物、熱量和巨量營養素';

  @override
  String get nutritionCopyAll => '整天';

  @override
  String get nutritionCopyAllHint => '還包括訓練、體重和健康資料';

  @override
  String get routineGroupHint => '分組是整理訓練計畫的資料夾。動作仍保留在計畫中。';

  @override
  String get trendFullView => '完整檢視';

  @override
  String get trendTop => '最重的一組';

  @override
  String get trendTopAssisted => '輔助最少';

  @override
  String get trendReps => '次數最多';

  @override
  String get trendVolume => '訓練量';

  @override
  String get trendTotalReps => '總次數';

  @override
  String get trendSlope => '趨勢';

  @override
  String get trendFlat => '平穩';

  @override
  String trendUpMonth(String v) {
    return '每月約增加 $v';
  }

  @override
  String trendDownMonth(String v) {
    return '每月約減少 $v';
  }

  @override
  String trendUpWeek(String v) {
    return '每週約增加 $v';
  }

  @override
  String trendDownWeek(String v) {
    return '每週約減少 $v';
  }

  @override
  String get trendFlatLine => '這段時間保持平穩';

  @override
  String trendPerMonth(String v) {
    return '$v/月';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/週';
  }

  @override
  String get trendLineHint => '虛線是你的趨勢。在圖表上滑動可查看每一天。';

  @override
  String get trendNeedMore => '在這段時間再多記錄幾次才能看到趨勢。';

  @override
  String get muscleGoalsHint => '你希望每塊肌肉做多少個高強度組。先為所有肌肉選一個等級，再逐一微調。';

  @override
  String get muscleGoalsAll => '所有肌肉';

  @override
  String get muscleLevelKeep => '維持';

  @override
  String get muscleLevelLight => '輕量';

  @override
  String get muscleLevelStandard => '標準';

  @override
  String get muscleLevelHigh => '較高';

  @override
  String get muscleLevelMax => '很高';

  @override
  String get muscleGoalsWeek => '每週';

  @override
  String get muscleGoalsMonth => '每月';

  @override
  String get muscleGoalOff => '不練';

  @override
  String get muscleGoalReset => '與全部相同';

  @override
  String get muscleGoalsEdit => '目標';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$done/$goal';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$total 塊肌肉中 $n 塊達標';
  }

  @override
  String get addMusclesWidget => '新增各肌肉組數小工具';

  @override
  String get widgetHintMuscles => '本週每塊肌肉的組數，以清單顯示';

  @override
  String get bodyShareSetting => '體重占比';

  @override
  String get bodyShareHint => '你移動了多少體重。伏地挺身約 65 %，引體向上和深蹲 100 %。';

  @override
  String bodyShareCustom(int percent) {
    return '自訂值 · 點按恢復為 $percent %';
  }

  @override
  String get recoveryAdjust => '調整';

  @override
  String get recoverySpeedTitle => '你的恢復';

  @override
  String get recoverySpeedHint => '如果圖上顯示肌肉已恢復但仍然痠痛，請選擇慢。';

  @override
  String get recoverySpeedLabel => '你恢復得多快';

  @override
  String get recoverySpeedFast => '快';

  @override
  String get recoverySpeedNormal => '正常';

  @override
  String get recoverySpeedSlow => '慢';

  @override
  String get recoveryHowItWorks =>
      '它會計算每組的次數、這組對你有多重（與你該動作的最佳成績相比）以及你記錄的用力程度：做到力竭的一組比保留 3 次餘力的一組更累，長時間的訓練也需要更久才能恢復。';

  @override
  String get trendChange => '這段時間的變化';

  @override
  String get trendCount => '記錄數';

  @override
  String get trendLow => '最低';

  @override
  String get dayTapHint => '點按動作或時間即可修改。';

  @override
  String get forgotEndTitle => '忘記結束了？';

  @override
  String forgotEndBody(String time) {
    return '你的最後一組在 $time。如果你在那時就停了，請在那個時間結束訓練，這樣時長才正確。';
  }

  @override
  String forgotEndAction(String time) {
    return '在 $time 結束';
  }
}
