// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get languageName => 'Bahasa Indonesia';

  @override
  String vsLastMonthLabel(String pct) {
    return '$pct% vs bulan lalu';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return 'Level $level · $streak';
  }

  @override
  String get save => 'SIMPAN';

  @override
  String get cancel => 'Batal';

  @override
  String get cancelCaps => 'BATAL';

  @override
  String get deleteCaps => 'HAPUS';

  @override
  String get done => 'SELESAI';

  @override
  String get set => 'Set';

  @override
  String get home => 'BERANDA';

  @override
  String get progress => 'PROGRES';

  @override
  String get exercises => 'GERAKAN';

  @override
  String get settings => 'PENGATURAN';

  @override
  String get today => 'HARI INI';

  @override
  String get thisWeek => 'MINGGU INI';

  @override
  String get recommended => 'DISARANKAN';

  @override
  String get goal => 'TARGET';

  @override
  String get volume => 'VOLUME';

  @override
  String get setsToday => 'SET HARI INI';

  @override
  String get prs => 'PR';

  @override
  String get todaysFocus => 'FOKUS HARI INI';

  @override
  String get todaysRoutine => 'RUTINITAS HARI INI';

  @override
  String get startWorkout => 'MULAI LATIHAN';

  @override
  String get routines => 'RUTINITAS';

  @override
  String get tools => 'ALAT';

  @override
  String get firstSessionHint => 'Pilih ototmu dan catat sesi pertamamu';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n gerakan');
    return '$_temp0';
  }

  @override
  String get pushDay => 'HARI PUSH';

  @override
  String get pullDay => 'HARI PULL';

  @override
  String get legDay => 'HARI KAKI';

  @override
  String get pushFocus => 'Dada · Bahu · Trisep';

  @override
  String get pullFocus => 'Punggung · Bisep · Trapezius';

  @override
  String get legFocus => 'Paha depan · Paha belakang · Bokong';

  @override
  String get train => 'LATIHAN';

  @override
  String get step1 => 'LANGKAH 1 DARI 2';

  @override
  String get step2 => 'LANGKAH 2 DARI 2';

  @override
  String get chooseFocus => 'PILIH FOKUSMU';

  @override
  String get buildSession => 'SUSUN SESIMU';

  @override
  String get tapMuscles => 'Ketuk otot yang ingin kamu latih, depan dan belakang.';

  @override
  String get continueBtn => 'LANJUT';

  @override
  String get nothingForFocus => 'Belum ada untuk fokus ini';

  @override
  String get goBackPick => 'Kembali dan pilih otot yang punya gerakan di pustakamu.';

  @override
  String pickedHint(int n) {
    return 'Kami pilihkan sesi untukmu. Ketuk untuk menambah atau membuang salah satu dari $n gerakan.';
  }

  @override
  String get pickAnExercise => 'PILIH GERAKAN';

  @override
  String get searchAllExercises => 'Cari gerakan apa pun…';

  @override
  String get noExercisesMatch => 'Tidak ada gerakan yang cocok';

  @override
  String get createItInstead => 'Buat sebagai gerakanmu sendiri';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n GERAKAN');
    return 'MULAI · $_temp0';
  }

  @override
  String get inProgress => 'BERLANGSUNG';

  @override
  String get paused => 'DIJEDA';

  @override
  String get last => 'TERAKHIR';

  @override
  String get rest => 'ISTIRAHAT';

  @override
  String get skip => 'LEWATI';

  @override
  String get addSet => '+ TAMBAH SET';

  @override
  String get finishSession => 'SELESAIKAN SESI';

  @override
  String get setDone => 'SET SELESAI';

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
  String get nextExercise => 'GERAKAN BERIKUTNYA';

  @override
  String get dropExerciseAction => 'Buang gerakan';

  @override
  String get restOff => 'Mati';

  @override
  String get miniRest => 'Istirahat rest-pause dan cluster';

  @override
  String get miniRestHint => 'Sebelum set rest-pause atau cluster';

  @override
  String get gymPass => 'Kartu gym';

  @override
  String get gymPassEmpty => 'Simpan kode gym-mu di sini dan masuk tanpa kartu';

  @override
  String get gymPassAdd => 'Tambah kartu';

  @override
  String get gymPassScan => 'Foto kodenya';

  @override
  String get gymPassScanHint => 'Dengan kamera ponselmu';

  @override
  String get gymPassPhoto => 'Dari foto atau tangkapan layar';

  @override
  String get gymPassPhotoHint => 'Misalnya tangkapan layar dari aplikasi gym-mu';

  @override
  String get gymPassType => 'Ketik nomornya';

  @override
  String get gymPassTypeHint => 'Untuk barcode: nomor yang tercetak di bawahnya';

  @override
  String get gymPassNotFound => 'Tidak ada kode QR di gambar itu. Coba yang lebih tajam atau ketik nomornya.';

  @override
  String get gymPassName => 'Nama gym';

  @override
  String get gymPassDefaultName => 'Gym-ku';

  @override
  String get gymPassCode => 'Kode';

  @override
  String get gymPassFormat => 'Jenis kode';

  @override
  String get gymPassInvalid => 'Nomor itu tidak cocok dengan jenis kode ini';

  @override
  String get gymPassShowHint => 'Dekatkan ke pembaca. Kecerahan naik sendiri.';

  @override
  String get gymPassDeleted => 'Kartu dihapus';

  @override
  String get gymPassEdit => 'Edit kartu';

  @override
  String get gymPassShow => 'Tunjukkan di pintu';

  @override
  String get gymPassPrivate => 'Stays on your phone and in your own backups.';

  @override
  String get gymPassColor => 'Warna';

  @override
  String get gymPassRescan => 'Baca kodenya lagi';

  @override
  String get gymPassReading => 'Membaca kode…';

  @override
  String get gymPassSettingHint => 'Kartu gym-mu di profil';

  @override
  String get gymPassMember => 'Anggota';

  @override
  String get widgetHintActivity => 'Peta hari-hari latihanmu';

  @override
  String get widgetHintStats => 'Runtutan, volume, dan sesi minggu ini';

  @override
  String get widgetHintBody => 'Otot yang sudah kamu latih';

  @override
  String get widgetHintToday => 'Sekilas: sudah latihan hari ini?';

  @override
  String get widgetHintWeek => 'Rencana minggumu, hari demi hari';

  @override
  String get supportHintBug => 'Ceritakan apa yang rusak, di GitHub';

  @override
  String get supportHintFeature => 'Usulkan ide untuk aplikasi';

  @override
  String get supportHintStar => 'Membantu lebih banyak orang menemukannya';

  @override
  String get supportHintCoffee => 'Mendukung pengembangan. Gratis dan tanpa iklan';

  @override
  String get bodyweightNoteHint =>
      'Tambah catatan: apa yang kamu rasakan, apa yang sedang kamu coba… (opsional)';

  @override
  String exerciseUnitSwitch(String unit) {
    return 'Pakai $unit untuk gerakan ini';
  }

  @override
  String get setCol => '#';

  @override
  String get repsCol => 'REPETISI';

  @override
  String weightCol(String unit) {
    return 'BEBAN ($unit)';
  }

  @override
  String get repsTitle => 'REPETISI';

  @override
  String weightTitle(String unit) {
    return 'BEBAN ($unit)';
  }

  @override
  String get sessionComplete => 'LATIHAN TERCATAT';

  @override
  String get finishHeadlinePr => 'Rekor pribadi baru';

  @override
  String get finishHeadlineGoal => 'Target mingguan tercapai';

  @override
  String get finishHeadlineStreak => 'Runtutan terjaga';

  @override
  String get finishHeadlineDefault => 'Satu lagi masuk catatan';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs gerakan',
      one: 'satu gerakan',
    );
    return 'Kamu mengangkat lebih berat dari sebelumnya di $_temp0. Sekarang sudah masuk rekormu.';
  }

  @override
  String get finishBodyGoal => 'Kamu memenuhi jumlah sesi yang kamu rencanakan minggu ini.';

  @override
  String finishBodyStreak(int streak) {
    return '$streak hari berturut-turut. Bagian tersulitnya adalah tidak berhenti.';
  }

  @override
  String get finishBodyDefault => 'Tercatat dan terhitung. Konsistensi yang menggerakkan angka.';

  @override
  String get vsLastTime => 'VS TERAKHIR KALI';

  @override
  String get firstTime => 'Pertama kali dicatat';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n rekor baru');
    return '$_temp0';
  }

  @override
  String get duration => 'DURASI';

  @override
  String get setsCaps => 'SET';

  @override
  String exerciseXofY(int i, int n) {
    return 'GERAKAN $i DARI $n';
  }

  @override
  String get decrease => 'Kurangi';

  @override
  String get increase => 'Tambah';

  @override
  String markSet(int n) {
    return 'Tandai set $n selesai';
  }

  @override
  String get pauseWorkout => 'Jeda latihan';

  @override
  String get resumeWorkout => 'Lanjutkan latihan';

  @override
  String get discardTitle => 'Buang latihan?';

  @override
  String get discardBody => 'Set dari sesi ini akan hilang.';

  @override
  String get keepTraining => 'Lanjut latihan';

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
  String get discard => 'Buang';

  @override
  String get notifRestChannel => 'Timer istirahat';

  @override
  String get notifRestChannelWhy => 'Memberi tahu saat istirahat antarset selesai';

  @override
  String get notifAlertChannel => 'Timer istirahat (peringatan)';

  @override
  String get notifAlertChannelWhy => 'Menampilkan banner tepat saat istirahatmu selesai';

  @override
  String get restOverTitle => 'Istirahat selesai';

  @override
  String get restOverBody => 'Ayo lanjut, set berikutnya menunggu.';

  @override
  String get allTimeSessions => 'SESI';

  @override
  String get allTimeTime => 'WAKTU';

  @override
  String get allTimeSets => 'SET';

  @override
  String get consistency => 'KONSISTENSI';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n sesi tercatat');
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    return 'Runtutan $n hari';
  }

  @override
  String get bodyweight => 'BERAT BADAN';

  @override
  String get logBodyweight => 'CATAT BERAT BADAN';

  @override
  String get trackWeight => 'Pantau berat badanmu dari waktu ke waktu';

  @override
  String get muscleMap => 'PETA OTOT';

  @override
  String get bodyMap => 'Peta tubuh';

  @override
  String get days7 => '7H';

  @override
  String get days30 => '30H';

  @override
  String get days90 => '90H';

  @override
  String get days365 => '1T';

  @override
  String get daysAll => 'Semua';

  @override
  String get weeklyAvgTitle => 'Rata-rata mingguan';

  @override
  String weekOfDate(String date) {
    return 'Minggu $date';
  }

  @override
  String weightChangeRange(String change) {
    return '$change dalam periode ini';
  }

  @override
  String get heatLow => 'Belum dilatih';

  @override
  String get heatHigh => 'Volume penuh';

  @override
  String get muscleMapEmpty => 'Catat satu sesi dan tubuhmu mulai menyala di sini.';

  @override
  String get muscleSeeExercises => 'Exercises';

  @override
  String get muscleMapHint => 'Ketuk otot untuk melihat apa yang didapatnya.';

  @override
  String muscleMapBehind(String names) {
    return 'Tertinggal: $names';
  }

  @override
  String ofTarget(int pct) {
    return '$pct% dari target';
  }

  @override
  String get muscleSplit => 'PEMBAGIAN OTOT';

  @override
  String get personalRecords => 'REKOR PRIBADI';

  @override
  String get strength1rm => 'KEKUATAN · PERKIRAAN 1RM';

  @override
  String get strengthEmpty => 'Catat sebuah gerakan dua kali dan kurva kekuatannya muncul di sini.';

  @override
  String oneRmEst(String w) {
    return 'Perkiraan 1RM $w';
  }

  @override
  String get restDayShort => 'Hari istirahat';

  @override
  String get restDay => 'Hari istirahat, tidak ada catatan.';

  @override
  String get delete => 'Hapus';

  @override
  String get deleteEntry => 'Hapus entri ini?';

  @override
  String deleteEntryBody(String name) {
    return '\"$name\" akan dihapus dari hari ini, juga dari rekor dan grafikmu.';
  }

  @override
  String get bodyweightHistory => 'RIWAYAT';

  @override
  String get exercisesCaps => 'GERAKAN';

  @override
  String get timeCaps => 'WAKTU';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n gerakan di pustakamu');
    return '$_temp0';
  }

  @override
  String get searchExercises => 'Cari gerakan';

  @override
  String get muscleFilter => 'OTOT';

  @override
  String get levelFilter => 'TINGKAT';

  @override
  String get kindLabel => 'JENIS';

  @override
  String get kindStrength => 'Kekuatan';

  @override
  String get kindCalisthenics => 'Kalistenik';

  @override
  String get kindCardio => 'Kardio';

  @override
  String get kindStretch => 'Peregangan';

  @override
  String get newExercise => 'GERAKAN BARU';

  @override
  String get exerciseName => 'Nama gerakan';

  @override
  String get equipmentLabel => 'PERALATAN';

  @override
  String get addExercise => 'TAMBAH GERAKAN';

  @override
  String get advanced => 'LANJUTAN';

  @override
  String get demoMedia => 'DEMO';

  @override
  String get addMedia => 'Tambah media';

  @override
  String get mediaHint => 'Gambar, GIF, atau video';

  @override
  String get changeMedia => 'Ganti';

  @override
  String get videoSelected => 'Video dipilih';

  @override
  String get favouritesOnly => 'Favorit';

  @override
  String get noFavouritesYet => 'Belum ada favorit';

  @override
  String get noFavouritesHint => 'Ketuk bintang pada gerakan untuk menyimpannya di sini.';

  @override
  String get clearFilters => 'Hapus filter';

  @override
  String get quickAddAmount => 'Berapa banyak yang kamu makan';

  @override
  String get homeCardsTitle => 'Kartu beranda';

  @override
  String get homeCardsHint => 'Yang kamu nyalakan muncul di Beranda';

  @override
  String get homeCardFocus => 'Hari ini';

  @override
  String get homeCardSteps => 'Langkah';

  @override
  String get homeCardWeek => 'Minggu ini';

  @override
  String get homeCardRoutines => 'Rutinitas';

  @override
  String get homeCardRecommended => 'Disarankan';

  @override
  String get textSizeSetting => 'Ukuran teks';

  @override
  String get textSizeSmall => 'Kecil';

  @override
  String get textSizeNormal => 'Normal';

  @override
  String get textSizeLarge => 'Besar';

  @override
  String get textSizeHint => 'Di atas ukuran teks ponselmu';

  @override
  String get calmMotionSetting => 'Kurangi gerakan';

  @override
  String get calmMotionHint => 'Layar muncul tanpa bergeser masuk';

  @override
  String get dishArchive => 'Arsipkan';

  @override
  String get dishUnarchive => 'Pulihkan';

  @override
  String get dishArchivedToast => 'Hidangan diarsipkan';

  @override
  String get filterShowLabel => 'Tampilkan';

  @override
  String get noExercisesFound => 'Tidak ada gerakan ditemukan';

  @override
  String get noExercisesHint => 'Coba pencarian lain atau hapus filternya.';

  @override
  String get personalRecord => 'REKOR PRIBADI';

  @override
  String get history => 'RIWAYAT';

  @override
  String get noHistory => 'Belum ada sesi tercatat. Latih gerakan ini untuk membangun riwayat.';

  @override
  String get notes => 'CATATAN';

  @override
  String get notePlaceholder => 'Petunjuk, pengaturan, rasanya bagaimana…';

  @override
  String notHere(String gear, String place) {
    return 'Tidak ada $gear di $place';
  }

  @override
  String get notHereWhy => 'Ganti dengan sesuatu yang benar-benar bisa kamu pakai hari ini.';

  @override
  String get altHere => 'YANG BISA KAMU LAKUKAN DI SINI';

  @override
  String get places => 'TEMPATKU';

  @override
  String get placesHint =>
      'Sebutkan apa yang kamu punya di setiap tempat, dan pustaka hanya menampilkan yang benar-benar bisa kamu lakukan di sana.';

  @override
  String get placeAll => 'Di mana saja';

  @override
  String get placeNew => 'Tempat baru';

  @override
  String get placeNamePlaceholder => 'Rumah, gym, taman…';

  @override
  String get placeGearLabel => 'YANG ADA DI SANA';

  @override
  String placeExercises(int n) {
    return '$n gerakan di sini';
  }

  @override
  String get placeEmptyTitle => 'Latihan di mana pun kamu berada';

  @override
  String get placeEmptyBody =>
      'Tempat adalah daftar alat yang kamu punya di sana. Pilih satu untuk mulai dan edit nanti.';

  @override
  String get placeDeleteTitle => 'Hapus tempat';

  @override
  String get placeDeleteBody => 'Hanya tempatnya yang hilang. Gerakan dan sesimu tetap ada.';

  @override
  String get placeGym => 'Gym';

  @override
  String get placeHome => 'Rumah';

  @override
  String get placeOutdoors => 'Luar ruangan';

  @override
  String get placeFilterLabel => 'TEMPAT';

  @override
  String get noGearOnly => 'Tanpa alat';

  @override
  String placeActive(String name) {
    return 'Latihan di $name';
  }

  @override
  String get journal => 'JURNAL';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n catatan',
      zero: 'Tidak ada catatan',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => 'Catatan';

  @override
  String get noteKindPlan => 'Rencana';

  @override
  String get noteKindDone => 'Pencapaian';

  @override
  String get noteKindPain => 'Keluhan';

  @override
  String get noteFilterAll => 'Semua';

  @override
  String get newNote => 'Catatan baru';

  @override
  String get editNote => 'Edit catatan';

  @override
  String get addNote => 'TAMBAH CATATAN';

  @override
  String get noteEmptyTitle => 'Belum ada yang ditulis';

  @override
  String get noteEmptyBody =>
      'Petunjuk, rencana untuk lain kali, rasanya sebuah sesi. Dengan foto atau video kalau mau.';

  @override
  String get noteNoneForExercise => 'Belum ada catatan untuk gerakan ini.';

  @override
  String get noteKindLabel => 'JENIS';

  @override
  String get noteTextLabel => 'CATATAN';

  @override
  String get noteDateLabel => 'TANGGAL';

  @override
  String get noteExerciseLabel => 'GERAKAN';

  @override
  String get noteMediaLabel => 'FOTO & VIDEO';

  @override
  String get noteGeneral => 'Tanpa gerakan';

  @override
  String get noteAttach => 'Lampirkan';

  @override
  String get noteRemoveMedia => 'Hapus lampiran';

  @override
  String get deleteNoteTitle => 'Hapus catatan';

  @override
  String get deleteNoteBody => 'Catatan dan semua lampirannya hilang untuk selamanya.';

  @override
  String get noteToday => 'Hari ini';

  @override
  String get noteYesterday => 'Kemarin';

  @override
  String get noteAllNotes => 'Semua catatan';

  @override
  String get noteCalendar => 'Kalender';

  @override
  String get noteNoneOnDay => 'Tidak ada tulisan di hari ini';

  @override
  String get noteAddOnDay => 'Catatan di hari ini';

  @override
  String get notePrevMonth => 'Bulan sebelumnya';

  @override
  String get noteNextMonth => 'Bulan berikutnya';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n catatan bulan ini',
      zero: 'Tidak ada catatan bulan ini',
    );
    return '$_temp0';
  }

  @override
  String get measures => 'UKURAN TUBUH';

  @override
  String get measuresHint => 'Dari leher sampai betis: lihat tubuhmu berubah, bukan hanya bebannya.';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pengukuran',
      zero: 'Belum ada catatan',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => 'Belum dicatat';

  @override
  String get measureHistory => 'RIWAYAT';

  @override
  String get measureNeck => 'Leher';

  @override
  String get measureShoulders => 'Bahu';

  @override
  String get measureChest => 'Dada';

  @override
  String get measureArm => 'Lengan';

  @override
  String get measureForearm => 'Lengan bawah';

  @override
  String get measureWaist => 'Pinggang';

  @override
  String get measureHips => 'Pinggul';

  @override
  String get measureThigh => 'Paha';

  @override
  String get measureCalf => 'Betis';

  @override
  String get measureBodyfat => 'Lemak tubuh';

  @override
  String get timeline => 'LINIMASA';

  @override
  String get hidePhotos => 'Sembunyikan foto';

  @override
  String get showPhotos => 'Tampilkan foto';

  @override
  String get timelineHint => 'Pose sama, tempat sama, cahaya sama. Setahun lagi kamu tidak akan percaya.';

  @override
  String get timelineEmptyTitle => 'Foto pertamamu memulai hitungan';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n foto', zero: 'Tidak ada foto');
    return '$_temp0';
  }

  @override
  String get poseFront => 'Depan';

  @override
  String get poseSide => 'Samping';

  @override
  String get poseBack => 'Belakang';

  @override
  String get photoEvery => 'INGATKAN AKU';

  @override
  String photoEveryDays(int n) {
    return 'Setiap $n hari';
  }

  @override
  String get photoEveryOff => 'Tidak pernah';

  @override
  String get timelineEvery => 'KELOMPOKKAN SETIAP';

  @override
  String get custom => 'Kustom';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Foto berikutnya dalam $n hari',
      one: 'Foto berikutnya besok',
    );
    return '$_temp0';
  }

  @override
  String get photoDueNow => 'Waktunya foto: ambil hari ini';

  @override
  String get addTodayPhotos => 'TAMBAH FOTO HARI INI';

  @override
  String posePhoto(String pose) {
    return 'Foto $pose';
  }

  @override
  String get compare => 'BANDINGKAN';

  @override
  String get compareNeedTwo => 'Foto berikutnya akan menampilkan sebelum dan sesudah di sini.';

  @override
  String dayNumber(int n) {
    return 'Hari $n';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Selisih $n hari',
      zero: 'Hari yang sama',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => 'Hapus hari ini';

  @override
  String get deleteDayBody => 'Fotonya ikut terhapus, untuk selamanya.';

  @override
  String get timelinePhotos => 'Foto';

  @override
  String get timelineBody => 'Peta otot';

  @override
  String get timelineBodyEmpty => 'Catat satu sesi dan peta ototmu mulai terisi di sini, tanpa perlu foto.';

  @override
  String get timelineBodyHint => 'Dibangun dari set-mu sendiri, tidak ada yang diunggah.';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n sesi', zero: 'Tidak ada sesi');
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => 'Foto progres';

  @override
  String get notifPhotoChannelWhy => 'Pengingat saat foto progres berikutnya tiba.';

  @override
  String get notifPhotoTitle => 'Waktunya foto progres';

  @override
  String notifPhotoBody(int n) {
    return '$n hari sejak yang terakhir. Pose sama, cahaya sama.';
  }

  @override
  String get share => 'BAGIKAN';

  @override
  String get sharePick => 'Apa yang ingin kamu tunjukkan?';

  @override
  String get shareStreak => 'Runtutan dan konsistensi';

  @override
  String get shareBody => 'Otot yang dilatih';

  @override
  String get shareCompare => 'Sebelum dan sesudah';

  @override
  String get shareHint => 'Kartunya dibuat di ponselmu. Tidak ada yang keluar sampai kamu memilih tujuannya.';

  @override
  String get shareFailed => 'Kartunya tidak bisa dibuat';

  @override
  String get shareWeekOf => '7 HARI TERAKHIR';

  @override
  String get shareStreakLabel => 'HARI BERUNTUN';

  @override
  String get shareSessionsLabel => 'SESI';

  @override
  String get shareVolumeLabel => 'VOLUME';

  @override
  String get restForExercise => 'ISTIRAHAT UNTUK GERAKAN INI';

  @override
  String get restUsingDefault => 'Memakai bawaanmu';

  @override
  String get restCustom => 'Khusus yang ini';

  @override
  String get setType => 'JENIS SET';

  @override
  String get setTypeNormal => 'Kerja';

  @override
  String get setTypeWarmup => 'Pemanasan';

  @override
  String get setTypeDrop => 'Drop set';

  @override
  String get setTypeFailure => 'Sampai gagal';

  @override
  String get addWarmup => 'PEMANASAN';

  @override
  String platesPerSide(String plates) {
    return 'Per sisi: $plates';
  }

  @override
  String get howTo => 'CARA MELAKUKAN';

  @override
  String get similar => 'SERUPA';

  @override
  String get primaryLabel => 'UTAMA';

  @override
  String get secondaryLabel => 'SEKUNDER';

  @override
  String get none => 'Tidak ada';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n set');
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return 'volume $v';
  }

  @override
  String get weeklyPlan => 'RENCANA MINGGUAN';

  @override
  String get yourRoutines => 'RUTINITASMU';

  @override
  String get noRoutines => 'Belum ada rutinitas. Buat satu dan tambahkan gerakanmu.';

  @override
  String get newRoutine => 'RUTINITAS BARU';

  @override
  String get routineName => 'Nama rutinitas';

  @override
  String get schedule => 'JADWAL';

  @override
  String get addFromList => 'Tambahkan gerakan dari daftar di bawah.';

  @override
  String get addExercises => 'Tambah gerakan';

  @override
  String get deleteRoutine => 'Hapus rutinitas ini?';

  @override
  String exercisesWithCount(int n) {
    return 'GERAKAN · $n';
  }

  @override
  String setDay(String day) {
    return 'ATUR $day';
  }

  @override
  String get newRoutineName => 'Rutinitas baru';

  @override
  String get dragToReorder => 'Seret pegangan bertitik untuk mengubah urutan, ini urutan latihanmu.';

  @override
  String reorderHandle(String name) {
    return 'Ubah urutan $name';
  }

  @override
  String get removeFromRoutine => 'Hapus dari rutinitas';

  @override
  String get dropExercise => 'Buang gerakan ini?';

  @override
  String dropExerciseBody(String name) {
    return '\"$name\" keluar dari latihan ini. Tidak ada catatan yang hilang.';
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
  String get drop => 'Buang';

  @override
  String get resetData => 'Hapus semua dataku';

  @override
  String get resetTitle => 'Hapus semuanya?';

  @override
  String get resetBody =>
      'Sesi, rekor, rutinitas, catatan, dan profil. Ini tidak bisa dibatalkan: ekspor cadangan dulu kalau mungkin kamu butuh.';

  @override
  String get resetConfirm => 'Hapus semuanya';

  @override
  String get resetDone => 'Semua data dihapus';

  @override
  String get support => 'DUKUNGAN';

  @override
  String get reportBug => 'Laporkan bug';

  @override
  String get requestFeature => 'Minta fitur';

  @override
  String get starOnGithub => 'Beri bintang di GitHub';

  @override
  String get buyCoffee => 'Traktir aku kopi';

  @override
  String get cantOpenLink => 'Tautan tidak bisa dibuka';

  @override
  String get theme => 'Tema';

  @override
  String get darkTheme => 'Gelap';

  @override
  String get lightTheme => 'Terang';

  @override
  String get amoledTheme => 'Hitam AMOLED';

  @override
  String get editDuration => 'Durasi latihan';

  @override
  String get sessionName => 'Nama latihan';

  @override
  String get nameWorkout => 'Beri nama';

  @override
  String get sessionNameHint => 'mis. Kaki, Push, Seluruh tubuh';

  @override
  String get secondaryPickHint => 'Ketuk otot lain yang dilatih gerakan ini.';

  @override
  String get languageLabel => 'Bahasa';

  @override
  String get unitsLabel => 'Satuan';

  @override
  String get restTimer => 'Timer istirahat';

  @override
  String get alarmBlockedTitle => 'Notifikasi mati';

  @override
  String get alarmBlockedBody => 'Alarm istirahat tidak akan berbunyi saat layar terkunci';

  @override
  String get alarmBlockedAction => 'NYALAKAN';

  @override
  String get alarmSound => 'Suara alarm';

  @override
  String get alarmDefaultName => 'Bawaan';

  @override
  String get alarmSoundHint => 'Pakai suaramu sendiri, maksimal 15 detik';

  @override
  String get alarmChoose => 'Pilih suara…';

  @override
  String get alarmPreview => 'Putar suara saat ini';

  @override
  String get alarmReset => 'Kembalikan ke bawaan';

  @override
  String get alarmTooLong => 'Suara itu lebih dari 15 detik';

  @override
  String get alarmInvalid => 'File audio itu tidak bisa dibaca';

  @override
  String alarmChanged(String name) {
    return 'Suara alarm diatur ke \"$name\"';
  }

  @override
  String get alarmChangedDefault => 'Kembali ke suara bawaan';

  @override
  String get addActivityWidget => 'Tambah widget aktivitas';

  @override
  String get addStatsWidget => 'Tambah widget statistik';

  @override
  String get pinUnsupported => 'Tambahkan dari menu widget peluncurmu';

  @override
  String get background => 'Latar';

  @override
  String get bgNone => 'Tidak ada';

  @override
  String get bgDots => 'Titik';

  @override
  String get bgGrid => 'Kisi';

  @override
  String get exportCsv => 'Ekspor latihan (CSV)';

  @override
  String get exportBackup => 'Ekspor cadangan (ZIP)';

  @override
  String get importBackup => 'Impor cadangan';

  @override
  String get importHint =>
      'Pilih cadangan .zip (atau .json lama) yang diekspor dari StrideLift. Ini menggantikan datamu saat ini, termasuk media.';

  @override
  String get import => 'Impor';

  @override
  String get chooseFile => 'Pilih file';

  @override
  String get importFromApp => 'Impor dari aplikasi lain';

  @override
  String get importUnknownFormat => 'File itu butuh kolom tanggal, gerakan, repetisi, dan beban';

  @override
  String get importZipNoWeights => 'Zip itu tidak berisi file berat badan';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n catatan berat badan diimpor');
    return '$_temp0';
  }

  @override
  String get importReadFailed => 'File itu tidak bisa dibaca';

  @override
  String get importUnitTitle => 'File itu memakai satuan apa?';

  @override
  String get importUnitBody => 'Ekspor ini tidak menyebutkan satuan bebannya.';

  @override
  String get importNothing => 'Tidak ada yang baru untuk diimpor';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n sesi diimpor');
    return '$_temp0';
  }

  @override
  String get aboutGymmane => 'Tentang StrideLift';

  @override
  String get yourProfile => 'PROFILMU';

  @override
  String get autofills => 'Mengisi kalkulator secara otomatis';

  @override
  String get onbUnitsWhy => 'Untuk beban, ukuran tubuh, dan jarak. Bisa diubah kapan saja di Pengaturan.';

  @override
  String get nameLabel => 'NAMA';

  @override
  String get sexLabel => 'JENIS KELAMIN';

  @override
  String get macroProtein => 'PROTEIN';

  @override
  String get macroCarbs => 'KARBO';

  @override
  String get macroFat => 'LEMAK';

  @override
  String get male => 'Pria';

  @override
  String get female => 'Wanita';

  @override
  String get ageLabel => 'USIA';

  @override
  String get birthDate => 'Date of birth';

  @override
  String get heightLabel => 'TINGGI';

  @override
  String get weightLabel => 'BERAT';

  @override
  String get weeklyGoal => 'TARGET MINGGUAN';

  @override
  String get activityLabel => 'AKTIVITAS';

  @override
  String get addPhoto => 'Tambah foto';

  @override
  String get removePhoto => 'Hapus foto';

  @override
  String get takePhoto => 'Ambil foto';

  @override
  String get chooseGallery => 'Pilih dari galeri';

  @override
  String get backupImported => 'Cadangan diimpor';

  @override
  String get backupFailed => 'Cadangan itu tidak bisa dibaca';

  @override
  String get nothingToExport => 'Belum ada yang bisa diekspor: catat satu sesi dulu';

  @override
  String calculatorsCount(int n) {
    return '$n kalkulator untuk latihanmu';
  }

  @override
  String get result => 'HASIL';

  @override
  String get weightLifted => 'BEBAN DIANGKAT';

  @override
  String get repsPerformed => 'REPETISI DILAKUKAN';

  @override
  String get neck => 'LEHER';

  @override
  String get waist => 'PINGGANG';

  @override
  String get hip => 'PINGGUL (untuk wanita)';

  @override
  String get targetWeight => 'BERAT TARGET';

  @override
  String get workingWeight => 'BEBAN KERJA';

  @override
  String get activityLevel => 'TINGKAT AKTIVITAS';

  @override
  String get barWeight => 'BERAT BARBEL';

  @override
  String get perSide => 'PER SISI';

  @override
  String get justTheBar => 'Barbelnya saja.';

  @override
  String perSideCount(int n) {
    return '× $n per sisi';
  }

  @override
  String get toolNameRm => '1RM';

  @override
  String get toolNameBmi => 'IMT';

  @override
  String get toolNameCal => 'Kalori';

  @override
  String get toolNameBf => 'Lemak Tubuh';

  @override
  String get toolNamePlate => 'Pelat';

  @override
  String get toolNameWarmup => 'Pemanasan';

  @override
  String get toolTitleRm => 'Kalkulator 1RM';

  @override
  String get toolTitleBmi => 'Kalkulator IMT';

  @override
  String get toolTitleCal => 'Kalori & Makro';

  @override
  String get toolTitleBf => 'Lemak Tubuh %';

  @override
  String get toolTitlePlate => 'Kalkulator Pelat';

  @override
  String get toolTitleWarmup => 'Set Pemanasan';

  @override
  String get toolHintRm => 'Perkiraan maksimal 1 repetisi (rumus Epley)';

  @override
  String get toolHintCal => 'Perkiraan kebutuhan harian';

  @override
  String get toolHintBf => 'Perkiraan metode US Navy';

  @override
  String get toolHintPlate => 'Total berat barbel';

  @override
  String get toolHintWarmup => 'Target beban kerja';

  @override
  String get toolDescRm => 'Perkiraan maksimal satu repetisi';

  @override
  String get toolDescBmi => 'Indeks massa tubuh';

  @override
  String get toolDescCal => 'Kalori & makro';

  @override
  String get toolDescBf => 'Persentase lemak tubuh';

  @override
  String get toolDescPlate => 'Kalkulator pelat barbel';

  @override
  String get toolDescWarmup => 'Set bertahap';

  @override
  String get bmiUnderweight => 'Kurus';

  @override
  String get bmiNormal => 'Normal';

  @override
  String get bmiOverweight => 'Kelebihan berat';

  @override
  String get bmiObese => 'Obesitas';

  @override
  String get actSedentary => 'Jarang bergerak';

  @override
  String get actLight => 'Ringan';

  @override
  String get actActive => 'Aktif';

  @override
  String get actModerate => 'Sedang';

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
  String get muscleChest => 'Dada';

  @override
  String get muscleBack => 'Punggung';

  @override
  String get muscleLowerBack => 'Punggung bawah';

  @override
  String get muscleShoulders => 'Bahu';

  @override
  String get muscleBiceps => 'Bisep';

  @override
  String get muscleTriceps => 'Trisep';

  @override
  String get muscleForearm => 'Lengan bawah';

  @override
  String get muscleTrapezius => 'Trapezius';

  @override
  String get muscleAbdomen => 'Perut';

  @override
  String get muscleObliques => 'Oblik';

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
  String get muscleQuads => 'Paha depan';

  @override
  String get muscleHamstrings => 'Paha belakang';

  @override
  String get muscleGlutes => 'Bokong';

  @override
  String get muscleCalves => 'Betis';

  @override
  String get mgChest => 'Dada';

  @override
  String get mgBack => 'Punggung';

  @override
  String get mgLegs => 'Kaki';

  @override
  String get mgShoulders => 'Bahu';

  @override
  String get mgArms => 'Lengan';

  @override
  String get mgCore => 'Inti';

  @override
  String get equipBarbell => 'Barbel';

  @override
  String get equipDumbbell => 'Dumbel';

  @override
  String get equipCable => 'Kabel';

  @override
  String get equipMachine => 'Mesin';

  @override
  String get equipBodyweight => 'Berat badan';

  @override
  String get equipWeighted => 'Dengan beban';

  @override
  String get equipBand => 'Band';

  @override
  String get equipKettlebell => 'Kettlebell';

  @override
  String get equipRings => 'Ring';

  @override
  String get equipOther => 'Lainnya';

  @override
  String get diffBeginner => 'Pemula';

  @override
  String get diffAdvanced => 'Mahir';

  @override
  String get diffIntermediate => 'Menengah';

  @override
  String get about => 'TENTANG';

  @override
  String version(String v) {
    return 'Versi $v';
  }

  @override
  String get freeForever => 'Gratis selamanya';

  @override
  String get freeForeverWhy => 'Tanpa langganan, tanpa iklan, tidak ada yang dikunci di balik pembayaran.';

  @override
  String get fullyOffline => 'Private by default';

  @override
  String get fullyOfflineWhy =>
      'No account needed. Your data stays on this phone and in your own backups. Only if you join Friends, the numbers you choose, your messages and your posts go online.';

  @override
  String get yoursToTake => 'Datamu milikmu';

  @override
  String get yoursToTakeWhy => 'Ekspor ke CSV kapan pun kamu mau, dan hapus semuanya dengan satu ketukan.';

  @override
  String get whatsInside => 'ISINYA';

  @override
  String exercisesInside(int n) {
    return '$n gerakan';
  }

  @override
  String get exercisesInsideWhy => 'Masing-masing dengan animasi dan petunjuk langkah demi langkah.';

  @override
  String get calculatorsInside => '10 kalkulator';

  @override
  String get calculatorsInsideWhy =>
      '1RM, pelat, IMT, kalori, lemak tubuh, FFMI, pemanasan, beban RPE, serta skor kekuatan DOTS dan Wilks, semuanya dengan rumus yang dipublikasikan.';

  @override
  String get mathInside => 'Hitungan jujur';

  @override
  String get mathInsideWhy =>
      'Volume, rekor, dan runtutan berasal dari set-mu sendiri. Tidak ada yang sekadar hiasan.';

  @override
  String get aboutToolsTitle => 'Calculators';

  @override
  String get aboutToolsWhy => '1RM, plates, calories and more, each with its formula.';

  @override
  String get aboutContact => 'Contact and support';

  @override
  String get writeToMe => 'Write to me';

  @override
  String get streakCaps => 'RUNTUTAN';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'hari');
    return '$_temp0';
  }

  @override
  String get reset => 'ATUR ULANG';

  @override
  String get welcomeKicker => 'SELAMAT DATANG DI';

  @override
  String get welcomeBlurb =>
      'Lifting, running, food, sleep and mood in one place. Your data stays on your phone, and nothing costs money.';

  @override
  String get welcomeStart => 'MULAI';

  @override
  String onbStep(int i, int n) {
    return 'LANGKAH $i DARI $n';
  }

  @override
  String get onbNameTitle => 'Kamu mau dipanggil apa?';

  @override
  String get onbNameHint => 'Namamu';

  @override
  String get onbPhotoAdd => 'Tambah foto';

  @override
  String get onbPhotoChange => 'Ganti foto';

  @override
  String get onbPhotoTitle => 'Beri wajah pada profilmu';

  @override
  String get onbPhotoWhy =>
      'Optional. It stays on your phone and in your own backups. You can change it any time from your profile.';

  @override
  String get onbPhotoLater => 'NANTI';

  @override
  String get onbNameWhy => 'Only used to greet you. It stays on your phone and in your own backups.';

  @override
  String get onbBodyTitle => 'Beberapa angka';

  @override
  String get onbBodyWhy => 'Dipakai oleh kalkulator. Bisa diubah kapan saja di Pengaturan.';

  @override
  String get onbGoalTitle => 'Seberapa sering kamu latihan?';

  @override
  String get onbGoalWhy => 'Mengatur cincin target mingguanmu. Jujur saja, tidak perlu ambisius.';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n sesi seminggu');
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => 'Kilo atau pon?';

  @override
  String get next => 'BERIKUTNYA';

  @override
  String get back => 'KEMBALI';

  @override
  String get skip2 => 'Lewati';

  @override
  String get madeWithLoveBy => 'DIBUAT DENGAN CINTA OLEH';

  @override
  String get sourceCode => 'KODE SUMBER';

  @override
  String get suggested => 'DISARANKAN';

  @override
  String get results => 'HASIL';

  @override
  String get noMatches => 'Tidak ada gerakan yang cocok dengan pencarian itu.';

  @override
  String get tapToEdit => 'Ketuk pensil untuk memperbaiki entri, atau tempat sampah untuk menghapusnya.';

  @override
  String get editEntry => 'Edit';

  @override
  String get editEntryHint => 'Perbaiki repetisi atau beban set mana pun.';

  @override
  String get removeSet => 'Hapus set';

  @override
  String get continueWorkout => 'LANJUTKAN';

  @override
  String get continueWorkoutBody =>
      'Latihan kembali berlangsung, dengan set yang sudah dicentang. Menyelesaikannya lagi menyimpannya di hari aslinya.';

  @override
  String get addBodyWidget => 'Tambah widget peta otot';

  @override
  String get repsOnly => 'Repetisi saja';

  @override
  String get repsOnlyHint => 'Catat gerakan ini tanpa beban.';

  @override
  String get eachSide => 'Tiap sisi';

  @override
  String get eachSideHint => 'Timer berjalan sekali per sisi dan istirahat dimulai setelah keduanya.';

  @override
  String get useDefaultArt => 'Kembali ke gambar bawaan';

  @override
  String daysShort(int n) {
    return '${n}h';
  }

  @override
  String get focusCard => 'Fokus hari ini';

  @override
  String get autoAdvance => 'Lanjut otomatis';

  @override
  String get keepScreenOn => 'Biarkan layar menyala saat latihan';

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
  String get lockWorkout => 'Kunci layar';

  @override
  String get unlockWorkout => 'Buka kunci';

  @override
  String get holdToUnlock => 'Tahan untuk membuka';

  @override
  String get liveChannel => 'Latihan berlangsung';

  @override
  String get liveChannelWhy => 'Menampilkan gerakan, set, dan timer istirahat saat ini selama kamu latihan';

  @override
  String liveSet(int n, int total) {
    return 'Set $n dari $total';
  }

  @override
  String get liveResting => 'Istirahat';

  @override
  String get liveAllDone => 'Semua set selesai';

  @override
  String get autoAdvanceHint => 'Lanjut setelah set terakhir';

  @override
  String get placePlates => 'Pelat dan barbel';

  @override
  String get platesAll => 'Semua tersedia';

  @override
  String platesOwned(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n ukuran');
    return '$_temp0';
  }

  @override
  String get platePairs => 'PASANG';

  @override
  String plateAchievable(String w) {
    return 'Paling dekat yang bisa dipasang: $w';
  }

  @override
  String get autoWarmup => 'Mulai dengan set pemanasan';

  @override
  String get autoWarmupHint => 'Menambahkan set bertahap saat latihan dibuka.';

  @override
  String get trainReminder => 'Pengingat latihan';

  @override
  String get trainReminderHint => 'Pengingat di jam ini, hanya di hari rutinitasmu dijadwalkan.';

  @override
  String get reminderExactTime => 'Waktu tepat';

  @override
  String get toastSoundSetting => 'Suara pemberitahuan';

  @override
  String get toastSoundHint => 'Denting lembut di setiap pemberitahuan';

  @override
  String get notifTrainChannel => 'Pengingat latihan';

  @override
  String get notifTrainChannelWhy => 'Pengingat untuk latihan di hari yang kamu rencanakan.';

  @override
  String get notifTrainTitle => 'Waktunya latihan';

  @override
  String get notifTrainBody => 'Rutinitasmu menunggu.';

  @override
  String get planIntro => 'Buatkan aku rutinitas latihan yang hanya memakai gerakan dari daftar ini.';

  @override
  String get planFormat => 'Jawab hanya dengan JSON, dalam bentuk ini:';

  @override
  String get planNothing => 'Tidak ada gerakan di file itu yang cocok dengan pustakamu';

  @override
  String get planFailed => 'File itu bukan rutinitas yang bisa kami baca';

  @override
  String get routineGroup => 'Grup';

  @override
  String get newGroup => 'Grup baru';

  @override
  String get noGroup => 'Tanpa grup';

  @override
  String get groupNameHint => 'Push / Pull / Kaki, 5×5…';

  @override
  String get filters => 'Filter';

  @override
  String get setsPlannedHint =>
      'Pilih berapa set yang kamu mau untuk masing-masing. Latihan dibuka dengan set itu sudah siap.';

  @override
  String get nextTime => 'BERIKUTNYA';

  @override
  String get nextHold => 'beban sama sampai semua repetisi tercapai';

  @override
  String get bgPhoto => 'Fotomu';

  @override
  String get bgPhotoPick => 'Pilih foto';

  @override
  String get bgPhotoChange => 'Ganti foto';

  @override
  String get bgPhotoRemove => 'Hapus foto';

  @override
  String get bgDim => 'SEBERAPA GELAP';

  @override
  String get dimSoft => 'Lembut';

  @override
  String get dimMedium => 'Sedang';

  @override
  String get dimStrong => 'Kuat';

  @override
  String get bgPhotoHint => 'Berada di balik semuanya, digelapkan agar aplikasi tetap terbaca.';

  @override
  String get reminderSmart => 'Pintar';

  @override
  String get reminderFixed => 'Waktu tetap';

  @override
  String get reminderSmartHint =>
      'Memakai hari dan jam kamu benar-benar latihan, dan diam di hari kamu sudah latihan.';

  @override
  String get reminderSmartEmpty => 'Catat beberapa sesi lagi dan ia akan mempelajari harimu.';

  @override
  String habitFocus(String day) {
    return 'yang biasanya kamu latih di hari $day';
  }

  @override
  String get duplicateRoutine => 'Duplikat rutinitas';

  @override
  String copySuffix(String name) {
    return '$name (salinan)';
  }

  @override
  String get saveAsRoutine => 'SIMPAN SEBAGAI RUTINITAS';

  @override
  String get savedAsRoutine => 'Disimpan sebagai rutinitas';

  @override
  String get templates => 'Program siap pakai';

  @override
  String get templatesHint =>
      'Program klasik, disusun dari pustakamu sendiri. Kamu bisa mengubah apa pun setelahnya.';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n rutinitas ditambahkan');
    return '$_temp0';
  }

  @override
  String get tplFullbody => 'Tiga hari seluruh tubuh seminggu. Yang paling cocok untuk mulai.';

  @override
  String get tplPpl => 'Push, pull, dan kaki. Tiga atau enam hari seminggu.';

  @override
  String get tplArnold => 'Dada dan punggung, bahu dan lengan, kaki. Pembagian klasik enam hari.';

  @override
  String get tplUpperlower => 'Tubuh atas dan bawah, empat hari seminggu.';

  @override
  String get tplStronglifts => 'Dua latihan, lima set lima repetisi, bergantian.';

  @override
  String get tplStartingstrength => 'Squat setiap sesi, dua latihan bergantian.';

  @override
  String get tplHome => 'Hanya butuh palang untuk bergantung dan lantai.';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n hari');
    return '$_temp0';
  }

  @override
  String get logRpe => 'Catat usaha (RPE)';

  @override
  String get rpeHint => '10 berarti tenaga habis, 8 berarti masih sisa dua repetisi.';

  @override
  String get superset => 'Superset';

  @override
  String get supersetLink => 'Rangkai dengan berikutnya';

  @override
  String get supersetUnlink => 'Lepas dari berikutnya';

  @override
  String get supersetHint => 'Tanpa istirahat di antara gerakan yang dirangkai, langsung ke berikutnya.';

  @override
  String get jumpSet => 'Set lompat';

  @override
  String get jumpSetHint => 'Istirahat juga setelah tiap latihan yang terhubung, lalu lanjut ke berikutnya.';

  @override
  String get jumpSetLink => 'Jadikan set lompat';

  @override
  String get aiRoutine => 'Rutinitas dengan AI';

  @override
  String get aiIntro =>
      'StrideLift never talks to an AI. You take your exercise list out, you paste it into whatever assistant you already use, and you bring its answer back in.';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n nama tidak ada di pustakamu');
    return '$_temp0';
  }

  @override
  String get importApps => 'Aplikasi yang bisa dibaca';

  @override
  String get importOtherCsv => 'CSV lain apa pun dengan tanggal, gerakan, repetisi, dan beban';

  @override
  String get importAppsHint =>
      'Your workouts are added to what you already have. Nothing is replaced, and workouts you already imported are skipped.';

  @override
  String get importAskApp => 'Butuh aplikasi lain? Minta saja';

  @override
  String get awardFirstStepName => 'Langkah pertama';

  @override
  String get awardFirstStepLine => 'Selamat datang di StrideLift. Yang ini gratis.';

  @override
  String get awardFirstWorkoutName => 'Latihan pertama';

  @override
  String get awardFirstWorkoutLine => 'Yang pertama sudah tercatat. Itu yang paling berat.';

  @override
  String get awardFirstRoutineName => 'Rutinitas pertama';

  @override
  String get awardFirstRoutineLine => 'Kamu punya rencana untuk kembali.';

  @override
  String get awardFirstRecordName => 'Rekor pertama';

  @override
  String get awardFirstRecordLine => 'Kamu mengalahkan angkatan terbaikmu di sebuah gerakan.';

  @override
  String get awardStreak3Name => 'Tiga berturut-turut';

  @override
  String get awardStreak3Line => 'Tiga hari berturut-turut. Beginilah awalnya.';

  @override
  String get awardTonne1Name => 'Satu ton';

  @override
  String get awardTonne1Line => 'Seribu kilo terangkat di semua set-mu.';

  @override
  String get awardSets100Name => 'Seratus set';

  @override
  String get awardSets100Line => 'Seratus set selesai, satu per satu.';

  @override
  String get awardHours10Name => 'Sepuluh jam';

  @override
  String get awardHours10Line => 'Sepuluh jam latihan tercatat.';

  @override
  String get awardWorkouts50Name => 'Lima puluh latihan';

  @override
  String get awardWorkouts50Line => 'Lima puluh sesi sudah kamu lalui.';

  @override
  String get awardHours50Name => 'Lima puluh jam';

  @override
  String get awardHours50Line => 'Lima puluh jam di dalam gym.';

  @override
  String get awardsTitle => 'Medali';

  @override
  String get yearTitle => 'Tahunmu';

  @override
  String get yearBestMonth => 'Bulan terbaik';

  @override
  String get yearMonths => 'bulan';

  @override
  String get awardSpinHint => 'Seret medali untuk memutarnya';

  @override
  String get awardUnlocked => 'Pencapaian baru terbuka';

  @override
  String get medalNotYet => 'Not yet';

  @override
  String medalNotYetOf(String name) {
    return '$name, not yet';
  }

  @override
  String get awardNice => 'Keren!';

  @override
  String get awardSaveImage => 'Simpan gambar';

  @override
  String get awardSaved => 'Tersimpan di galerimu';

  @override
  String get awardStreak7Name => 'Tujuh hari';

  @override
  String get awardStreak7Line => 'Seminggu penuh tanpa absen sehari pun.';

  @override
  String get awardStreak30Name => 'Tiga puluh hari';

  @override
  String get awardStreak30Line => 'Sebulan berturut-turut. Sekarang ini sudah kebiasaan.';

  @override
  String get awardWorkouts100Name => 'Seratus latihan';

  @override
  String get awardWorkouts100Line => 'Seratus sesi tercatat, dari awal sampai akhir.';

  @override
  String get awardTonnes100Name => 'Seratus ton';

  @override
  String get awardTonnes100Line => 'Semua yang pernah kamu angkat berjumlah 100.000 kg.';

  @override
  String get awardSets1000Name => 'Seribu set';

  @override
  String get awardSets1000Line => 'Satu set demi satu set, seribu jumlahnya.';

  @override
  String get profile => 'Profil';

  @override
  String get editProfile => 'Edit profil';

  @override
  String get pickBadge => 'Lencana';

  @override
  String get statWorkouts => 'Latihan';

  @override
  String get statTrained => 'Dilatih';

  @override
  String get statSets => 'Set';

  @override
  String get statLifted => 'Diangkat';

  @override
  String get statStreak => 'Runtutan';

  @override
  String get statDays => 'hari';

  @override
  String get unitHours => 'j';

  @override
  String get unitTonnes => 'tonnes';

  @override
  String get unitDays => 'hari';

  @override
  String get snapshots => 'Foto';

  @override
  String get snapNow => 'Ambil satu';

  @override
  String get addCover => 'Tambah sampul';

  @override
  String get addTodayWidget => 'Hari ini sudah atau belum';

  @override
  String get photosCard => 'Foto-fotomu';

  @override
  String get handleLabel => 'Nama pengguna';

  @override
  String get setupTitle => 'Isi ini dan sisa halaman terisi sendiri';

  @override
  String get setupHint =>
      'Setiap angka di sini berasal dari yang kamu catat. Tidak ada yang dikirim ke mana pun.';

  @override
  String get setupWorkout => 'Catat latihan pertamamu';

  @override
  String get setupWeight => 'Tulis berat badanmu';

  @override
  String get setupMeasures => 'Ukur tubuhmu';

  @override
  String get setupPhoto => 'Ambil foto progres pertamamu';

  @override
  String get progressTitle => 'Progres';

  @override
  String get tileVolume30 => 'Volume · 30h';

  @override
  String get tileAddWeight => 'Tambahkan punyamu';

  @override
  String get heatToneTitle => 'Warna panas';

  @override
  String get heatToneHint => 'Hanya mengubah cara kisi dan tubuh diwarnai.';

  @override
  String get thisWeekTitle => 'Minggu ini';

  @override
  String get momentsEmptyTitle => 'Belum ada apa-apa di sini';

  @override
  String get deletePhotoTitle => 'Hapus foto ini?';

  @override
  String get deletePhotoBody => 'Foto ini hilang untuk selamanya.';

  @override
  String get awardsEarned => 'Diraih';

  @override
  String get awardsLocked => 'Terkunci';

  @override
  String get awardStreak100Name => 'Seratus hari';

  @override
  String get awardWorkouts10Name => 'Sepuluh latihan';

  @override
  String get awardWorkouts10Line => 'Sepuluh yang pertama adalah penentunya.';

  @override
  String get awardWorkouts365Name => 'Tiga ratus enam puluh lima';

  @override
  String get awardWorkouts365Line => 'Satu latihan untuk setiap hari dalam setahun, dicatat satu per satu.';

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
  String get awardTonnes10Name => 'Sepuluh ton';

  @override
  String get awardTonnes10Line => 'Sepuluh ribu kilo sudah melewati tanganmu.';

  @override
  String get awardHours100Name => 'Seratus jam';

  @override
  String get awardHours100Line => 'Seratus jam di bawah barbel, stopwatch di tangan.';

  @override
  String awardWonOn(String date) {
    return 'Diraih pada $date';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'gold': 'Emas',
      'blue': 'Biru',
      'green': 'Hijau',
      'other': 'Lencana',
    });
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return 'Sejak $date';
  }

  @override
  String levelShort(int n) {
    return 'Level $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n latihan lagi ke level $next');
    return '$_temp0';
  }

  @override
  String heightCm(int n) {
    return '$n cm';
  }

  @override
  String heatToneName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'ember': 'Bara',
      'green': 'Hijau',
      'blue': 'Biru',
      'mono': 'Abu-abu',
      'other': 'Warna',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$n set';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return '$n dari $goal minggu ini';
  }

  @override
  String momentCount(int n) {
    return '$n foto';
  }

  @override
  String photosSelected(int n) {
    return '$n dipilih';
  }

  @override
  String deletePhotosTitle(int n) {
    return 'Hapus $n foto?';
  }

  @override
  String get momentsEmptyHint =>
      'Potret gym, papan tulis, susunan pelat. Apa pun yang ingin kamu ingat. Semua tetap di ponsel dan hanya kamu yang melihatnya.';

  @override
  String get awardStreak100Line => 'Seratus hari berturut-turut. Ini bukan lagi motivasi, ini sudah dirimu.';

  @override
  String get coverLabel => 'SAMPUL';

  @override
  String get removeCover => 'Hapus sampul';

  @override
  String get startTitle => 'Mulai latihan';

  @override
  String get logTitle => 'Catat latihan';

  @override
  String get logHint => 'Tanpa timer, cukup isi apa yang kamu lakukan.';

  @override
  String get orStartFrom => 'Atau mulai dari';

  @override
  String get pickExercisesOption => 'Pilih gerakan';

  @override
  String get chooseFocusOption => 'Pilih fokus';

  @override
  String get plannedRoutine => 'DIRENCANAKAN';

  @override
  String get logWorkoutAction => 'CATAT LATIHAN';

  @override
  String get logging => 'MENCATAT';

  @override
  String get placesLabel => 'Tempatku';

  @override
  String get undo => 'Urungkan';

  @override
  String get deleteSet => 'Hapus set';

  @override
  String get setDeleted => 'Set dihapus';

  @override
  String get removeWarmup => 'Hapus pemanasan';

  @override
  String get addWeightAction => 'Tambah beban';

  @override
  String get workoutOverview => 'Latihan ini';

  @override
  String get allExercisesShort => 'Semua';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total set';
  }

  @override
  String get nowLabel => 'Sekarang';

  @override
  String get deleteWorkout => 'Hapus latihan';

  @override
  String get deleteWorkoutBody => 'Latihan ini dan semua set-nya akan dihapus dari riwayatmu.';

  @override
  String get themeAuto => 'Otomatis';

  @override
  String get themeAutoHint => 'Mengikuti ponselmu';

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
  String get demoSizeTitle => 'Demo gerakan saat latihan';

  @override
  String get demoLarge => 'Besar';

  @override
  String get demoSmall => 'Kecil';

  @override
  String get demoOff => 'Tersembunyi';

  @override
  String get demoLoopTitle => 'Animasi demo';

  @override
  String get demoLoopAlways => 'Berulang';

  @override
  String get demoLoopShort => '10 detik';

  @override
  String get demoLoopHint =>
      'Diputar sekitar 10 detik lalu berhenti di posisi awal. Ketuk demo untuk menontonnya lagi.';

  @override
  String get alarmStyleTitle => 'Saat istirahat selesai';

  @override
  String get alarmStyleLoud => 'Selalu berbunyi';

  @override
  String get alarmStyleQuiet => 'Ikuti mode senyap';

  @override
  String get alarmStyleVibrate => 'Getar saja';

  @override
  String get alarmStyleHint =>
      'Selalu berbunyi memakai volume alarm, bahkan saat senyap. Ikuti mode senyap memakai volume notifikasi dan hanya bergetar saat ponselmu dibisukan.';

  @override
  String get suggestedPicks => 'Disarankan untukmu';

  @override
  String get moreOptions => 'Opsi lainnya';

  @override
  String get suggestInWorkouts => 'Sarankan di latihan cepat';

  @override
  String get suggestInWorkoutsHint =>
      'Mati berarti tidak masuk pilihan yang dibuat untukmu. Kamu tetap bisa menambahkannya manual.';

  @override
  String get onbPlaceTitle => 'Di mana kamu latihan?';

  @override
  String get onbPlaceWhy =>
      'Pilih semua tempat kamu latihan. Kami hanya akan menyarankan yang bisa kamu lakukan di masing-masing.';

  @override
  String get onbPlaceGear => 'Apa yang ada di sana?';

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
    return 'JARAK ($unit)';
  }

  @override
  String get timeCol => 'WAKTU';

  @override
  String get timePerSideCol => 'WAKTU / SISI';

  @override
  String get timeMinutesTitle => 'Waktu (menit)';

  @override
  String get timeSecondsTitle => 'Waktu (detik)';

  @override
  String distanceTitle(String unit) {
    return 'Jarak ($unit)';
  }

  @override
  String get holdLabel => 'Tahan';

  @override
  String get stopLabel => 'Berhenti';

  @override
  String startHold(String time) {
    return 'Mulai · $time';
  }

  @override
  String get exerciseTypeLabel => 'Catat berdasarkan';

  @override
  String get typeReps => 'Repetisi & beban';

  @override
  String get typeTime => 'Waktu';

  @override
  String get typeCardio => 'Jarak & waktu';

  @override
  String get exerciseTypeHint =>
      'Kardio seperti lari atau renang mencatat jarak dan waktu. Gerakan tahan seperti plank mencatat waktu.';

  @override
  String get howToLabel => 'Cara melakukan (opsional)';

  @override
  String get howToHint => 'Satu langkah per baris';

  @override
  String get editExercise => 'Edit gerakan';

  @override
  String get saveChanges => 'Simpan perubahan';

  @override
  String get noStepsYet => 'Belum ada langkah. Tulis sendiri supaya kamu ingat caranya.';

  @override
  String get addSteps => 'Tulis langkahnya';

  @override
  String get setTypeRestPause => 'Rest-pause';

  @override
  String get setTypeNormalInfo => 'Set biasa. Dihitung ke volume dan rekormu.';

  @override
  String get setTypeWarmupInfo => 'Set ringan untuk bersiap. Tidak dihitung ke volume atau rekor.';

  @override
  String get setTypeDropInfo => 'Langsung setelah satu set, turunkan beban dan lanjutkan tanpa istirahat.';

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
      'Terus sampai kamu tidak bisa melakukan satu repetisi bersih lagi. Catat repetisi yang benar-benar kamu lakukan.';

  @override
  String get setTypeRestPauseInfo =>
      'Istirahat 10 sampai 20 detik setelah set, lalu peras beberapa repetisi lagi.';

  @override
  String get planFormatNotes =>
      'Pakai nama gerakan persis seperti di daftar. \"sets\", \"reps\" (angka atau rentang seperti \"8-12\"), \"weight\" (dalam satuan yang diberikan), \"rest\" dalam detik, dan \"days\" bersifat opsional. Untuk gerakan yang ditandai kardio atau waktu di daftar, pakai \"time\" (detik, atau seperti \"30:00\") dan \"distance\" (dalam km) sebagai ganti \"reps\"; untuk memberi tiap set nilainya sendiri, tuliskan di \"plan\", satu entri per set dengan \"reps\" dan \"weight\"-nya sendiri (tambahkan \"type\": \"warmup\" untuk set pemanasan). \"superset\": true merangkai gerakan dengan yang berikutnya. Untuk beberapa minggu, kelompokkan rutinitas di dalam \"weeks\" seperti contoh kedua.';

  @override
  String get planSets => 'Rencanakan set';

  @override
  String get planSetsHint =>
      'Pilih jenis, repetisi, dan beban tiap set. Biarkan beban di Otomatis untuk mulai dari sesi terakhirmu.';

  @override
  String get planHintReps => 'Pilih jenis dan repetisi tiap set. Otomatis mulai dari sesi terakhirmu.';

  @override
  String get planHintTime => 'Pilih jenis dan waktu tiap set. Otomatis mulai dari sesi terakhirmu.';

  @override
  String get planHintTimeWeight =>
      'Pilih jenis, waktu, dan beban tiap set. Otomatis mulai dari sesi terakhirmu.';

  @override
  String get planHintCardio => 'Pilih jarak dan waktu tiap set. Otomatis mulai dari sesi terakhirmu.';

  @override
  String get timeOnly => 'Waktu saja';

  @override
  String get autoValue => 'Otomatis';

  @override
  String get clearPlan => 'Hapus rencana';

  @override
  String get shareRoutine => 'Bagikan rutinitas';

  @override
  String get shareWeek => 'Bagikan mingguku';

  @override
  String get shareWeekHint => 'Semua rutinitasmu dan hari masing-masing.';

  @override
  String shareMessage(String name) {
    return '$name: buka file ini dengan StrideLift untuk menambahkannya.';
  }

  @override
  String get importRoutines => 'Impor rutinitas';

  @override
  String get importPasteHint =>
      'Tempel rutinitas di sini: yang dibagikan dari StrideLift, jawaban AI, JSON, atau CSV.';

  @override
  String get pasteAction => 'Tempel';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n rutinitas');
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => 'Pakai juga jadwal mingguannya';

  @override
  String get useTheirScheduleHint => 'Hari-hari yang dibawanya menggantikan rencanamu di hari itu.';

  @override
  String get addToMyRoutines => 'Tambahkan ke rutinitasku';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n rutinitas ditambahkan');
    return '$_temp0';
  }

  @override
  String get nothingToImport => 'Tidak ada yang bisa diimpor StrideLift di sini';

  @override
  String get aiStepCopy => 'Salin permintaannya. Isinya daftar gerakanmu dan format yang dibaca StrideLift.';

  @override
  String get aiStepAsk =>
      'Tempel ke AI mana pun dan sebutkan maumu: berapa hari seminggu, tujuan, berapa minggu.';

  @override
  String get aiStepPaste => 'Tempel jawabannya di bawah dan impor. Tidak perlu file.';

  @override
  String get copyForAi => 'Salin untuk AI';

  @override
  String get copiedDone => 'Disalin';

  @override
  String get aiPasteHint => 'Tempel jawaban AI di sini';

  @override
  String get importAction => 'Impor';

  @override
  String get showFormat => 'Lihat formatnya';

  @override
  String get shareAsFile => 'Bagikan sebagai file';

  @override
  String get recoveryTab => 'Pemulihan';

  @override
  String recoveryOverall(int pct) {
    return 'Tubuh $pct% pulih';
  }

  @override
  String get recoveryAllFresh => 'Semuanya sudah pulih. Hari yang bagus untuk melatih apa saja.';

  @override
  String recoveryStill(String muscles) {
    return 'Masih pulih: $muscles';
  }

  @override
  String get recoveryTired => 'Lelah';

  @override
  String get recoveryFresh => 'Segar';

  @override
  String get recoveryHint =>
      'Ketuk otot untuk melihat seberapa pulih. Set terbaru lebih berpengaruh, dan yang lebih berat (menurut RPE) lebih lagi.';

  @override
  String recoveryPct(int pct) {
    return '$pct% pulih';
  }

  @override
  String readyInHours(int h) {
    return 'siap dalam ~$h j';
  }

  @override
  String get tplAbcd => 'Empat hari: dada dan trisep, punggung dan bisep, kaki, bahu dan perut.';

  @override
  String get tplAbcde => 'Lima hari, satu kelompok otot per hari: dada, punggung, kaki, bahu, lengan.';

  @override
  String get elapsedCaps => 'BERLALU';

  @override
  String get tapToChange => 'Ketuk untuk mengubah';

  @override
  String get swipeToSkipHint => 'Geser timer ke samping untuk melewati istirahat.';

  @override
  String get screenLocked => 'Layar terkunci';

  @override
  String get lockedHint => 'Tekan dan tahan sidik jari di atas untuk membuka';

  @override
  String get liveDoneSet => 'Set selesai';

  @override
  String get liveSkipRest => 'Lewati istirahat';

  @override
  String get livePause => 'Jeda';

  @override
  String get liveResume => 'Lanjutkan';

  @override
  String get liveNext => 'Berikutnya';

  @override
  String liveUpNext(String name) {
    return 'Berikutnya: $name';
  }

  @override
  String get stickerOpen => 'Bagikan di atas foto';

  @override
  String get stickerNoPhoto => 'Tanpa foto';

  @override
  String get stickerWorkout => 'Latihan';

  @override
  String get stickerStreak => 'Runtutan';

  @override
  String get stickerDate => 'Tanggal';

  @override
  String get stickerHint => 'Seret untuk memindahkan, cubit untuk mengubah ukuran atau memutarnya';

  @override
  String get stickerSaved => 'Tersimpan di galerimu';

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
  String get stickerWeek => 'Minggu ini';

  @override
  String get getReady => 'Bersiap';

  @override
  String sideOfTwo(String n) {
    return 'Sisi $n dari 2';
  }

  @override
  String get switchSides => 'Ganti sisi';

  @override
  String get stickerGallery => 'Galeri';

  @override
  String get stickerCamera => 'Kamera';

  @override
  String get shareIntroTitle => 'Bagikan rutinitas ini';

  @override
  String get shareIntroBody =>
      'Kirim ke pasangan, teman, atau keluargamu. Mereka mendapat file kecil yang terbuka di StrideLift dan menambahkannya dengan satu ketukan, lengkap dengan set dan bebannya.';

  @override
  String get removedFromRoutine => 'Dihapus dari rutinitas';

  @override
  String get radarTitle => '30 hari terakhir';

  @override
  String get radarHint => 'Lihat area mana yang perlu lebih banyak latihan';

  @override
  String get radarEmpty => 'Latihan beberapa hari untuk melihat keseimbanganmu';

  @override
  String get radarBalanced => 'Keseimbangan bagus sejauh ini';

  @override
  String radarFocus(String list) {
    return 'Perlu lebih banyak: $list';
  }

  @override
  String get countdownReady => 'Bersiap';

  @override
  String get countdownSkip => 'Ketuk untuk mulai sekarang';

  @override
  String get countdownSetting => 'Hitung mundur sebelum mulai';

  @override
  String get effortSetting => 'Catat usaha per set';

  @override
  String get effortHint =>
      'RPE: 10 berarti tenaga habis, 8 berarti sisa dua repetisi. RIR menghitung repetisi yang masih tersisa. Jika set punya nilai ini, perkiraan 1RM memakai tabel RPE.';

  @override
  String get rirHint => '0 berarti tenaga habis, 2 berarti sisa dua repetisi.';

  @override
  String get addWeekWidget => 'Tambah widget minggu';

  @override
  String get gamificationSetting => 'Medali dan level';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n repetisi');
    return '$_temp0';
  }

  @override
  String get prBestSet => 'Set terbaik';

  @override
  String get weekStartSetting => 'Minggu dimulai pada';

  @override
  String get streakByGoalSetting => 'Streak by weekly goal';

  @override
  String get stepOutOfWorkout => 'Jeda dan keluar';

  @override
  String get saveToRoutine => 'SIMPAN PERUBAHAN KE RUTINITAS';

  @override
  String get routineUpdated => 'Rutinitas diperbarui';

  @override
  String saveChangesTitle(String name) {
    return 'Simpan perubahan ke $name?';
  }

  @override
  String get saveChangesBody => 'Lain kali kamu memulainya, rutinitas akan memuat perubahan ini.';

  @override
  String get routineOrderChanged => 'Urutan gerakan baru';

  @override
  String get mineOnly => 'Buatanmu';

  @override
  String createNamed(String name) {
    return 'Tidak ada? Buat “$name”';
  }

  @override
  String get orStartWith => 'Atau mulai dengan';

  @override
  String get warmupFocus => 'Pemanasan';

  @override
  String get warmupFocusHint => 'Mobilitas dan aktivasi, dengan atau tanpa alat';

  @override
  String get cardioFocus => 'Kardio';

  @override
  String get cardioPickHint => 'Tap what you want to do today, one or more.';

  @override
  String get cardioFocusHint => 'Lari, sepeda, dayung, atau lompat tali, berdasarkan jarak dan waktu';

  @override
  String get homeRecommended => 'Disarankan di beranda';

  @override
  String get homeRoutines => 'Rutinitas di beranda';

  @override
  String get homeRoutinesHint => 'Yang terakhir dilakukan lebih dulu';

  @override
  String get homeWeekStats => 'Minggu ini di beranda';

  @override
  String get homeWeekStatsHint => 'Volume, set, dan PR minggu ini';

  @override
  String get stepsSetting => 'Langkah dari Health Connect';

  @override
  String get stepsSettingHint => 'Langkah hari ini di Beranda';

  @override
  String get stepsToday => 'Langkah hari ini';

  @override
  String stepsOfGoal(String goal) {
    return 'dari $goal';
  }

  @override
  String stepsTodayCount(String count) {
    return '$count langkah hari ini';
  }

  @override
  String get stepsGoal => 'Target langkah harian';

  @override
  String get stepsNoAccess => 'Tidak ada akses ke langkahmu';

  @override
  String get stepsGrant => 'Ketuk untuk mengizinkannya di Health Connect';

  @override
  String get stepsInfoRead =>
      'Hanya membaca jumlah langkahmu. Tidak pernah membaca yang lain atau menulis ke Health Connect.';

  @override
  String get stepsInfoLocal => 'Your steps stay on your phone and in your own backups.';

  @override
  String get stepsInfoOff => 'Matikan kapan saja di Pengaturan atau di Health Connect.';

  @override
  String get stepsManage => 'Kelola izin';

  @override
  String get routineDoneToday => 'Selesai hari ini · kerja bagus';

  @override
  String get trainAgain => 'Latihan lagi';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hari lalu',
      one: 'Selesai kemarin',
      zero: 'Selesai hari ini',
    );
    return '$_temp0';
  }

  @override
  String get archivedFilter => 'Diarsipkan';

  @override
  String get archiveExercise => 'Arsipkan gerakan';

  @override
  String get restoreExercise => 'Pulihkan';

  @override
  String get archivedToast => 'Gerakan diarsipkan';

  @override
  String get archivedToastHint => 'Temukan di Gerakan › Diarsipkan';

  @override
  String get archivedBanner => 'Diarsipkan. Tidak muncul di daftar dan saran; riwayatmu tetap disimpan.';

  @override
  String get videoMarksHint => 'Jeda di sebuah langkah dan ketuk pin untuk melompat ke sana lain kali.';

  @override
  String get videoMarkHere => 'Tandai langkah ini di sini';

  @override
  String get sectionGeneral => 'Umum';

  @override
  String get sectionTraining => 'Latihan';

  @override
  String get sectionAlerts => 'Pengingat & alarm';

  @override
  String get sectionHome => 'Beranda';

  @override
  String get sectionWidgets => 'Widget';

  @override
  String get sectionData => 'Data & cadangan';

  @override
  String get multiPlanSetting => 'Beberapa rutinitas sehari';

  @override
  String get multiPlanHint =>
      'Ketuk setiap rutinitas untuk hari ini. Urutannya sesuai urutan kamu menambahkannya.';

  @override
  String routineOfDay(int n, int total) {
    return '$n dari $total hari ini';
  }

  @override
  String get nextToday => 'Berikutnya hari ini';

  @override
  String get planAboutMe => 'Tentang aku:';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex, $age tahun, tinggi $height, $weight.';
  }

  @override
  String planDays(int n) {
    return 'Aku ingin latihan $n hari seminggu.';
  }

  @override
  String get planNoHistory =>
      'Belum ada latihan tercatat: anggap aku pemula dan jaga volume serta beban tetap konservatif.';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n latihan tercatat dalam 30 hari terakhir.',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => 'Set terbaik baru-baru ini';

  @override
  String get planAskFirst =>
      'Kalau kamu tidak tahu tujuanku (kekuatan, otot, turun lemak, atau kebugaran umum) atau berapa lama setiap sesi boleh berlangsung, tanyakan dulu dalam satu pesan singkat. Setelah itu, jawab hanya dengan JSON.';

  @override
  String get backToTop => 'Kembali ke atas';

  @override
  String get deleteExerciseTitle => 'Hapus gerakan ini?';

  @override
  String deleteExerciseBody(String name) {
    return '\"$name\" akan dihapus dari pustaka dan rutinitasmu. Set lamamu tetap disimpan.';
  }

  @override
  String get exportForStravaHint =>
      'Unggah lewat browser di strava.com/upload/select (aplikasi Strava tidak bisa mengimpor file). Akan muncul sebagai Weight Training dengan set-mu.';

  @override
  String get manualStartTime => 'Waktu mulai';

  @override
  String get manualDuration => 'Durasi';

  @override
  String get manualDurationUnset => 'Tambah durasi';

  @override
  String get stravaRow => 'Ekspor ke Strava (beta)';

  @override
  String get stravaBeta => 'BETA';

  @override
  String get stravaIntro =>
      'Pilih latihan untuk dibawa ke Strava. Kamu mendapat file .fit: unggah lewat browser di strava.com/upload/select dan akan muncul sebagai Weight Training dengan set-mu.';

  @override
  String shareTo(String app) {
    return 'Share to $app';
  }

  @override
  String get shareMore => 'More';

  @override
  String get shareFeed => 'My feed';

  @override
  String get stravaEmpty => 'Belum ada latihan untuk diekspor.';

  @override
  String get tapToPause => 'Ketuk untuk jeda';

  @override
  String get holdPausedHint => 'Dijeda · ketuk untuk lanjut';

  @override
  String get finishHoldNow => 'Selesaikan set sekarang';

  @override
  String get barWeightExercise => 'Berat barbel atau sled';

  @override
  String get barWeightHint => 'Dipakai oleh kalkulator pelat';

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
  String get barWeightCustom => 'Milikmu · ketuk untuk reset';

  @override
  String get groupRename => 'Ganti nama grup';

  @override
  String get groupUngroup => 'Hapus grup, simpan rutinitas';

  @override
  String get groupDeleteAll => 'Hapus grup dan rutinitasnya';

  @override
  String groupDeleteTitle(String name) {
    return 'Hapus “$name”?';
  }

  @override
  String groupDeleteBody(String count) {
    return '$count akan dihapus. Riwayat latihanmu tetap disimpan.';
  }

  @override
  String get tplRr =>
      'Klasik r/bodyweightfitness: seluruh tubuh tiga hari seminggu. Naik satu tingkat saat sudah terasa mudah.';

  @override
  String get levelUpKicker => 'LANGKAH BERIKUTNYA';

  @override
  String levelUpBody(int reps, String name) {
    return '3×$reps di $name dua latihan berturut-turut. Siap untuk langkah berikutnya?';
  }

  @override
  String levelUpSwap(String routine) {
    return 'Ganti di $routine';
  }

  @override
  String get levelUpSee => 'Lihat caranya';

  @override
  String get levelUpLater => 'Jangan sekarang';

  @override
  String get levelUpStay => 'Tetap yang ini';

  @override
  String levelUpSwapped(String name, String routine) {
    return '$name sekarang ada di $routine';
  }

  @override
  String get levelUpStayed => 'Tidak ada lagi saran naik tingkat untuk yang ini';

  @override
  String get levelHintsSetting => 'Sarankan langkah berikutnya';

  @override
  String get heatmapLabelsSetting => 'Hari dan bulan di peta aktivitas';

  @override
  String get rmPercent => 'PERSENTASE';

  @override
  String rmAtPercent(String pct) {
    return '$pct dari maksimalmu';
  }

  @override
  String get copyWorkout => 'Salin sebagai teks';

  @override
  String get goalSet => 'Pasang target';

  @override
  String get goalTargetReps => 'TARGET REPETISI';

  @override
  String goalToGo(String value) {
    return '$value lagi';
  }

  @override
  String get goalReached => 'Target tercapai';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n hari lagi');
    return '$_temp0';
  }

  @override
  String get goalOverdue => 'Lewat tanggal';

  @override
  String get goalDeadline => 'TENGGAT';

  @override
  String get goalNoDeadline => 'Tanpa tenggat';

  @override
  String get goalRemove => 'Hapus target';

  @override
  String get exerciseNameMissing => 'Beri nama';

  @override
  String get aliasesLabel => 'Juga disebut (opsional)';

  @override
  String get aliasesHint => 'Nama lain, dipisahkan koma';

  @override
  String alsoCalled(String names) {
    return 'Juga: $names';
  }

  @override
  String get addToRoutine => 'Tambahkan ke rutinitas';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Di $n rutinitas',
      zero: 'Belum ada di rutinitas mana pun',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => 'Sudah ada di dalamnya';

  @override
  String get restInRoutine => 'Istirahat di rutinitas ini';

  @override
  String get restInRoutineHint => 'Sama dengan gerakannya';

  @override
  String get restInRoutineReset => 'Hanya di sini · ketuk untuk batal';

  @override
  String get swapExercise => 'Tukar gerakan';

  @override
  String get swapShort => 'Tukar';

  @override
  String swapHint(String name) {
    return 'Sebagai ganti $name, hanya untuk hari ini. Setelah selesai, kamu bisa menyimpannya di rutinitas.';
  }

  @override
  String get swapKeepsDone => 'Set yang sudah kamu lakukan tetap tercatat; gerakan baru melanjutkan sisanya.';

  @override
  String swapSameMuscle(String muscle) {
    return 'Otot yang sama · $muscle';
  }

  @override
  String get swapDoneBefore => 'Pernah dilakukan';

  @override
  String get multiPlanSettingHint => 'Lebih dari satu rutinitas di hari yang sama';

  @override
  String get levelHintsHint => 'Menyarankan versi yang lebih sulit';

  @override
  String get focusCardHint => 'Rutinitas hari ini, di atas Beranda';

  @override
  String get gamificationHint => 'Medali, level, dan perayaan';

  @override
  String get exerciseSettings => 'Pengaturan gerakan ini';

  @override
  String get exerciseSettingsHint => 'Istirahat, progresi, pemanasan, dan lainnya';

  @override
  String get appIcon => 'Ikon aplikasi';

  @override
  String get appIconHint => 'Tampilan StrideLift di layar utama';

  @override
  String get appIconColors => 'Warna';

  @override
  String get appIconDesigns => 'Desain';

  @override
  String get appIconNote => 'Layar utama mungkin butuh beberapa detik untuk menampilkan perubahan.';

  @override
  String get appIconDefault => 'Asli';

  @override
  String get appIconLight => 'Terang';

  @override
  String get appIconSand => 'Pasir';

  @override
  String get appIconGraphite => 'Grafit';

  @override
  String get appIconSage => 'Sage';

  @override
  String get appIconNight => 'Malam';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => 'Medali';

  @override
  String get appIconGlass => 'Kaca';

  @override
  String get appIconStopwatch => 'Stopwatch';

  @override
  String get appIconMarble => 'Marmer';

  @override
  String get nfcRow => 'Stiker NFC';

  @override
  String get nfcRowHint => 'Tempelkan ponsel untuk melihat latihan hari ini';

  @override
  String get nfcTitle => 'Stiker NFC';

  @override
  String get nfcSubtitle => 'Satu stiker untuk seminggu penuh';

  @override
  String get nfcPoint1 => 'Latihan hari ini, siap';

  @override
  String get nfcPoint1Body =>
      'Tempelkan ponsel dan rutinitas hari ini terbuka dengan latihannya. Kamu mulai saat sudah siap.';

  @override
  String get nfcPoint2 => 'Saat hari istirahat, ia memberi tahu';

  @override
  String get nfcPoint2Body =>
      'Kalau hari ini hari istirahat, kamu akan melihatnya, dan tetap bisa latihan kalau mau.';

  @override
  String get nfcPoint3 => 'Ditulis sekali saja';

  @override
  String get nfcPoint3Body => 'Ubah rencanamu kapan saja: stiker selalu membuka yang dijadwalkan hari itu.';

  @override
  String get nfcUse => 'Gunakan stiker';

  @override
  String get nfcUseHint => 'Saat mati, menempelkan stiker tidak melakukan apa-apa';

  @override
  String get nfcWrite => 'Tulis stiker';

  @override
  String get nfcOn => 'Aktif';

  @override
  String get nfcOff => 'Mati';

  @override
  String get todayRestBody => 'Istirahat juga bagian dari rencana. Ototmu tumbuh saat kamu pulih.';

  @override
  String get todayNotNow => 'Nanti saja';

  @override
  String get nfcWaitTitle => 'Tempelkan stiker ke ponsel';

  @override
  String get nfcWaitBody => 'Tahan di bagian belakang ponsel, dekat kamera, sampai bergetar.';

  @override
  String get nfcTip => 'Stiker NTAG213, 215, atau 216 apa pun bisa. Paling umum dan harganya sangat murah.';

  @override
  String get nfcDoneTitle => 'Stiker siap';

  @override
  String get nfcDoneBody => 'Tempel di tempat yang kamu lihat saat datang: tas gym, botol, atau loker.';

  @override
  String get nfcOffTitle => 'NFC mati';

  @override
  String get nfcOffBody => 'Nyalakan NFC di pengaturan ponsel untuk menulis stiker.';

  @override
  String get nfcOpenSettings => 'Buka pengaturan';

  @override
  String get nfcFailTitle => 'Gagal menulis';

  @override
  String get nfcErrLocked => 'Stiker ini terkunci dan tidak bisa ditulis.';

  @override
  String get nfcErrSmall => 'Tidak muat di stiker ini. Pakai NTAG213 atau yang lebih besar.';

  @override
  String get nfcErrLost => 'Stiker bergeser sebelum selesai. Tahan diam dan coba lagi.';

  @override
  String get nfcErrUnsupported => 'Stiker ini tidak didukung. Pakai NTAG213, 215, atau 216.';

  @override
  String get nfcRetry => 'Coba lagi';

  @override
  String get raceTitle => 'Lawan sesi terakhirmu';

  @override
  String raceSince(String date) {
    return 'Dibandingkan dengan $date';
  }

  @override
  String get raceAhead => 'Kamu unggul';

  @override
  String get raceBehind => 'Masih mengejar';

  @override
  String get raceEven => 'Imbang';

  @override
  String get raceToday => 'Hari ini';

  @override
  String get raceThen => 'Saat itu';

  @override
  String get raceHint =>
      'Hanya set yang sama yang dibandingkan: kalau kamu sudah 2, dengan 2 set pertamamu hari itu.';

  @override
  String get placeActiveNow => 'Kamu di sini';

  @override
  String get placeTapToUse => 'ketuk untuk latihan di sini';

  @override
  String get intervalDays => 'hari';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target hari';
  }

  @override
  String get toolNameRpe => 'Beban RPE';

  @override
  String get toolTitleRpe => 'Beban menurut RPE';

  @override
  String get toolDescRpe => 'Beban untuk usaha yang kamu inginkan';

  @override
  String get toolNameDots => 'Tingkat kekuatan';

  @override
  String get toolTitleDots => 'Tingkat kekuatan (DOTS)';

  @override
  String get toolDescDots => 'Kekuatanmu dibanding berat badanmu';

  @override
  String rpeResultHint(int reps, String rpe) {
    return 'Untuk $reps repetisi di RPE $rpe';
  }

  @override
  String get rpeYourSet => 'Set yang baru kamu lakukan';

  @override
  String get rpeGoal => 'Yang ingin kamu lakukan';

  @override
  String rpeOneRmLine(String value) {
    return 'Perkiraan 1RM: $value';
  }

  @override
  String get rpeExplain => 'RPE 10 berarti tidak bisa satu lagi; 8 berarti masih sisa dua.';

  @override
  String get dotsBestLifts => 'Angkatan terbaikmu';

  @override
  String get dotsSquat => 'SQUAT';

  @override
  String get dotsBench => 'BENCH PRESS';

  @override
  String get dotsDeadlift => 'DEADLIFT';

  @override
  String dotsTotalLine(String value) {
    return 'Total: $value';
  }

  @override
  String get dotsExplain =>
      'Membandingkan kekuatanmu dengan siapa pun, berapa pun berat badannya. Pakai repetisi tunggal terbaikmu, atau perkiraan 1RM.';

  @override
  String get dotsLevel0 => 'Pemula';

  @override
  String get dotsLevel1 => 'Menengah';

  @override
  String get dotsLevel2 => 'Mahir';

  @override
  String get dotsLevel3 => 'Sangat mahir';

  @override
  String get dotsLevel4 => 'Elit';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Skor Wilks';

  @override
  String get toolDescWilks => 'Skor powerlifting klasik';

  @override
  String get wilksExplain =>
      'Rumus powerlifting klasik. DOTS menggantikannya pada 2020, tapi banyak kompetisi dan peringkat masih memakainya.';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => 'Indeks massa bebas lemak';

  @override
  String get toolDescFfmi => 'Seberapa banyak otot untuk tinggimu';

  @override
  String get ffmiBodyFat => 'LEMAK TUBUH';

  @override
  String ffmiLeanLine(String value) {
    return 'Massa tanpa lemak: $value';
  }

  @override
  String get ffmiExplain =>
      'Seperti IMT, tapi tanpa lemak: hanya menghitung massa tanpa lemakmu. Disesuaikan dengan tinggi supaya orang tinggi dan pendek bisa dibandingkan dengan adil.';

  @override
  String get ffmiLevel0 => 'Di bawah rata-rata';

  @override
  String get ffmiLevel1 => 'Rata-rata';

  @override
  String get ffmiLevel2 => 'Di atas rata-rata';

  @override
  String get ffmiLevel3 => 'Sangat baik';

  @override
  String get ffmiLevel4 => 'Luar biasa';

  @override
  String get rpeEffortLabel => 'Usaha (RPE)';

  @override
  String get restRowHint => 'Antarset, kecuali gerakan punya pengaturan sendiri';

  @override
  String get effortRowHint => 'Catat RPE atau RIR di setiap set';

  @override
  String get countdownHint => '3, 2, 1 sebelum set pertama';

  @override
  String get keepScreenOnHint => 'Layar tetap menyala selama latihan';

  @override
  String get librePodsHrmSetting => 'Control AirPods heart rate with LibrePods';

  @override
  String get librePodsHrmHint =>
      'Starts heart rate on your AirPods Pro 3 with the workout, shows it live and stops it at the end';

  @override
  String get librePodsHrmMissing => 'LibrePods isn\'t installed, so this does nothing yet';

  @override
  String get demoSizeRowHint => 'Gambar gerakan selama latihan';

  @override
  String get demoLoopRowHint => 'Apakah animasinya berulang atau berhenti';

  @override
  String get trainReminderRowHint => 'Pengingat di hari-hari latihanmu';

  @override
  String get alarmSoundRowHint => 'Yang diputar saat istirahat selesai';

  @override
  String get alarmStyleRowHint => 'Apakah berbunyi di mode senyap';

  @override
  String get recommendedRowHint => 'Gerakan yang kami sarankan di Beranda';

  @override
  String get weightStepSetting => 'Langkah beban';

  @override
  String get weightStepHint => 'Yang ditambahkan tombol − dan +';

  @override
  String get prBestWorkout => 'Latihan terbaik';

  @override
  String get mergeExercise => 'Gabungkan';

  @override
  String mergeExerciseInto(String name) {
    return 'Gabungkan $name ke…';
  }

  @override
  String get mergeExerciseTitle => 'Gabungkan gerakan?';

  @override
  String mergeExerciseBody(String from, String to) {
    return 'Seluruh riwayat \"$from\" pindah ke \"$to\". \"$from\" tetap ada di pustakamu. Ini tidak bisa dibatalkan.';
  }

  @override
  String get mergedToast => 'Riwayat digabungkan';

  @override
  String get nutrition => 'Nutrisi';

  @override
  String get nutritionHomeEmpty => 'Air, protein, dan kalori';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · $protein g protein';
  }

  @override
  String get nutritionToday => 'Hari ini';

  @override
  String get nutritionYesterday => 'Kemarin';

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
  String get nutritionGoals => 'Target harian';

  @override
  String get kcalLabel => 'KALORI';

  @override
  String get kcalOver => 'lebih';

  @override
  String get waterLabel => 'AIR';

  @override
  String get waterDone => 'Target tercapai';

  @override
  String get waterCustom => 'Jumlah lain';

  @override
  String get glassSize => 'Ukuran gelas';

  @override
  String get supplementsLabel => 'SUPLEMEN';

  @override
  String get suppDoctor => 'From my doctor, such as iron';

  @override
  String get supplementsEmpty => 'Ketuk salah satu untuk menambahkannya, atau + untuk punyamu sendiri.';

  @override
  String get supplementsOwn => 'If you take something regularly, you can add it here.';

  @override
  String get addSupplement => 'Suplemen baru';

  @override
  String get supplementNameHint => 'Kreatin, vitamin D…';

  @override
  String removeSupplementTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String get removeSupplementBody => 'Hari-hari yang kamu tandai sebagai diminum ikut terhapus.';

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
  String get suppCaffeine => 'Kafein';

  @override
  String get myFoods => 'Makananku';

  @override
  String get newFood => 'Makanan baru';

  @override
  String get editFood => 'Edit makanan';

  @override
  String get foodNameHint => 'Whey protein, oat, roti…';

  @override
  String get servingLabel => 'PORSI';

  @override
  String get servingHint => '1 sendok takar · 30 g';

  @override
  String get perServing => 'PER PORSI';

  @override
  String get servingsLabel => 'Porsi';

  @override
  String get foodPhotoHint => 'Dengan latar polos, foto berubah jadi stiker.';

  @override
  String get cutoutWorking => 'Memotong…';

  @override
  String get cutoutTry => 'Potong latar';

  @override
  String get cutoutKeep => 'Foto utuh';

  @override
  String deleteFoodTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String get deleteFoodBody => 'Akan keluar dari makananmu. Yang sudah kamu catat tetap ada.';

  @override
  String get mealBreakfast => 'Sarapan';

  @override
  String get mealLunch => 'Makan siang';

  @override
  String get mealDinner => 'Makan malam';

  @override
  String get mealSnacks => 'Camilan';

  @override
  String get nothingLogged => 'Belum ada yang dicatat.';

  @override
  String addToMeal(String meal) {
    return 'Tambah ke $meal';
  }

  @override
  String get quickAdd => 'Tambah cepat';

  @override
  String get quickAddHint => 'Angkanya saja, tanpa menyimpan makanan.';

  @override
  String get quickAddName => 'Apa itu? (opsional)';

  @override
  String get logFood => 'Tambah';

  @override
  String loggedToast(String meal) {
    return 'Ditambahkan ke $meal';
  }

  @override
  String get entryRemoved => 'Dihapus';

  @override
  String get goalsFromProfile => 'Hitung dari profilku';

  @override
  String get goalsFromPlan => 'Use the numbers of My plan';

  @override
  String get goalsFromProfileHint => 'Kalori dari profilmu, 1,8 g protein dan 35 ml air per kg berat badan.';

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
  String get kcalEaten => 'Dimakan';

  @override
  String get kcalRemaining => 'Sisa';

  @override
  String waterTapHint(String amount) {
    return 'Ketuk gelas: + $amount';
  }

  @override
  String get shakeEmpty => 'Ketuk untuk memilih shake-mu';

  @override
  String shakeTapHint(String name) {
    return 'Ketuk: + $name';
  }

  @override
  String get shakePick => 'Shake-mu';

  @override
  String get shakePickHint => 'Ketuk shaker dan langsung tercatat sekaligus.';

  @override
  String get proteinLetter => 'P';

  @override
  String get carbsLetter => 'K';

  @override
  String get fatLetter => 'L';

  @override
  String get addBurnedLabel => 'Tambah kalori terbakar';

  @override
  String get addBurnedHint =>
      'Targetmu sudah menghitung aktivitas biasamu. Nyalakan ini hanya jika kamu memilih jarang bergerak: ini menambahkan yang dibakar tiap latihan di atas kebutuhan istirahat.';

  @override
  String get amountLabel => 'Jumlah';

  @override
  String amountIn(String unit) {
    return 'Jumlah ($unit)';
  }

  @override
  String get bodyweightLabel => 'Berat badan';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count makanan disalin');
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => 'Yang sudah kamu catat tetap seperti semula.';

  @override
  String get fiberLabel => 'Serat';

  @override
  String get sugarLabel => 'Gula';

  @override
  String get sodiumLabel => 'Natrium';

  @override
  String get foodDatabase => 'Basis data makanan';

  @override
  String get kcalBurned => 'Terbakar';

  @override
  String get mealOptions => 'Opsi makan';

  @override
  String get moreNutrients => 'Serat, gula, dan natrium';

  @override
  String ofGoal(String goal, String unit) {
    return 'dari $goal $unit';
  }

  @override
  String per100(String unit) {
    return 'per 100 $unit';
  }

  @override
  String get perServingShort => 'per porsi';

  @override
  String get foodCategory => 'KATEGORI';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count buah');
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count iris');
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count sendok takar');
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count sdm');
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count sdt');
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count cangkir');
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count gelas');
    return '$_temp0';
  }

  @override
  String get recentFoods => 'Terbaru';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count makanan');
    return '$_temp0';
  }

  @override
  String get renameLabel => 'Ganti nama';

  @override
  String get repeatFrom => 'Ulangi dari';

  @override
  String get repeatNone => 'Belum ada yang dicatat untuk waktu makan ini di hari lain.';

  @override
  String get restDayGoals => 'Target berbeda di hari istirahat';

  @override
  String get trainingDays => 'Hari latihan';

  @override
  String get restDays => 'Hari istirahat';

  @override
  String get trainingDay => 'Hari latihan';

  @override
  String get saveAsMeal => 'Simpan sebagai menu';

  @override
  String get savedMealNameHint => 'mis. Sarapan biasa';

  @override
  String get savedMealToast => 'Menu disimpan';

  @override
  String get savedMeals => 'Menu tersimpan';

  @override
  String get searchFoodsHint => 'Cari makanan';

  @override
  String get searchFoodsEmpty => 'Cari lebih dari 500 makanan berfoto, atau tambahkan punyamu.';

  @override
  String searchFoodsNone(String query) {
    return 'Tidak ada hasil untuk \"$query\". Buat sebagai makananmu sendiri.';
  }

  @override
  String get servingWeight => 'GRAM';

  @override
  String get weekAverage => 'Minggu ini';

  @override
  String get weekAvgEnergy => 'Rata-rata harian';

  @override
  String get weekAvgProtein => 'Protein per hari';

  @override
  String get weekEnergyOnTarget => 'Kalori sesuai target';

  @override
  String get weekProteinOnTarget => 'Protein sesuai target';

  @override
  String weekProteinAvg(int grams) {
    return '$grams g protein sehari';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$met dari $days hari sesuai target';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count hari tercatat');
    return '$_temp0';
  }

  @override
  String get weekNoData => 'Belum ada yang dicatat';

  @override
  String get weekOnTargetHint => 'Sesuai target: kalori dalam 10% dari target dan setidaknya 90% protein.';

  @override
  String get weightGoalLabel => 'Berat target';

  @override
  String weightGoalTitle(String unit) {
    return 'Berat target ($unit)';
  }

  @override
  String weightGoalLine(String weight) {
    return 'Target $weight';
  }

  @override
  String get weightGoalNone => 'Tahan untuk memasang target';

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
  String get weightGoalReached => 'Target tercapai';

  @override
  String weightToLose(String weight) {
    return '$weight lagi untuk turun';
  }

  @override
  String weightToGain(String weight) {
    return '$weight lagi untuk naik';
  }

  @override
  String get aminoHis => 'histidin';

  @override
  String get aminoIle => 'isoleusin';

  @override
  String get aminoLeu => 'leusin';

  @override
  String get aminoLys => 'lisin';

  @override
  String get aminoSaa => 'metionin';

  @override
  String get aminoAaa => 'fenilalanin';

  @override
  String get aminoThr => 'treonin';

  @override
  String get aminoTrp => 'triptofan';

  @override
  String get aminoVal => 'valin';

  @override
  String get animalProtein => 'Protein hewani';

  @override
  String get proteinQuality => 'Kualitas protein';

  @override
  String get qualityComplete => 'Lengkap';

  @override
  String get qualityAlmost => 'Hampir lengkap';

  @override
  String get qualityIncomplete => 'Tidak lengkap';

  @override
  String get qualityNoData => 'Belum ada data';

  @override
  String get qualityNoDataHint => 'Catat makanan dari basis data untuk melihat asam aminomu.';

  @override
  String get qualityAllCovered => 'Kesembilan asam amino esensial terpenuhi.';

  @override
  String qualityLimiting(String amino) {
    return 'Kurang $amino. Padukan dengan makanan yang kaya akan itu.';
  }

  @override
  String qualityCoverage(int pct) {
    return 'Berdasarkan $pct% proteinmu: makanan buatanmu tidak punya data asam amino.';
  }

  @override
  String get fatTypes => 'Jenis lemak';

  @override
  String get fatSaturated => 'Jenuh';

  @override
  String get fatMono => 'Tunggal';

  @override
  String get fatPoly => 'Ganda';

  @override
  String satLimitLine(String grams, int limit) {
    return 'Jenuh $grams g dari maks $limit g (10% kalori)';
  }

  @override
  String get sugarSodium => 'Gula dan natrium';

  @override
  String get shakeCard => 'Shake protein';

  @override
  String get mealOther => 'Makan';

  @override
  String get mealAdd => 'Tambah waktu makan';

  @override
  String get mealAddHint => 'mis. Sebelum latihan';

  @override
  String get mealsOfDay => 'Waktu makan hari ini';

  @override
  String get mealsHint =>
      'Buat sebanyak yang kamu mau. Menghapus satu memindahkan catatannya ke yang di atasnya.';

  @override
  String get trackersTitle => 'Sesuaikan';

  @override
  String get trackersHint => 'Tampilkan hanya yang ingin kamu pantau.';

  @override
  String get trackersDaily => 'Ringkasan harian';

  @override
  String get trackersDetail => 'Secara rinci';

  @override
  String get trackersCards => 'Kartu';

  @override
  String get prepTitle => 'Meal prep';

  @override
  String get prepNewShort => 'Masakan baru';

  @override
  String get prepNew => 'Masakan baru';

  @override
  String get prepEdit => 'Edit masakan';

  @override
  String get prepHint => 'Catat seluruh panci sekali, lalu makan sedikit demi sedikit.';

  @override
  String get prepEmpty =>
      'Masak banyak sekaligus? Catat sekali, lalu cukup sebutkan berapa dari sisanya yang kamu makan.';

  @override
  String get prepNameHint => 'mis. Ayam dan nasi';

  @override
  String get prepDefaultName => 'Masakan';

  @override
  String get prepIngredients => 'Bahan';

  @override
  String get prepAddIngredient => 'Tambah bahan';

  @override
  String get prepCookedWeight => 'BERAT MATANG';

  @override
  String prepCookedHint(String grams) {
    return 'Timbang pancinya setelah matang untuk angka yang tepat. Kosong memakai total mentah ($grams g).';
  }

  @override
  String get prepNeedWeight => 'Tambahkan berat matangnya: beberapa bahan tidak punya gram.';

  @override
  String prepLeftOf(String left, String total) {
    return 'Sisa $left dari $total';
  }

  @override
  String get prepOfWhatsLeft => '% dari sisanya';

  @override
  String get prepAll => 'Semua';

  @override
  String prepLogAmount(String grams) {
    return 'Catat $grams';
  }

  @override
  String get prepWeighLeft => 'Timbang sisanya';

  @override
  String get prepFinished => 'Masakan ini sudah habis.';

  @override
  String get approxValues => 'Perkiraan';

  @override
  String get editValues => 'Edit nilai';

  @override
  String get editValuesHint =>
      'Hanya mengubah entri ini. Untuk memperbaiki makanannya ke depan, edit dari Makananku.';

  @override
  String get editLibraryHint => 'Disimpan sebagai makananmu sendiri, dengan foto yang sama';

  @override
  String per100Line(String energy, String unit) {
    return '$energy per 100 $unit';
  }

  @override
  String get rawLabel => 'Mentah';

  @override
  String get cookedLabel => 'Matang';

  @override
  String get rawHint => 'Berat sebelum dimasak';

  @override
  String cookedHint(String factor) {
    return 'Berat setelah matang (×$factor berat mentah)';
  }

  @override
  String get servingsUnit => 'porsi';

  @override
  String logAmount(String energy) {
    return 'Catat · $energy';
  }

  @override
  String get catFruit => 'Buah';

  @override
  String get catVeg => 'Sayur';

  @override
  String get catMeat => 'Daging';

  @override
  String get catFish => 'Ikan';

  @override
  String get catEgg => 'Telur';

  @override
  String get catDairy => 'Susu & olahan';

  @override
  String get catGrain => 'Biji-bijian';

  @override
  String get catBakery => 'Roti & kue';

  @override
  String get catLegume => 'Kacang-kacangan';

  @override
  String get catNut => 'Kacang & biji';

  @override
  String get catOil => 'Minyak';

  @override
  String get catPantry => 'Bahan dapur';

  @override
  String get catDrink => 'Minuman';

  @override
  String get catSauce => 'Saus';

  @override
  String get catSpice => 'Bumbu';

  @override
  String get searchFoodsPrompt => 'Kamu makan apa?';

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
      'Cari makanan atau foto punyamu: yang paling sering kamu catat akan muncul di sini.';

  @override
  String get repeatEntry => 'Catat lagi';

  @override
  String get notifSuppChannel => 'Suplemen';

  @override
  String get notifSuppChannelWhy => 'Pengingat harian untuk minum suplemenmu';

  @override
  String get energySplit => 'Asal kalorinya';

  @override
  String get typicalServing => 'Porsi umum';

  @override
  String cookedYieldLine(String factor) {
    return 'Beratnya $factor× berat mentah';
  }

  @override
  String get readyDishes => 'Hidangan';

  @override
  String weightLastLine(String weight) {
    return 'Timbangan terakhir $weight';
  }

  @override
  String get proteinAnimalShort => 'Hewani';

  @override
  String get proteinPlantShort => 'Nabati';

  @override
  String kcalFromMacros(String value) {
    return 'Makro ini berjumlah sekitar $value';
  }

  @override
  String get useValue => 'Pakai';

  @override
  String get suppRowHint => 'Ketuk untuk menandai · tahan untuk detail';

  @override
  String get suppPhoto => 'Foto';

  @override
  String get suppDose => 'Dosis';

  @override
  String get suppDoseHint => '5 g, 2 kapsul…';

  @override
  String get suppRemind => 'Ingatkan aku';

  @override
  String mealPlanDefault(int n) {
    return 'Rencana $n';
  }

  @override
  String get mealPlansTitle => 'Rencana makan';

  @override
  String get mealPlanNew => 'Rencana baru';

  @override
  String fromPlan(String name) {
    return 'Dari $name';
  }

  @override
  String get logPlan => 'Catat';

  @override
  String get planFromDay => 'Salin hari ini';

  @override
  String get planNewHint =>
      'Rencanakan harimu seperti rutinitasmu, lalu catat satu waktu makan utuh dengan satu ketukan.';

  @override
  String get planLogDay => 'Catat waktu makan yang kosong';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n makanan dicatat');
    return '$_temp0';
  }

  @override
  String get planNoPlan => 'Tanpa rencana';

  @override
  String get planWeekHint => 'Ketuk sebuah hari untuk memberinya rencana.';

  @override
  String get planDuplicate => 'Duplikat';

  @override
  String planDeleteTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String get planDeleteBody => 'Hari-hari yang sudah kamu catat tetap seperti semula.';

  @override
  String get sectionBeta => 'Beta';

  @override
  String get nutritionBeta => 'Nutrisi';

  @override
  String get nutritionBetaHint => 'Makanan, air, dan suplemen';

  @override
  String get nutritionAboutTitle => 'Tentang Nutrisi';

  @override
  String get nutritionAboutSub => 'Apa itu, dan apa yang tidak akan pernah menjadi.';

  @override
  String get nutritionAboutWhatTitle => 'Bagian dari latihanmu';

  @override
  String get nutritionAboutWhat =>
      'Cara sederhana mencatat makanan, air, protein, dan suplemen tepat di samping latihanmu. StrideLift adalah aplikasi gym lebih dulu: Nutrisi ada supaya semuanya bisa di satu tempat, bukan untuk menggantikan aplikasi diet khusus.';

  @override
  String get nutritionAboutScanTitle => 'Tanpa pemindaian, selamanya';

  @override
  String get nutritionAboutScan =>
      'Memindai barcode lalu semua detail terisi otomatis memang praktis. Tapi itu butuh internet dan basis data makanan online yang sangat besar, dan apa yang kamu makan berakhir di server orang lain. Data itu menunjukkan kapan kamu makan, apa yang kamu makan, dan bagaimana kamu merawat tubuhmu, dan bisa dipakai untuk iklan atau diberikan ke perusahaan besar. Karena itu tidak ada pemindai, dan tidak akan pernah ada.';

  @override
  String get nutritionAboutLocalTitle => 'Semuanya di ponselmu';

  @override
  String get nutritionAboutLocal =>
      'Hundreds of foods come inside the app, many with photos. You can add your own and change their values. What you log stays on your phone and in your own backups.';

  @override
  String get nutritionAboutBetaTitle => 'Masih beta';

  @override
  String get nutritionAboutIdeasTitle => 'Ideas and suggestions';

  @override
  String get nutritionAboutBeta =>
      'Kalau ada yang kurang, usulkan di GitHub. Hanya saja bukan pemindaian atau basis data makanan yang lebih besar: selain soal privasimu, itu akan membuat aplikasi jauh lebih berat. Tidak butuh Nutrisi? Matikan di Pengaturan dan datamu tetap ada.';

  @override
  String get nutritionAboutSuggest => 'Usulkan ide';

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
  String get nutritionAboutOk => 'Mengerti';

  @override
  String get planShare => 'Bagikan';

  @override
  String get planImport => 'Impor rencana';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n rencana diimpor');
    return '$_temp0';
  }

  @override
  String get planImportNone => 'File itu tidak berisi rencana makan.';

  @override
  String get planMoveUp => 'Pindah ke atas';

  @override
  String get planMoveDown => 'Pindah ke bawah';

  @override
  String get cutoutEdit => 'Rapikan potongan';

  @override
  String get cutoutEditHint =>
      'Seret untuk menghapus atau mengembalikan. Ketuk satu area untuk membuang atau mengembalikannya utuh. Cubit untuk memperbesar.';

  @override
  String get cutoutErase => 'Hapus';

  @override
  String get cutoutRestore => 'Kembalikan';

  @override
  String get cutoutReset => 'Kembali ke otomatis';

  @override
  String get cutoutByHand => 'Potong manual';

  @override
  String notifSuppTitleFor(String names) {
    return 'Waktunya minum: $names';
  }

  @override
  String get notifSuppTap => 'Centang di StrideLift setelah kamu meminumnya.';

  @override
  String get suppNoneToday => 'Tidak ada yang perlu diminum hari ini.';

  @override
  String get suppOtherDays => 'Hari lain';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Setiap $n hari', one: 'Setiap hari');
    return '$_temp0';
  }

  @override
  String get suppDaily => 'Setiap hari';

  @override
  String suppFromDate(String date) {
    return 'mulai $date';
  }

  @override
  String suppUntilDate(String date) {
    return 'sampai $date';
  }

  @override
  String get suppSomeDays => 'Beberapa hari';

  @override
  String get suppEveryShort => 'Setiap X hari';

  @override
  String get suppWhen => 'Kapan';

  @override
  String get suppEveryLead => 'Setiap';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'hari');
    return '$_temp0';
  }

  @override
  String get suppStarts => 'Mulai';

  @override
  String get suppEnds => 'Berakhir';

  @override
  String get suppTomorrow => 'Besok';

  @override
  String get suppPickDate => 'Pilih tanggal';

  @override
  String get suppNever => 'Tidak pernah';

  @override
  String get suppOneWeek => 'Dalam 1 minggu';

  @override
  String get suppOneMonth => 'Dalam 1 bulan';

  @override
  String get planPickHint => 'Pilih rencana untuk hari ini, atau buat yang baru.';

  @override
  String planSetForDay(String day) {
    return 'Rencana diatur untuk $day';
  }

  @override
  String get planSaved => 'Rencana disimpan';

  @override
  String get planDiscardTitle => 'Buang perubahan?';

  @override
  String get planDiscardBody => 'Yang kamu ubah tidak akan disimpan.';

  @override
  String get planDiscard => 'Buang';

  @override
  String get planEdit => 'Edit rencana';

  @override
  String get planNameHint => 'Nama rencana';

  @override
  String get planDaysQuestion => 'Hari apa saja?';

  @override
  String get planDaysHint =>
      'Di hari-hari itu, rencana muncul di Nutrisi supaya bisa kamu catat dengan satu ketukan.';

  @override
  String get planDaysNone => 'Pilih setidaknya satu hari, kalau tidak rencananya tidak muncul di mana pun.';

  @override
  String get planNothingToLog => 'Waktu makan itu sudah dicatat';

  @override
  String get planSave => 'Simpan rencana';

  @override
  String get planToday => 'Rencana hari ini';

  @override
  String get planLogRest => 'Catat sisanya';

  @override
  String get dishNew => 'Buat hidanganku';

  @override
  String get dishNewHint => 'Pilih bahan dan jumlahnya, simpan, lalu catat dengan satu ketukan.';

  @override
  String get dishEdit => 'Edit hidangan';

  @override
  String get dishNameHint => 'Mis. Lentil buatan ibu';

  @override
  String get dishIngredients => 'Bahan';

  @override
  String get dishEmptyHint => 'Tambahkan isinya dengan jumlah yang biasa kamu makan.';

  @override
  String get dishSave => 'Simpan hidangan';

  @override
  String get dishNeedsName => 'Beri nama';

  @override
  String get dishNeedsItems => 'Tambahkan setidaknya satu bahan';

  @override
  String get suppHistory => '14 hari terakhir';

  @override
  String suppTakenOf(int n, int total) {
    return '$n dari $total diminum';
  }

  @override
  String get suppNoReminder => 'Tanpa pengingat';

  @override
  String get suppMarkTaken => 'Tandai sudah diminum';

  @override
  String get suppUnmark => 'Hapus tanda';

  @override
  String get suppEdit => 'Edit';

  @override
  String get mealMoveTo => 'Pindahkan ke';

  @override
  String get mealClear => 'Kosongkan waktu makan';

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
  String get mealCleared => 'Waktu makan dikosongkan';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count makanan dipindahkan');
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => 'Ulangi seharian';

  @override
  String createFoodNamed(String name) {
    return 'Buat “$name”';
  }

  @override
  String get entryDay => 'Hari';

  @override
  String get movedToDay => 'Dipindahkan';

  @override
  String get favFoodsHint => 'Ketuk ☆ pada makanan';

  @override
  String get favFoodsEmpty =>
      'Ketuk bintang pada makanan mana pun untuk menyimpannya di sini, tinggal satu ketukan.';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count menu');
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty => 'Simpan menu dari menu ••• miliknya, atau susun hidanganmu sendiri.';

  @override
  String get sugarLimitLabel => 'Batas gula';

  @override
  String get sodiumLimitLabel => 'Batas natrium';

  @override
  String get waterOptions => 'Opsi air';

  @override
  String get waterNone => 'Belum ada air yang dicatat.';

  @override
  String get waterDailyGoal => 'Air harian';

  @override
  String get trackersScreen => 'Layar';

  @override
  String get vesselMotion => 'Air bergerak dan shaker';

  @override
  String get vesselMotionHint =>
      'Matikan jika layar terasa lambat: gelas tetap terisi, hanya berhenti bergerak.';

  @override
  String get planFixedWeek => 'Minggu tetap';

  @override
  String get planRotation => 'Rotasi';

  @override
  String get rotationTitle => 'ROTASI';

  @override
  String get rotationHint => 'Berikutnya adalah yang mengikuti latihan terakhirmu, apa pun harinya.';

  @override
  String get rotationEmpty => 'Tambahkan rutinitasmu sesuai urutan kamu melakukannya: A, B, C…';

  @override
  String rotationProgress(int done, int total) {
    return '$done dari $total selesai di putaran ini';
  }

  @override
  String get rotationNext => 'Berikutnya';

  @override
  String get rotationAdd => 'Tambah rutinitas';

  @override
  String get rotationPickHint => 'Urutannya sesuai urutan kamu mengetuknya.';

  @override
  String get rotationSkip => 'Lompat ke berikutnya';

  @override
  String get rotationRestart => 'Mulai putaran baru';

  @override
  String get rotationMakeNext => 'Jadikan berikutnya';

  @override
  String get rotationRemove => 'Hapus dari rotasi';

  @override
  String rotationPlace(int n, int total) {
    return '$n dari $total di rotasi';
  }

  @override
  String get moveToDay => 'Pindahkan ke hari lain';

  @override
  String get moveToDayHint => 'Hanya kali ini; rencana mingguanmu tetap sama.';

  @override
  String get movedToast => 'Latihan dipindahkan';

  @override
  String get backToPlan => 'Kembali ke rencana mingguan';

  @override
  String get tomorrow => 'Besok';

  @override
  String get untrainedTab => 'Belum dilatih';

  @override
  String get untrainedRecent => 'Baru-baru ini';

  @override
  String get untrainedLong => 'Sudah lama';

  @override
  String untrainedWaiting(String list) {
    return 'Paling lama menunggu: $list';
  }

  @override
  String get untrainedAllRecent => 'Setiap otot sudah dilatih minggu ini. Mantap.';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hari lalu',
      one: 'Dilatih kemarin',
      zero: 'Dilatih hari ini',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => 'Belum pernah dilatih';

  @override
  String get layoutSetting => 'Tata letak latihan';

  @override
  String get layoutCards => 'Kartu';

  @override
  String get layoutList => 'Daftar';

  @override
  String get layoutHint =>
      'Kartu menampilkan satu gerakan sekaligus. Daftar menampilkan seluruh latihan dalam satu layar, set demi set.';

  @override
  String get layoutRowHint => 'Satu gerakan sekaligus, atau seluruh latihan sebagai daftar';

  @override
  String get previousCol => 'SEBELUMNYA';

  @override
  String get usePrevious => 'Pakai angka terakhir kali';

  @override
  String get skipShort => 'Lewati';

  @override
  String get moveUp => 'Pindah ke atas';

  @override
  String get moveDown => 'Pindah ke bawah';

  @override
  String get widgetNutritionOff => 'Nyalakan Nutrisi di Pengaturan › Beta untuk memakai widget ini.';

  @override
  String get widgetNutritionOffHome => 'Turn on Nutrition in Settings › Home to use this widget.';

  @override
  String get widgetPickShake => 'Pilih shake-mu';

  @override
  String get heatRangeSetting => 'Kalender aktivitas';

  @override
  String get heatRangeWeeks => '12 minggu';

  @override
  String get heatRangeYear => '12 bulan';

  @override
  String get heatRangeHint =>
      '12 bulan menampilkan setahun penuh. Geser ke samping untuk mundur, sampai ke latihan pertamamu.';

  @override
  String get pdfPlan => 'Rencana sebagai PDF';

  @override
  String get pdfPlanHint => 'Lembar rapi berisi minggumu dan setiap rutinitas, siap dicetak atau dikirim.';

  @override
  String get pdfExport => 'Ekspor sebagai PDF';

  @override
  String get pdfFooter => 'Free and open source';

  @override
  String get shakeTag => 'Ini shake';

  @override
  String get shakeTagHint => 'Muncul di Shake-mu';

  @override
  String get shakeNone => 'Tandai shake-mu dan hanya itu yang muncul di sini.';

  @override
  String get shakeMarkLabel => 'TANDAI SEBAGAI SHAKE';

  @override
  String get shakeNew => 'Shake baru';

  @override
  String get shakeUntag => 'Bukan shake';

  @override
  String get pdfKicker => 'RENCANA LATIHAN';

  @override
  String get pdfStatDays => 'HARI / MINGGU';

  @override
  String get pdfStatMinutes => 'MENIT / LATIHAN';

  @override
  String pdfMinutes(int n) {
    return '≈ $n menit';
  }

  @override
  String get workoutNotesTitle => 'Catatan gerakan';

  @override
  String get workoutNoteEvery => 'Setiap kali';

  @override
  String get workoutNoteNext => 'Lain kali';

  @override
  String get workoutNoteEveryHint =>
      'Muncul setiap kali kamu melakukan gerakan ini. Cocok untuk pengaturan kursi atau katrol.';

  @override
  String get workoutNoteNextHint => 'Hanya muncul lain kali, lalu hilang.';

  @override
  String workoutNoteFromLast(String date) {
    return 'Dari terakhir kali · $date';
  }

  @override
  String get workoutNoteHint => 'Kursi di lubang 2, katrol di 19…';

  @override
  String get notePinWorkout => 'Tampilkan saat latihan';

  @override
  String get assistedSetting => 'Mesin bantuan';

  @override
  String get assistedSettingHint =>
      'Bebannya membantumu, jadi makin sedikit makin baik: rekor dan saranmu turun.';

  @override
  String get assistedRecordHint => 'Bantuan paling sedikit';

  @override
  String get trainAgainLabel => 'Belum latihan? Ingatkan lagi';

  @override
  String get trainAgainOff => 'Tidak';

  @override
  String trainAgainAfter(int n) {
    return '+$n j';
  }

  @override
  String get trainAgainHint => 'Hanya sekali, dan hanya jika kamu belum mencatat latihan hari itu.';

  @override
  String get notifTrainAgainBody => 'Masih ada waktu untuk latihan hari ini.';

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
    return 'lebih ringan: $n latihan berturut-turut tanpa semua repetisi';
  }

  @override
  String get historyTitle => 'Riwayat';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n LATIHAN');
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Tidak ada latihan bulan ini';

  @override
  String get historyEmptyHint => 'Geser ke samping atau pakai panah untuk melihat bulan lain.';

  @override
  String historyMore(int n) {
    return '+$n lagi';
  }

  @override
  String get stopwatch => 'Stopwatch';

  @override
  String get proteinSource => 'Sumber protein';

  @override
  String get proteinMixedShort => 'Campuran';

  @override
  String get kcalActive => 'aktif';

  @override
  String get kcalEstimated => 'perkiraan';

  @override
  String get kcalYours => 'nilaimu';

  @override
  String kcalTotalRest(String value) {
    return '$value total, termasuk yang terbakar saat istirahat';
  }

  @override
  String get inclineLabel => 'Kemiringan';

  @override
  String get kcalUseOwn => 'Pakai nilaiku';

  @override
  String get kcalBackToEstimate => 'Kembali ke perkiraan';

  @override
  String get kcalNeedsData => 'Tambahkan jarak dan waktu untuk memperkirakan kalori';

  @override
  String get kcalHowEstimated => 'Diperkirakan dari jarak, waktu, kemiringan, dan beratmu (rumus ACSM).';

  @override
  String get kcalOwnTitle => 'Kalori aktif';

  @override
  String get planMine => 'Rencanaku';

  @override
  String get planNew => 'Rencana baru';

  @override
  String get planSaveWeek => 'Simpan minggu ini';

  @override
  String get planSaveWeekHint => 'Simpan minggu saat ini sebagai rencana yang bisa kamu buka lagi';

  @override
  String get planEmptyWeek => 'Mulai minggu kosong';

  @override
  String get planEmptyWeekHint => 'Minggumu saat ini tetap tersimpan sebagai rencana';

  @override
  String get planName => 'Nama rencana';

  @override
  String get planRename => 'Ganti nama';

  @override
  String get planDelete => 'Hapus rencana';

  @override
  String get plansHint => 'Perubahan pada minggu disimpan di rencana yang dipilih';

  @override
  String get progression => 'Progresi';

  @override
  String get progManual => 'Manual';

  @override
  String get progManualHint => 'Tanpa saran: kamu memilih setiap beban.';

  @override
  String get progLinear => 'Linear';

  @override
  String get progLinearHint => 'Capai semua repetisi dan bebannya naik.';

  @override
  String get progDouble => 'Progresi ganda';

  @override
  String get progDoubleHint => 'Tambah repetisi sampai batas atas rentang, lalu tambah beban.';

  @override
  String get progVolume => 'Repetisi, set, dan beban';

  @override
  String get progVolumeHint => 'Repetisi sampai atas, lalu tambah satu set, lalu tambah beban.';

  @override
  String get progAmrap => 'Set terakhir habis-habisan';

  @override
  String get progAmrapHint =>
      'Set terakhir: sebanyak mungkin repetisi. Dua kali target, bebannya naik dua kali.';

  @override
  String get progStep => 'Lonjakan beban';

  @override
  String get progRange => 'Rentang repetisi';

  @override
  String get progSets => 'Set';

  @override
  String get progDeload => 'Lebih ringan setelah';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n gagal');
    return '$_temp0';
  }

  @override
  String get progDeloadPct => 'Ringankan sebesar';

  @override
  String get progApply => 'Isi latihan berikutnya';

  @override
  String get progApplyHint => 'Jika mati, hanya muncul sebagai saran.';

  @override
  String get nextMoreReps => 'beban sama, tambah satu repetisi';

  @override
  String get nextAddSet => 'tambah satu set';

  @override
  String get nextAmrap => 'set terakhir: sebanyak mungkin';

  @override
  String leftAfterKcal(String kcal) {
    return 'Kamu akan sisa $kcal';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return 'Kamu akan sisa $kcal dan $grams g protein';
  }

  @override
  String leftAfterOver(String kcal) {
    return '$kcal melebihi targetmu';
  }

  @override
  String perDayUnit(String unit) {
    return '$unit sehari';
  }

  @override
  String get byZone => 'Per area';

  @override
  String get importAlreadyHave =>
      'Kamu sudah punya rutinitas ini. Kamu bisa menambahkannya lagi sebagai salinan.';

  @override
  String get importAsCopy => 'Tambah sebagai salinan';

  @override
  String get routineExerciseNote => 'Catatan rutinitas';

  @override
  String get importRoutineNotes => 'Tambahkan catatan rutinitas yang belum ada';

  @override
  String get routineNotesAdded => 'Catatan rutinitas ditambahkan';

  @override
  String get importOwned => 'Sudah milikmu';

  @override
  String get setDuplicated => 'Set diduplikasi';

  @override
  String get setTypeCluster => 'Cluster';

  @override
  String get setTypeClusterInfo =>
      'Satu set dibagi menjadi blok kecil dengan jeda 15–30 detik. Catat total repetisinya.';

  @override
  String timesBodyweight(String value) {
    return '$value× berat badanmu';
  }

  @override
  String get archiveRoutine => 'Arsipkan rutinitas';

  @override
  String get routineArchived => 'Rutinitas diarsipkan';

  @override
  String get archivedRoutines => 'Diarsipkan';

  @override
  String get autoBackup => 'Cadangan otomatis';

  @override
  String get autoBackupHint =>
      'Menyimpan ZIP berisi semua datamu ke folder yang kamu pilih. Arahkan Nextcloud, Syncthing, atau aplikasi sinkronisasi apa pun ke folder itu agar ada salinan di luar ponselmu.';

  @override
  String get autoBackupFolder => 'Pilih folder';

  @override
  String get autoBackupNoFolder => 'Belum ada folder';

  @override
  String get autoBackupOff => 'Mati';

  @override
  String get autoBackupWorkout => 'Setelah setiap latihan';

  @override
  String get autoBackupDaily => 'Sekali sehari';

  @override
  String get autoBackupWeekly => 'Sekali seminggu';

  @override
  String get autoBackupOnLeave => 'Saat kamu keluar dari aplikasi';

  @override
  String get autoBackupKeep => 'Salinan yang disimpan';

  @override
  String get autoBackupNow => 'Cadangkan sekarang';

  @override
  String autoBackupLast(String when) {
    return 'Cadangan terakhir $when';
  }

  @override
  String get autoBackupNever => 'Belum ada cadangan';

  @override
  String get autoBackupLost => 'Cadangan terakhir tidak bisa disimpan. Pilih foldernya lagi.';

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
  String get autoBackupSaved => 'Cadangan disimpan';

  @override
  String get prepPortions => 'Porsi';

  @override
  String get rotationAddRest => 'Tambah hari istirahat';

  @override
  String get rotationRestHint => 'Lanjut sendiri keesokan harinya';

  @override
  String get rotationRestToday => 'Hari ini';

  @override
  String get rotationSkipRest => 'Lewati hari istirahat ini';

  @override
  String rotationRestUpNext(String name) {
    return 'Berikutnya: $name';
  }

  @override
  String get trainAnyway => 'Tetap latihan';

  @override
  String get healthTitle => 'Kesehatan';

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
  String get healthSetting => 'Data kesehatan';

  @override
  String get healthSettingHint => 'Data Health Connect di Progres';

  @override
  String get healthPickTitle => 'Data kesehatan';

  @override
  String get healthPickHint =>
      'Pick what to bring from Health Connect. Android asks once for each one. It\'s only read. It stays on your phone and in your own backups.';

  @override
  String get healthGroupHeart => 'Jantung';

  @override
  String get healthGroupVitals => 'Tanda vital';

  @override
  String get healthGroupActivity => 'Aktivitas';

  @override
  String get healthRestingHr => 'Detak jantung istirahat';

  @override
  String get healthHeartRate => 'Detak jantung rata-rata';

  @override
  String get healthHrv => 'Variabilitas detak jantung';

  @override
  String get healthSpo2 => 'Oksigen darah';

  @override
  String get healthRespiration => 'Laju napas';

  @override
  String get healthBloodPressure => 'Tekanan darah';

  @override
  String get healthTemperature => 'Suhu tubuh';

  @override
  String get healthSleep => 'Tidur';

  @override
  String get healthDistance => 'Jarak';

  @override
  String get healthFloors => 'Lantai dinaiki';

  @override
  String get healthElevation => 'Ketinggian didaki';

  @override
  String get healthActiveKcal => 'Kalori aktif';

  @override
  String get healthNoData => 'Belum ada data';

  @override
  String get healthReadFailed => 'Tidak bisa dibaca';

  @override
  String get healthAllow => 'Ketuk untuk mengizinkan';

  @override
  String get healthLast7 => '7 hari terakhir';

  @override
  String get healthAvg30 => 'Rata-rata 30 hari';

  @override
  String get healthLow => 'Terendah';

  @override
  String get healthHigh => 'Tertinggi';

  @override
  String get healthFrom => 'Dari Health Connect · 30 hari terakhir';

  @override
  String get healthBpm => 'bpm';

  @override
  String get healthBreaths => 'napas/mnt';

  @override
  String get weekTab => 'Minggu';

  @override
  String get muscleSetsList => 'Set per otot';

  @override
  String get fatTrans => 'Trans';

  @override
  String get fatTypesHint => 'Opsional. Biarkan kosong yang tidak tercantum di label.';

  @override
  String get sessionPhotos => 'Foto latihan';

  @override
  String get sessionPhotosAdd => 'Tambah foto';

  @override
  String get sessionPhotosHint => 'Juga disimpan di Foto-fotomu.';

  @override
  String get ladderTitle => 'Progresi';

  @override
  String get ladderHint =>
      'Urutkan langkah dari yang termudah ke tersulit. Saat kamu melakukan 3 set 8 repetisi dua sesi berturut-turut (5 untuk yang lambat), StrideLift menawarkan langkah berikutnya.';

  @override
  String get ladderBuiltIn =>
      'Dimulai dari progresi aplikasi. Tambah, hapus, atau ubah urutan langkah dan ini menjadi milik rutinitas ini.';

  @override
  String get ladderNone => 'Belum ada. Ketuk untuk membuatnya.';

  @override
  String ladderStep(int n, int total) {
    return 'Langkah $n dari $total';
  }

  @override
  String get ladderAdd => 'Tambah langkah';

  @override
  String get ladderInRoutine => 'Di rutinitas';

  @override
  String get ladderClear => 'Pakai progresi aplikasi';

  @override
  String get ladderPick => 'Pilih langkah';

  @override
  String get periodWeek => 'minggu ini';

  @override
  String get periodMonth => 'bulan ini';

  @override
  String get periodYear => 'tahun ini';

  @override
  String get periodAll => 'sepanjang waktu';

  @override
  String get settingsSearch => 'Cari pengaturan';

  @override
  String get settingsNoResults => 'Tidak ada pengaturan dengan nama itu';

  @override
  String get settingsGroupApp => 'Aplikasimu';

  @override
  String get settingsGroupHome => 'Beranda dan tambahan';

  @override
  String get settingsGroupData => 'Data dan bantuan';

  @override
  String get healthAllowAll => 'Nyalakan semua';

  @override
  String get healthSeeAll => 'Lihat semua';

  @override
  String get healthPinTitle => 'Di kartu';

  @override
  String get healthPinHint => 'Pilih hingga 3 untuk kartu Progres.';

  @override
  String get blurSetting => 'Efek blur';

  @override
  String get blurSettingHint => 'Matikan jika ponselmu terasa lambat';

  @override
  String get lowEndTitle => 'Memori ponselmu terbatas';

  @override
  String get lowEndBody =>
      'Mematikan blur membuat semuanya lebih lancar di ponsel ini. Kamu bisa menyalakannya lagi di Pengaturan → Umum.';

  @override
  String get lowEndOff => 'Matikan blur';

  @override
  String get lowEndKeep => 'Biarkan';

  @override
  String get momentsThisMonth => 'Bulan ini';

  @override
  String get momentsDays => 'Hari dengan foto';

  @override
  String get awardsPick => 'Pilih untuk profilmu';

  @override
  String get awardsPickHint => 'Ketuk yang ingin kamu tampilkan di profil';

  @override
  String get gymPassPicture => 'Simpan gambar kodenya';

  @override
  String get gymPassPictureHint =>
      'Untuk kode yang tidak bisa dibaca aplikasi: fotomu ditampilkan dengan kecerahan penuh';

  @override
  String get gymPassPictureFormat => 'Foto';

  @override
  String get gymPassUsePicture => 'Simpan fotonya';

  @override
  String get gymPassChangePicture => 'Ganti fotonya';

  @override
  String get cropTitle => 'Potong kodenya';

  @override
  String get cropHint => 'Seret sudut-sudutnya agar hanya kode yang ada di dalam';

  @override
  String get rotatePhoto => 'Putar';

  @override
  String get cardioNoSets => 'Kardio tidak menambah set mingguanmu per otot';

  @override
  String get countsAsWater => 'Dihitung sebagai air';

  @override
  String get countsAsWaterHint => 'Untuk shake yang dibuat dengan air: mencatatnya juga menambah airmu';

  @override
  String get waterPerServing => 'Air per porsi';

  @override
  String get estOneRm => 'perk. 1RM';

  @override
  String get newInWorkout => 'Baru di latihan ini';

  @override
  String newInWorkoutHint(String routine) {
    return 'Tambahkan ke $routine dengan set yang baru kamu lakukan. Sisa rutinitas tetap seperti semula.';
  }

  @override
  String get addedToRoutine => 'Ditambahkan';

  @override
  String get addShort => 'Tambah';

  @override
  String get allTimeLifted => 'DIANGKAT';

  @override
  String get pctBodyweight => '% berat badan';

  @override
  String get ofBodyweight => 'dari berat badanmu';

  @override
  String get recoveryStateMid => 'Memulihkan';

  @override
  String get recoveryStateReady => 'Siap';

  @override
  String recoveringIn(String time) {
    return 'Pulih dalam $time';
  }

  @override
  String readyIn(String time) {
    return 'Siap dalam $time';
  }

  @override
  String get recoveryReadyNow => 'Siap dilatih lagi';

  @override
  String get restAfterThisSet => 'Istirahat setelah set ini';

  @override
  String restUsual(String time) {
    return 'Biasanya: $time';
  }

  @override
  String get restJustToday => 'Hanya untuk set ini, hari ini';

  @override
  String get restUseUsual => 'Kembali ke istirahat biasa';

  @override
  String get restChange => 'Ubah';

  @override
  String get noRestTimer => 'Tanpa timer';

  @override
  String get sessionMuscles => 'Otot di latihan ini';

  @override
  String get sessionMusclesHint =>
      'Pudar berarti belum, terang berarti sudah. Set per otot, otot sekunder dihitung setengah.';

  @override
  String get miniBodySetting => 'Peta tubuh kecil di rutinitas';

  @override
  String get miniBodySettingHint => 'Otot yang dilatih tiap rutinitas';

  @override
  String get balanceTitle => 'Keseimbangan kekuatan';

  @override
  String get balanceWhy => 'Cara kerjanya';

  @override
  String get balanceGood => 'Angkatan utamamu seimbang';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift tertinggal: sekitar $gap untuk mengejar';
  }

  @override
  String get balanceHint =>
      'Membandingkan perkiraan 1RM-mu dari 4 bulan terakhir dengan proporsi klasik: squat 100%, deadlift 120%, bench 75%, row 52%, overhead press 45%. Angkatan yang jauh di bawah yang lain biasanya titik lemah yang layak dilatih lebih.';

  @override
  String get balanceEven => 'Seimbang';

  @override
  String get balanceBehindShort => 'Tertinggal';

  @override
  String get balanceAheadShort => 'Unggul';

  @override
  String get holdProgress => 'Progres berdasarkan waktu';

  @override
  String get holdProgressHint => 'Menambah detik saat kamu menahan semua set';

  @override
  String holdProgressOn(int s) {
    return '+$s dtk setiap kali kamu menahan semua set';
  }

  @override
  String get paceTitle => 'Laju mingguan';

  @override
  String get paceOn => 'Sesuai laju';

  @override
  String get paceTooFast => 'Lebih cepat dari rentang yang kamu atur';

  @override
  String get paceTooSlow => 'Lebih lambat dari rentang yang kamu atur';

  @override
  String get paceWrongWay => 'Bergerak ke arah sebaliknya';

  @override
  String get paceDrifting => 'Berubah lebih banyak dari yang dibolehkan untuk menjaga';

  @override
  String get paceSetAim => 'Ketuk untuk mengatur tujuanmu';

  @override
  String get paceBasis =>
      'Tren timbanganmu 3 minggu terakhir, jadi satu makan malam asin tidak bisa mengelabuinya.';

  @override
  String get paceAimTitle => 'Apa tujuanmu?';

  @override
  String get paceAimHint => 'Kartu ini memberi tahu apakah laju mingguanmu sesuai';

  @override
  String get paceLose => 'Turun';

  @override
  String get paceHold => 'Jaga';

  @override
  String get paceGain => 'Naik';

  @override
  String get paceAuto => 'Otomatis';

  @override
  String get paceLoseRange => '0,5 sampai 1% berat badanmu per minggu';

  @override
  String get paceHoldRange => 'Dalam 0,25% per minggu';

  @override
  String get paceGainRange => '0,25 sampai 0,5% berat badanmu per minggu';

  @override
  String get paceAutoHint => 'Dari berat targetmu';

  @override
  String get weekShort => 'mgg';

  @override
  String get weightStack => 'Tumpukan beban';

  @override
  String get weightStackHint =>
      'Beban yang benar-benar ada di mesin ini. Tombol + dan −, progresi, dan deload hanya mendarat di sini.';

  @override
  String get weightStackOff => 'Mati: langkah beban normal';

  @override
  String get stackFrom => 'Dari';

  @override
  String get stackTo => 'Sampai';

  @override
  String get stackEvery => 'Setiap';

  @override
  String get stackFill => 'Isi tumpukan';

  @override
  String get stackTapToFix => 'Ketuk beban untuk memperbaiki yang janggal atau menghapusnya.';

  @override
  String get stackAddWeight => 'Tambah beban';

  @override
  String get stackEditWeight => 'Beban di pin';

  @override
  String get stackClear => 'Hapus tumpukan';

  @override
  String stackCount(int n) {
    return '$n beban';
  }

  @override
  String get healthLinksTitle => 'Dengan latihanmu';

  @override
  String get healthLinkHeart => 'Detak jantung dari jam tanganmu';

  @override
  String get healthLinkHeartHint =>
      'Detak jantung rata-rata dan puncak tiap latihan, dari jam tangan apa pun yang merekamnya';

  @override
  String get healthLinkWorkouts => 'Workouts from your watch';

  @override
  String get healthLinkWorkoutsHint =>
      'Runs, rides, swims and sports from the last 30 days. Never doubles one you logged here.';

  @override
  String get healthLinkWeight => 'Timbangan dari aplikasi lain';

  @override
  String get healthLinkWeightHint =>
      'Timbangan dari timbanganmu selama 30 hari terakhir. Tidak pernah menimpa yang kamu ketik.';

  @override
  String get healthLinkDenied => 'Health Connect tidak memberi izin';

  @override
  String get healthOpenSettings => 'Buka';

  @override
  String hrMaxShort(int bpm) {
    return 'maks $bpm';
  }

  @override
  String get setNote => 'Catatan untuk set ini';

  @override
  String get setNoteHint => 'Pegangan, nyeri, petunjuk yang berhasil…';

  @override
  String setNoteLast(String note) {
    return 'Terakhir kali: $note';
  }

  @override
  String get lastTimeNotes => 'Terakhir kali';

  @override
  String setNoteLine(int n, String note) {
    return 'Set $n · $note';
  }

  @override
  String get newMeasure => 'Ukuran baru';

  @override
  String get newMeasureHint => 'Apa pun yang ingin kamu pantau: pergelangan, denyut istirahat, air tubuh…';

  @override
  String get measureKindLength => 'Panjang';

  @override
  String get measureKindLengthHint => 'Dalam cm atau inci, seperti yang lain';

  @override
  String get measureKindOther => 'Lainnya';

  @override
  String get measureKindOtherHint => 'Dengan satuanmu sendiri';

  @override
  String get measureUnit => 'Satuan';

  @override
  String get measureUnitHint => 'mm, bpm, kg…';

  @override
  String get measureNameHint => 'Pergelangan, denyut istirahat…';

  @override
  String get measureRename => 'Ganti nama';

  @override
  String measureDeleteTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String get measureDeleteBody => 'Semua nilai yang kamu catat untuknya ikut terhapus.';

  @override
  String get measureDelete => 'Hapus ukuran ini';

  @override
  String get measureEvery => 'Ingatkan aku untuk mengukur';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Dalam $n hari',
      one: 'Besok',
      zero: 'Hari ini',
    );
    return '$_temp0';
  }

  @override
  String get measureDueNow => 'Waktunya mengukur';

  @override
  String get notifMeasureChannel => 'Ukuran tubuh';

  @override
  String get notifMeasureChannelWhy => 'Pengingat saat waktunya mengukur lagi.';

  @override
  String get notifMeasureTitle => 'Waktunya mengukur';

  @override
  String notifMeasureBody(int n) {
    return '$n hari sejak terakhir kali. Titik yang sama, waktu yang sama.';
  }

  @override
  String get healthLinkWrite => 'Simpan latihanmu';

  @override
  String get healthLinkWriteHint =>
      'Setiap latihan yang selesai dikirim ke Health Connect dengan waktu dan jenisnya, jadi aplikasi lain ikut menghitungnya. Juga mengirim 30 hari terakhir.';

  @override
  String get healthWorkoutTitle => 'Latihan';

  @override
  String get circuits => 'Sirkuit berwaktu';

  @override
  String get circuitsHint => 'Kerja dan istirahat mengikuti jam, putaran demi putaran';

  @override
  String get newCircuit => 'Sirkuit baru';

  @override
  String get editCircuit => 'Edit sirkuit';

  @override
  String get circuitDefaultName => 'Sirkuit';

  @override
  String get circuitNameHint => 'Nama, misalnya Penutup core';

  @override
  String get circuitRounds => 'Putaran';

  @override
  String get circuitRoundRest => 'Istirahat antarputaran';

  @override
  String get circuitWork => 'Kerja';

  @override
  String get circuitRest => 'Istirahat';

  @override
  String get circuitAdd => 'Tambah gerakan';

  @override
  String get circuitEmpty =>
      'Tambahkan gerakan sesuai urutan kamu melakukannya. Satu gerakan bisa muncul dua kali, misalnya side plank untuk tiap sisi.';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(steps, locale: localeName, other: '$steps gerakan');
    String _temp1 = intl.Intl.pluralLogic(rounds, locale: localeName, other: '$rounds putaran');
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => 'Mulai';

  @override
  String get circuitGetReady => 'Bersiap';

  @override
  String circuitRoundOf(int n, int total) {
    return 'Putaran $n dari $total';
  }

  @override
  String circuitNext(String name) {
    return 'Berikutnya: $name';
  }

  @override
  String get circuitFinishLine => 'Satu lagi, lalu selesai';

  @override
  String get circuitDone => 'Sirkuit selesai';

  @override
  String circuitDoneBody(String time) {
    return '$time · tersimpan di riwayatmu';
  }

  @override
  String get circuitStopTitle => 'Hentikan sirkuit?';

  @override
  String get circuitStopBody => 'Yang sudah kamu lakukan sejauh ini tersimpan di riwayatmu.';

  @override
  String get circuitStop => 'Hentikan';

  @override
  String get circuitKeepGoing => 'Lanjutkan';

  @override
  String circuitDeleteTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String get circuitDeleteBody => 'Latihan yang sudah kamu lakukan dengannya tetap ada di riwayatmu.';

  @override
  String get circuitPickExercise => 'Pilih gerakan';

  @override
  String get circuitNoSteps => 'Tambahkan setidaknya satu gerakan';

  @override
  String get circuitPrevious => 'Sebelumnya';

  @override
  String get circuitUpNext => 'Berikutnya';

  @override
  String get foodGroupNew => 'Kategori baru';

  @override
  String get foodGroupHint => 'Makanan siap saji, beku…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n makanan',
      zero: 'Belum ada makanan',
    );
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String get foodGroupDeleteBody => 'Makananmu tetap ada, hanya tanpa kategori ini.';

  @override
  String onbHello(String name) {
    return 'Hai, $name';
  }

  @override
  String get onbPlaceHero => 'gerakan yang bisa kamu lakukan';

  @override
  String get settingsRests => 'Istirahat';

  @override
  String get settingsDuring => 'Selama latihan';

  @override
  String get settingsLook => 'Tampilan';

  @override
  String get importCardTitle => 'Bawa latihanmu ke sini';

  @override
  String get importCardBody => 'Dari Hevy, Strong, FitNotes, dan lainnya';

  @override
  String get checkInTitle => 'Bagaimana kondisimu hari ini?';

  @override
  String get checkInSleep => 'Tidur';

  @override
  String get checkInEnergy => 'Energi';

  @override
  String get checkInSkip => 'Opsional';

  @override
  String get checkInLevel1 => 'Buruk sekali';

  @override
  String get checkInLevel2 => 'Kurang';

  @override
  String get checkInLevel3 => 'Lumayan';

  @override
  String get checkInLevel4 => 'Baik';

  @override
  String get checkInLevel5 => 'Sangat baik';

  @override
  String get checkInSetting => 'Tidur dan energi';

  @override
  String get checkInSettingHint => 'Ditanyakan saat kamu menyelesaikan latihan';

  @override
  String get readinessTitle => 'Tidur dan energi';

  @override
  String get readinessWaiting => 'Terus nilai latihanmu';

  @override
  String get readinessWaitingHint =>
      'Setelah beberapa hari baik dan buruk, kamu akan melihat pengaruhnya pada angkatanmu.';

  @override
  String readinessSleepLess(int n) {
    return 'Di hari kurang tidur kamu mengangkat $n% lebih sedikit';
  }

  @override
  String readinessSleepMore(int n) {
    return 'Lucunya: di hari kurang tidur kamu mengangkat $n% lebih banyak';
  }

  @override
  String get readinessSleepNone => 'Tidur hampir tidak mengubah angkatanmu';

  @override
  String readinessEnergyLess(int n) {
    return 'Di hari energi rendah kamu mengangkat $n% lebih sedikit';
  }

  @override
  String readinessEnergyMore(int n) {
    return 'Di hari energi rendah kamu tetap mengangkat $n% lebih banyak';
  }

  @override
  String get readinessEnergyNone => 'Energimu hampir tidak mengubah angkatanmu';

  @override
  String get readinessHint => 'Membandingkan setiap perkiraan 1RM dengan yang terbaik di 90 hari sebelumnya.';

  @override
  String get readinessLast30 => 'Rata-rata 30 hari terakhir';

  @override
  String get kindSport => 'Olahraga';

  @override
  String get clearWorkouts => 'Hapus latihannya saja';

  @override
  String get clearWorkoutsNone => 'Tidak ada latihan untuk dihapus';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Hapus $n latihan?');
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      'Riwayat, rekor, dan medalimu hilang. Rutinitas, gerakan, foto, ukuran tubuh, nutrisi, dan pengaturan tetap ada. Ekspor cadangan dulu kalau mungkin ingin mengembalikannya.';

  @override
  String get clearWorkoutsConfirm => 'Hapus latihan';

  @override
  String get clearWorkoutsDone => 'Latihan dihapus';

  @override
  String get reportTitle => 'Laporan';

  @override
  String get reportHint => 'Pilih tanggalnya dan bagikan sebagai PDF atau CSV';

  @override
  String get reportCustom => 'Lainnya';

  @override
  String get reportPickRange => 'Pilih tanggal';

  @override
  String get reportEmpty => 'Tidak ada yang dicatat di antara tanggal ini.';

  @override
  String get reportKicker => 'LAPORAN LATIHAN';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n hari');
    return '$_temp0';
  }

  @override
  String get reportWorkouts => 'LATIHAN';

  @override
  String get reportPerWeek => 'PER MINGGU';

  @override
  String get reportHours => 'JAM';

  @override
  String get reportVsPrev => 'Persentase dibandingkan dengan jumlah hari yang sama tepat sebelumnya.';

  @override
  String get reportRecords => 'Rekor baru';

  @override
  String get reportLifts => 'Gerakan';

  @override
  String get reportSessionsCol => 'HARI';

  @override
  String get reportBestCol => '1RM TERBAIK';

  @override
  String get reportChangeCol => 'PERUBAHAN';

  @override
  String get reportBestHint =>
      '1RM terbaik diperkirakan dari set-mu. Perubahan membandingkan hari pertama dan terakhir gerakan dalam laporan ini.';

  @override
  String get reportMuscles => 'Set per otot';

  @override
  String get reportBody => 'Tubuh dan pemulihan';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Nutrisi · rata-rata $n hari');
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n rekor baru');
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n gerakan');
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return '$kcal dan $protein g protein sehari · $days hari tercatat';
  }

  @override
  String get reportSharePdf => 'Bagikan PDF';

  @override
  String get reportShareCsv => 'Ekspor CSV';

  @override
  String get reportChooseCsv => 'Pilih file CSV yang ingin dibagikan.';

  @override
  String get reportWeighIns => 'Penimbangan';

  @override
  String get reportSessionDetails => 'Detail sesi latihan';

  @override
  String get reportShareCsvBoth => 'Ekspor CSV (latihan dan nutrisi)';

  @override
  String fastMinutes(int n) {
    return '$n mnt';
  }

  @override
  String fastHours(int n) {
    return '$n j';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h j $m mnt';
  }

  @override
  String get fastTracker => 'Puasa intermiten';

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
    return 'Puasa $fast:$eat';
  }

  @override
  String get fastOptions => 'Opsi puasa';

  @override
  String get fastWindowOpen => 'Jendela makan terbuka';

  @override
  String get fastLeft => 'Sisa';

  @override
  String get fastDoneLabel => 'Target tercapai';

  @override
  String get fastIdle => 'Mulai setelah makan terakhirmu';

  @override
  String fastLast(String time) {
    return 'Puasa terakhir: $time';
  }

  @override
  String fastStreak(int n) {
    return '$n berturut-turut';
  }

  @override
  String fastReached(String time) {
    return '$time melewati targetmu';
  }

  @override
  String fastEndsAt(String time) {
    return 'Berakhir pukul $time';
  }

  @override
  String fastSince(String time) {
    return 'Sejak $time';
  }

  @override
  String get fastStartedAt => 'Kapan kamu mulai puasa?';

  @override
  String get fastStart => 'Mulai puasa';

  @override
  String fastFromMeal(String time) {
    return 'Sejak $time';
  }

  @override
  String get fastEnd => 'Akhiri puasa';

  @override
  String get fastCancel => 'Batalkan puasa ini';

  @override
  String get fastPlan => 'Rencana puasa';

  @override
  String get fastPlanHint => 'Jam puasa : jam makan';

  @override
  String get fastThisWeek => '7 hari terakhir';

  @override
  String get fastCount => 'Puasa';

  @override
  String get fastReachedCount => 'Tercapai';

  @override
  String get fastAverage => 'Rata-rata';

  @override
  String get fastHistory => 'Puasa terbaru';

  @override
  String get notifFastLiveChannel => 'Puasa berlangsung';

  @override
  String get notifFastLiveChannelWhy => 'Hitung mundur yang tenang selama kamu puasa.';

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
  String get notifFastChannel => 'Puasa';

  @override
  String get notifFastChannelWhy => 'Memberi tahu saat puasamu selesai.';

  @override
  String get notifFastLiveTitle => 'Puasa';

  @override
  String notifFastLiveBody(String time) {
    return 'Jendela makanmu terbuka pukul $time';
  }

  @override
  String get notifFastDoneTitle => 'Puasa selesai';

  @override
  String notifFastDoneBody(int n) {
    return '$n jam. Jendela makanmu terbuka.';
  }

  @override
  String get newExerciseHint => 'Hanya nama yang wajib. Sisanya membantu, tapi bisa kamu tambahkan nanti.';

  @override
  String get supportThanksTitle => 'Terima kasih sudah di sini 🤍';

  @override
  String get supportThanksBody =>
      'StrideLift gratis dan akan selalu begitu, tanpa iklan dan tanpa ada yang disembunyikan.\n\nKalau aplikasi ini membantumu latihan, mentraktirku kopi bikin hariku senang ☕\nKalau tidak bisa, tidak apa-apa: bintang di GitHub juga sangat berarti ⭐';

  @override
  String get perfSetting => 'Performa';

  @override
  String get perfSheetHint =>
      'Seberapa banyak StrideLift memakai ponselmu. Kamu bisa mengubah tiap bagian di bawah.';

  @override
  String get perfLite => 'Hemat';

  @override
  String get perfLiteHint => 'Tanpa blur dan gerakan lebih tenang. Untuk ponsel yang kewalahan.';

  @override
  String get perfBalanced => 'Seimbang';

  @override
  String get perfBalancedHint => 'Blur dan animasi tanpa menguras baterai.';

  @override
  String get perfMax => 'Maksimal';

  @override
  String perfMaxHint(int hz) {
    return 'Blur lebih halus dan layar $hz Hz. Untuk ponsel kelas atas.';
  }

  @override
  String get perfMaxHintNoHz => 'Blur lebih halus di mana-mana. Untuk ponsel kelas atas.';

  @override
  String get perfCustom => 'Kustom';

  @override
  String get perfTweak => 'Penyesuaian halus';

  @override
  String get perfFine => 'Blur halus';

  @override
  String get perfFineHint => 'Tepi lebih lembut dan latar lebih tajam di balik panel';

  @override
  String perfHz(int hz) {
    return 'Layar $hz Hz';
  }

  @override
  String get perfHzHint => 'Semua bergulir lebih mulus, dengan sedikit baterai lebih';

  @override
  String get lowEndLiteBody =>
      'Mode Hemat (tanpa blur, gerakan lebih tenang) akan lebih lancar di ponsel ini. Kamu bisa mengubahnya di Pengaturan → Umum → Performa.';

  @override
  String get lowEndLiteOn => 'Nyalakan Hemat';

  @override
  String get dayOffHint => 'Runtutan dan pengingatmu tidak mengusik hari ini';

  @override
  String get dayOffTrained => 'Aku latihan, hanya tidak mencatatnya';

  @override
  String get dayOffSick => 'Sakit';

  @override
  String get dayOffTravel => 'Bepergian';

  @override
  String get dayOffInjury => 'Cedera';

  @override
  String get dayOffRest => 'Istirahat';

  @override
  String get altsTitle => 'Cadangan';

  @override
  String get altsHint => 'Kalau mesinnya sedang dipakai';

  @override
  String altsPickHint(int count) {
    return 'Pilih hingga $count. Kalau mesinnya dipakai, tukar dengan satu ketukan.';
  }

  @override
  String get placeDumbbells => 'Dumbel';

  @override
  String get dumbbellsHint =>
      'Berat satu dumbel. Progresi dan tombol + dan − hanya akan mendarat di nilai ini di sini.';

  @override
  String get dumbbellOther => 'Berat lain';

  @override
  String get tuneTitle => 'Volume hari ini';

  @override
  String get tuneHint => 'Ceritakan rasanya tiap otot dan aku akan menyesuaikan set untuk lain kali.';

  @override
  String get tuneLess => 'Terlalu sedikit';

  @override
  String get tuneRight => 'Pas';

  @override
  String get tuneMore => 'Terlalu banyak';

  @override
  String tuneNext(String sets, String name) {
    return 'Lain kali: $sets untuk $name';
  }

  @override
  String get tuneSame => 'Tetap sama lain kali';

  @override
  String get tuneSetting => 'Sesuaikan set per otot';

  @override
  String get tuneSettingHint => 'Setelah rutinitas, nilai tiap otot dan set-nya menyesuaikan';

  @override
  String insightLoad(int pct) {
    return '$pct % lebih banyak set dari minggu biasamu. Perhatikan pemulihanmu.';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle: $days hari tidak dilatih.';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return 'Kamu lebih banyak mendorong daripada menarik: $a set lawan $b dalam empat minggu.';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return 'Kamu lebih banyak menarik daripada mendorong: $a set lawan $b dalam empat minggu.';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name: $pct % lebih kuat dari bulan lalu.';
  }

  @override
  String recapPull(String month) {
    return 'Terus tarik untuk melihat $month-mu';
  }

  @override
  String get recapRelease => 'Lepaskan';

  @override
  String recapHi(String name) {
    return 'Hai, $name';
  }

  @override
  String recapReady(String month) {
    return 'Mau lihat apa yang kamu lakukan di $month?';
  }

  @override
  String get recapGo => 'Ayo';

  @override
  String recapEmpty(String month) {
    return 'Belum ada latihan di $month. Latihan pertamamu membukanya.';
  }

  @override
  String get recapClose => 'Tutup';

  @override
  String get recapShare => 'Bagikan';

  @override
  String get recapWorkoutsKicker => 'Bulan ini kamu latihan';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'latihan');
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Dalam $n hari berbeda',
      one: 'Dalam satu hari',
    );
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => 'Waktu di bawah barbel';

  @override
  String recapLongest(String time, String date) {
    return 'Sesi terlama: $time, pada $date';
  }

  @override
  String get recapVolumeKicker => 'Kamu memindahkan';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Seperti mengangkat $count mobil',
      one: 'Seperti mengangkat sebuah mobil',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return 'Paling banyak: $name, $volume';
  }

  @override
  String get recapMuscleKicker => 'Otot bulan ini';

  @override
  String get recapRecordsKicker => 'Rekor baru';

  @override
  String recapNoRecords(int n) {
    return 'Tidak ada rekor kali ini, tapi $n set sudah masuk catatan.';
  }

  @override
  String get recapHabitKicker => 'Waktumu';

  @override
  String recapHabitStart(String time) {
    return 'Kamu biasanya mulai pukul $time';
  }

  @override
  String get recapShareKicker => 'Bulanmu, siap dibagikan';

  @override
  String get recapTickWorkouts => 'Latihan';

  @override
  String get recapTickTime => 'Waktu';

  @override
  String get recapTickVolume => 'Beban';

  @override
  String get recapTickRecords => 'Rekor';

  @override
  String recapAvg(int n) {
    return 'Rata-rata $n menit per latihan';
  }

  @override
  String get recapLiftKicker => 'Gerakan bulan ini';

  @override
  String get recapBest => 'Terbaik';

  @override
  String get recapTimes => 'Hari';

  @override
  String get recapDaysLabel => 'Hari';

  @override
  String get recapAvgLabel => 'Rata-rata';

  @override
  String recapCalendarLine(int workouts, int days) {
    return '$workouts latihan dalam $days hari';
  }

  @override
  String get recapFavLabel => 'Harimu';

  @override
  String get recapWatermark => 'catatan gym gratis';

  @override
  String get recapTickSteps => 'Langkah';

  @override
  String get recapTickFood => 'Makanan';

  @override
  String get recapCardioKicker => 'Kardio';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n latihan', one: 'satu latihan');
    return '$minutes menit dalam $_temp0';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n latihan kardio',
      one: 'Satu latihan kardio',
    );
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return 'Andalanmu: $name';
  }

  @override
  String get recapStepsKicker => 'Kamu berjalan';

  @override
  String get recapStepsWord => 'langkah';

  @override
  String recapStepsAvg(String value) {
    return 'rata-rata $value sehari';
  }

  @override
  String recapStepsBest(String value, String date) {
    return 'Hari terbaik: $value, $date';
  }

  @override
  String get recapFoodKicker => 'Di piringmu';

  @override
  String get recapLiftRest => 'Tepat di belakangnya';

  @override
  String recapSameAs(String month) {
    return 'Sama seperti di $month';
  }

  @override
  String recapMoreThan(String value, String month) {
    return '$value lebih banyak dari $month';
  }

  @override
  String recapLessThan(String value, String month) {
    return '$value lebih sedikit dari $month';
  }

  @override
  String get recapTickMedals => 'Medali';

  @override
  String get recapTickSleep => 'Tidur';

  @override
  String get recapMedalsKicker => 'Medali yang kamu raih';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Dan $n lagi', one: 'Dan satu lagi');
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => 'Kamu tidur';

  @override
  String get recapSleepAvg => 'rata-rata semalam';

  @override
  String recapSleepBest(String value, String date) {
    return 'Malam terbaik: $value, $date';
  }

  @override
  String get recapCardSummary => 'Ringkasan';

  @override
  String get recapCardCalendar => 'Kalender';

  @override
  String get recapCardLift => 'Gerakan';

  @override
  String get recapPeakKicker => 'Sesi terberatmu';

  @override
  String get recapTickPeak => 'Sesi';

  @override
  String get recapFreshKicker => 'Pertama kali bulan ini';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'gerakan baru');
    return '$_temp0';
  }

  @override
  String get recapTickFresh => 'Baru';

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
    return '$n hari berturut-turut, runtutan terpanjangmu';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n latihan');
    return 'Setahun lalu: $_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return 'Terlewat bulan ini: $muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return 'protein sehari · target $goal g';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Di piringmu $n hari',
      one: 'Di piringmu 1 hari',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => 'Protein · g/hari';

  @override
  String get recapFoodGoalDays => 'Target tercapai';

  @override
  String get recapFoodWaterLabel => 'Air/hari';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n hari');
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => 'Makananmu bulan ini';

  @override
  String get onbSpeedTitle => 'Biar lancar';

  @override
  String get onbSpeedWhy =>
      'Ponselmu sepertinya bekerja keras. Matikan ini dan semuanya akan lebih lancar: coba dan lihat pratinjaunya.';

  @override
  String get onbSpeedMotion => 'Animasi';

  @override
  String get onbSpeedBlurHint => 'Kaca buram di balik panel dan bilah';

  @override
  String get onbSpeedMotionHint => 'Layar dan panel yang bergeser masuk';

  @override
  String get onbSpeedLater => 'Kamu bisa mengubahnya kapan saja di Pengaturan › Umum › Performa.';

  @override
  String get notifSoundSetting => 'Suara notifikasi';

  @override
  String get notifSoundRowHint => 'Suara tiap jenis pengingat';

  @override
  String get notifSoundHint =>
      'Pilih suara untuk tiap jenis pengingat. Dari ponsel membuka suara ponselmu, dan di kebanyakan ponsel kamu bisa menambahkan lagumu sendiri di sana.';

  @override
  String get notifSoundTrain => 'Latihan';

  @override
  String get notifSoundFood => 'Makanan, suplemen, dan puasa';

  @override
  String get notifSoundFoodOnly => 'Food';

  @override
  String get notifSoundOther => 'Foto dan ukuran tubuh';

  @override
  String get notifSoundNormal => 'Normal';

  @override
  String get notifSoundPhone => 'Dari ponsel';

  @override
  String get notifSoundSilent => 'Senyap';

  @override
  String get notifSoundPhoneHint => 'Ketuk salah satu untuk mendengarnya. Langsung tersimpan.';

  @override
  String get notifSoundMore => 'File lain…';

  @override
  String get notifSoundChange => 'Ubah';

  @override
  String get workoutNoteAdd => 'Catatan tersemat: kursi, pegangan, mesin…';

  @override
  String get autoProgressSetting => 'Progresi otomatis';

  @override
  String get autoProgressRowHint => 'Yang disarankan untuk lain kali';

  @override
  String get autoProgressOff => 'Mati';

  @override
  String get autoProgressWeight => 'Tambah beban';

  @override
  String get autoProgressReps => 'Tambah repetisi';

  @override
  String get autoProgressHint =>
      'Saat kamu memulai latihan, StrideLift mengisi langkah berikutnya untuk tiap gerakan. Dengan Tambah repetisi kamu menambah satu repetisi per set sampai 12, lalu beban naik dan kamu mulai lagi dari 8. Kamu tetap bisa menyesuaikan tiap gerakan di halamannya.';

  @override
  String get noteFolders => 'Folder';

  @override
  String get noteFolderNew => 'Folder baru';

  @override
  String get noteFolderEdit => 'Edit folder';

  @override
  String get noteFolderName => 'Nama folder';

  @override
  String get noteFolderLabel => 'Folder';

  @override
  String get noteFolderNone => 'Tanpa folder';

  @override
  String get noteFolderDelete => 'Hapus foldernya?';

  @override
  String get noteFolderDeleteBody => 'Catatan tetap disimpan: hanya keluar dari folder.';

  @override
  String get foodArchivedToast => 'Makanan diarsipkan';

  @override
  String get planArchivedToast => 'Rencana diarsipkan';

  @override
  String get suppArchivedToast => 'Suplemen diarsipkan';

  @override
  String get voiceSetting => 'Suara latihan';

  @override
  String get voiceSettingHint =>
      'Menyebutkan set berikutnya dan menghitung mundur akhir istirahat, dengan suara ponsel';

  @override
  String get voiceHello => 'Suara aktif';

  @override
  String voiceRest(String time) {
    return 'Istirahat $time.';
  }

  @override
  String voiceNext(String name, String load) {
    return 'Berikutnya: $name, $load.';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$reps repetisi dengan $weight';
  }

  @override
  String voiceReps(int reps) {
    return '$reps repetisi';
  }

  @override
  String get voiceGo => 'Ayo!';

  @override
  String get deloadSetting => 'Minggu deload';

  @override
  String get deloadOff => 'Tidak pernah';

  @override
  String deloadEvery(int weeks) {
    return 'Setiap $weeks minggu';
  }

  @override
  String get deloadHint =>
      'Setiap beberapa minggu, satu minggu lebih ringan untuk pulih: setengah set dan beban 10 % lebih ringan. Minggu itu tidak dihitung untuk progresi.';

  @override
  String get deloadRowHint => 'Minggu ringan setiap beberapa minggu';

  @override
  String get deloadNow => 'Minggu deload';

  @override
  String get deloadNowHint => 'Hari ini setengah set dan beban 10 % lebih ringan';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Dalam $weeks minggu',
      one: 'Minggu depan',
      zero: 'Minggu ini',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => 'Latihan seperti biasa';

  @override
  String get voiceSheetTitle => 'Cara kerja suara';

  @override
  String get voicePointRest =>
      'Saat kamu mencentang set, ia memberi tahu waktu istirahat dan apa berikutnya.';

  @override
  String get voicePointCount => 'Ia menghitung 3, 2, 1 di akhir istirahat dan memanggilmu kembali.';

  @override
  String get voicePointPhone => 'Memakai suara ponselmu dan diputar di atas musikmu.';

  @override
  String get voiceTry => 'Coba suaranya';

  @override
  String get voiceNoEngine => 'Ponselmu tidak punya mesin suara yang aktif.';

  @override
  String get voiceNoLang => 'Suara untuk bahasamu belum ada. Unduh di pengaturan suara ponselmu.';

  @override
  String get voiceOpenSettings => 'Pengaturan suara';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count menit');
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count detik');
    return '$_temp0';
  }

  @override
  String get voiceAnd => 'dan';

  @override
  String get repRecordsTitle => 'Beban terbaik per repetisi';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'kapsul');
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'tablet');
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'sendok takar');
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'tetes');
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'porsi');
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'IU';

  @override
  String get suppLeft => 'Sisa';

  @override
  String get suppLeftHint => 'Opsional';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Cukup untuk $n hari');
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n hari');
    return '$_temp0';
  }

  @override
  String get suppRanOut => 'Habis';

  @override
  String get lightSession => 'Sesi ringan';

  @override
  String get lightSessionHint =>
      'Disimpan di riwayat dan statistikmu, tapi tidak mengubah target berikutnya.';

  @override
  String get lightSessionNote => 'Tidak dihitung untuk progresi';

  @override
  String get lightSessionOff => 'Matikan';

  @override
  String get eachSideRepsHint =>
      'Catat repetisi kiri dan kanan secara terpisah. Progresi mengikuti sisi yang lebih lemah.';

  @override
  String get repsLeftCol => 'REP KI';

  @override
  String get repsRightCol => 'REP KA';

  @override
  String get repsLeftTitle => 'REPETISI KIRI';

  @override
  String get repsRightTitle => 'REPETISI KANAN';

  @override
  String sidesReps(int l, int r) {
    return 'Ki$l Ka$r';
  }

  @override
  String get progSchemeTitle => 'Progresi beban';

  @override
  String get groupMoveUp => 'Pindahkan grup ke atas';

  @override
  String get groupMoveDown => 'Pindahkan grup ke bawah';

  @override
  String get mealAiRow => 'Tanya AI';

  @override
  String get mealAiRowHint => 'Salin permintaan, tempel jawabannya';

  @override
  String get mealAiTitle => 'Menu dengan AI';

  @override
  String get mealAiSubtitle => 'Works with any chatbot. The app itself never contacts one.';

  @override
  String get mealAiStepAsk => 'Tanya';

  @override
  String get mealAiStepPaste => 'Tempel';

  @override
  String get mealAiWholeDay => 'Seharian';

  @override
  String get mealAiTarget => 'Target';

  @override
  String mealAiLeft(String kcal, int protein) {
    return 'Hari ini kamu masih punya $kcal dan $protein g protein';
  }

  @override
  String get mealAiStyle => 'Seleramu';

  @override
  String get mealAiTagProtein => 'Tinggi protein';

  @override
  String get mealAiTagVeggie => 'Vegetarian';

  @override
  String get mealAiTagVegan => 'Vegan';

  @override
  String get mealAiTagNoGluten => 'Bebas gluten';

  @override
  String get mealAiTagNoLactose => 'Bebas laktosa';

  @override
  String get mealAiTagQuick => 'Cepat';

  @override
  String get mealAiTagNoCook => 'Tanpa masak';

  @override
  String get mealAiTagCheap => 'Hemat';

  @override
  String get mealAiNotesHint => 'Di rumah ada… Aku tidak suka… alergi…';

  @override
  String get mealAiOptions => 'Pilihan';

  @override
  String get mealAiCopy => 'Salin permintaan';

  @override
  String get mealAiCopied => 'Permintaan disalin';

  @override
  String get mealAiCopiedHint => 'Tempel ke AI-mu dan kembali ke sini dengan jawabannya';

  @override
  String get mealAiShowText => 'Lihat permintaan';

  @override
  String get mealAiHideText => 'Sembunyikan permintaan';

  @override
  String get mealAiPasteHint => 'Tempel jawaban AI di sini';

  @override
  String get mealAiReview => 'Periksa jawaban';

  @override
  String get mealAiUnreadable => 'Aku tidak menemukan makanan apa pun di teks itu';

  @override
  String get mealAiUnreadableHint =>
      'Minta AI mengirim JSON-nya saja, dalam satu blok kode, dengan format permintaan.';

  @override
  String get mealAiCopyFix => 'Salin kalimat itu';

  @override
  String mealAiOption(int n) {
    return 'Pilihan $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return 'Tambah ke $meal';
  }

  @override
  String get mealAiAddDay => 'Tambah ke hari ini';

  @override
  String get mealAiAddPick => 'Tambah';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n makanan ditambahkan');
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => 'Simpan sebagai resep';

  @override
  String get mealAiSavePlan => 'Simpan sebagai rencana';

  @override
  String get mealAiRecipeSaved => 'Resep disimpan';

  @override
  String get mealAiPlanSaved => 'Rencana disimpan';

  @override
  String get mealAiFlagEstimated => 'Perkiraan AI';

  @override
  String get mealAiFlagAdjusted => 'Kalori disesuaikan dengan makro';

  @override
  String get mealAiFlagDoubtful => 'Angkanya tidak cocok, periksa';

  @override
  String get mealAiFlagNoValues => 'Tidak ada nilai gizi';

  @override
  String get mealAiFlagNoAmount => 'Jumlah tidak disebutkan';

  @override
  String get mealAiTruncated => 'Jawabannya sepertinya terpotong. Aku menyimpan makanan yang lengkap.';

  @override
  String get mealAiAmount => 'Jumlah';

  @override
  String mealAiTargetLine(String kcal) {
    return 'Target $kcal';
  }

  @override
  String get mealAiNothingChosen => 'Nyalakan setidaknya satu makanan';

  @override
  String get cholesterolLabel => 'Kolesterol';

  @override
  String get mealAiFlagMatched => 'Sama dengan makanan yang kamu simpan';

  @override
  String get mealAiNotSame => 'Tidak sama';

  @override
  String get homeOrderRow => 'Urutan bagian';

  @override
  String get homeOrderHint => 'Tahan dan seret untuk mengubah urutan Beranda.';

  @override
  String get homeOrderFolders => 'Pintasan';

  @override
  String get equipNew => 'Baru';

  @override
  String get equipNewTitle => 'Peralatan baru';

  @override
  String get equipNewHint => 'mis. Sabuk angkat beban';

  @override
  String get homeOrderWeekdays => 'Centang mingguan';

  @override
  String get repsMaxTitle => 'Repetisi hingga';

  @override
  String get repsRangeHint => 'Tekan lama repetisi untuk mengatur rentang seperti 8-12.';

  @override
  String get repsRangeClear => 'Hapus rentang';

  @override
  String get noteLinksLabel => 'TAUTAN';

  @override
  String get noteLinkAdd => 'Tambah tautan';

  @override
  String get noteLinkEdit => 'Edit tautan';

  @override
  String get noteLinkNameHint => 'Nama';

  @override
  String get noteLinkUrlHint => 'Alamat web';

  @override
  String get noteLinkInvalid => 'Alamat itu sepertinya tidak benar';

  @override
  String get changeRest => 'Istirahat antargerakan';

  @override
  String get changeRestHint => 'Setelah set terakhir, sebelum gerakan berikutnya';

  @override
  String get notifSuppTake => 'Sudah';

  @override
  String get sideRest => 'Istirahat antarsisi';

  @override
  String get sideRestHint => 'Gerakan per sisi: ✓ pertama menyelesaikan satu sisi';

  @override
  String get gfxCompat => 'Grafis kompatibel';

  @override
  String get gfxCompatHint =>
      'Untuk ponsel yang hurufnya tampak rusak. Blur tetap ada, beberapa efek jadi lebih sederhana';

  @override
  String get gfxRestartTitle => 'Mulai ulang StrideLift?';

  @override
  String get gfxRestartBody =>
      'Aplikasi ditutup dan dibuka lagi untuk mengubah cara menggambar layar. Tidak ada yang kamu simpan yang hilang.';

  @override
  String get gfxRestart => 'Mulai ulang';

  @override
  String get webSynced => 'Diperbarui dengan perubahan dari perangkat lain';

  @override
  String get webSyncedPhone => 'Perubahan dari ponselmu sudah masuk';

  @override
  String get webWelcomeBlurb => 'Semuanya tetap di servermu sendiri. Tanpa akun, tanpa cloud, tanpa bayar.';

  @override
  String get webOwnServer => 'Servermu, aturanmu';

  @override
  String get webOwnServerWhy =>
      'Tanpa akun dan tanpa cloud pihak ketiga. Datamu ada di tempat kamu menjalankannya.';

  @override
  String get webServerSaved => 'Tersimpan di servermu';

  @override
  String get webServerOffline => 'Tidak bisa menjangkau servermu';

  @override
  String get webServerLocal => 'Tersimpan di browser ini';

  @override
  String get webServerTitle => 'Servermu';

  @override
  String webPhoneLast(String date) {
    return 'Salinan terakhir dari ponselmu: $date';
  }

  @override
  String get webPhoneNone => 'Belum ada salinan dari ponselmu';

  @override
  String get webPhoneScan => 'Ambil dari ponsel';

  @override
  String get webPhoneExport => 'Kirim ke ponsel';

  @override
  String get webPhoneExportDone => 'Disimpan di folder bersama. Ponselmu mengambilnya saat sinkronisasi';

  @override
  String get webPhoneImported => 'Perubahan dari ponselmu sudah masuk';

  @override
  String get webPhoneNothing => 'Tidak ada yang baru dari ponselmu';

  @override
  String get webPhoneHow =>
      'Nyalakan cadangan otomatis di ponselmu ke folder yang kamu sinkronkan dengan Syncthing. Server dan ponsel saling mengambil perubahan dengan sendirinya, dan penggabungan tidak pernah menghapus apa pun.';

  @override
  String get webPhoneGuide => 'Cara mengaturnya';

  @override
  String get webSignOut => 'Keluar';

  @override
  String get wearSyncTitle => 'Ponsel';

  @override
  String get wearSyncNever => 'Belum disinkronkan';

  @override
  String wearSyncLast(String when) {
    return 'Disinkronkan $when';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n latihan menunggu dikirim ke ponsel',
      one: '1 latihan menunggu dikirim ke ponsel',
    );
    return '$_temp0';
  }

  @override
  String get wearSyncNow => 'Sinkronkan sekarang';

  @override
  String get wearSyncHow => 'Di ponsel, aktifkan Pengaturan › Jam Wear OS dan buka StrideLift di keduanya.';

  @override
  String get routinesOrder => 'Urutkan rutinitas';

  @override
  String get routinesOrderHint => 'Seret untuk mengubah urutannya.';

  @override
  String get webPhoneOff => 'Sinkronisasi ponsel mati di server ini';

  @override
  String get toolGroupBody => 'Tubuh';

  @override
  String get toolNameProtein => 'Protein';

  @override
  String get toolTitleProtein => 'Protein harian';

  @override
  String get toolDescProtein => 'Berapa protein sehari';

  @override
  String get toolHintProtein => 'Gram sehari, dibagi ke waktu makanmu';

  @override
  String get proteinGoalLabel => 'Target';

  @override
  String get proteinExplain =>
      'Berdasarkan rentang yang disepakati sebagian besar penelitian untuk orang yang berlatih: lebih banyak saat kamu menurunkan berat badan, untuk menjaga ototmu. Melebihinya aman, hanya menambah sedikit manfaat.';

  @override
  String protToolWhy(String g) {
    return '$g g for each kg of body weight, the same rule as My plan. More when you lose weight or train for muscle. Extra body fat counts only in part.';
  }

  @override
  String get bmiGrowing =>
      'The usual BMI groups are for adults from 18. Under 18, BMI is read by age and with a parent. A nurse or doctor can help you with it.';

  @override
  String get toolNameWater => 'Air';

  @override
  String get toolTitleWater => 'Air harian';

  @override
  String get toolDescWater => 'Berapa banyak minum sehari';

  @override
  String get toolHintWater => 'Liter sehari, termasuk dari makanan';

  @override
  String get waterTrainingLabel => 'Latihan per hari';

  @override
  String get waterExplain =>
      'Sekitar 35 ml per kilo berat badan, ditambah sedikit untuk tiap menit latihan. Minum lebih banyak saat cuaca panas.';

  @override
  String get autoBackupSync => 'Sinkronkan sekarang';

  @override
  String get autoBackupMerged => 'Perubahan dari perangkatmu yang lain sudah masuk';

  @override
  String get autoBackupShareHint =>
      'Share this folder with Syncthing and each device brings in what the others leave here.';

  @override
  String get autoBackupKeepSync => 'Keep devices in sync';

  @override
  String get autoBackupKeepSyncHint => 'Saves after each change and checks the folder every few minutes';

  @override
  String get webPhoneFolder => 'Folder bersama';

  @override
  String get webPhoneFolderHow =>
      'Dipilih saat memasang server. Untuk mengubahnya, atur GYMMANE_SYNC di file .env server lalu mulai ulang.';

  @override
  String get webPhoneOffHow =>
      'Untuk menyalakannya, hapus GYMMANE_SYNC=off dari file .env server lalu mulai ulang.';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ponsel tersinkron',
      zero: 'Belum ada ponsel yang tersinkron',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return 'Folder tidak bisa dibaca: $error';
  }

  @override
  String get duplicateExercise => 'Duplikat';

  @override
  String exerciseCopyName(String name) {
    return '$name (salinan)';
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
  String get keepCounting => 'Terus hitung';

  @override
  String get keepCountingHint => 'Berbunyi di waktumu dan terus jalan sampai kamu hentikan';

  @override
  String get holdOvertime => 'Waktu tambahan';

  @override
  String get pairSetting => 'Sepasang dumbel';

  @override
  String get pairSettingHint => 'Catat berat satu dumbel. Volume menghitung keduanya.';

  @override
  String get helpCommon => 'Pertanyaan umum';

  @override
  String get helpQuestions => 'Pertanyaan';

  @override
  String get helpNoResults => 'Tidak ada yang cocok. Coba kata lain';

  @override
  String get helpLbQ => 'Bisakah memakai lb untuk satu latihan saja?';

  @override
  String helpLbA(String option) {
    return 'Bisa. Saat latihan, buka menu ⋯ latihan itu dan pilih “$option”.';
  }

  @override
  String get helpSupersetQ => 'Bagaimana membuat superset?';

  @override
  String get helpSupersetA =>
      'Di editor rutinitas, ketuk tautan di antara dua latihan untuk menggabungkannya.';

  @override
  String get helpRangeQ => 'Bagaimana mengatur rentang repetisi seperti 8-12?';

  @override
  String get helpRangeA => 'Di editor rutinitas, tekan lama repetisinya.';

  @override
  String get helpRestQ => 'Bisakah tiap latihan punya waktu istirahat sendiri?';

  @override
  String helpRestA(String settings, String rest, String section) {
    return 'Bisa: buka latihan › $settings › $rest. Istirahat bawaanmu ada di Pengaturan › $section.';
  }

  @override
  String get helpSidesQ => 'Bagaimana mencatat kiri dan kanan terpisah?';

  @override
  String helpSidesA(String settings, String sides) {
    return 'Buka latihan › $settings › $sides.';
  }

  @override
  String get helpPairQ => 'Dumbel: catat satu atau keduanya?';

  @override
  String helpPairA(String pair) {
    return 'Satu. Aktifkan “$pair” di pengaturan latihan dan volume menghitung keduanya.';
  }

  @override
  String get helpKeepQ => 'Bisakah set berwaktu berjalan melewati waktunya?';

  @override
  String helpKeepA(String keep) {
    return 'Bisa: aktifkan “$keep” di pengaturan latihan. Berbunyi di waktumu dan terus menghitung sampai kamu hentikan.';
  }

  @override
  String get helpDayOffQ => 'Bagaimana menandai hari istirahat, sakit, atau bepergian?';

  @override
  String get helpDayOffA =>
      'Di Beranda, tekan lama hari itu di minggumu. Runtunan dan pengingat akan membiarkannya.';

  @override
  String get helpImportQ => 'Bisakah membawa latihanku dari Hevy, Strong, atau aplikasi lain?';

  @override
  String helpImportA(String section, String row) {
    return 'Bisa: Pengaturan › $section › $row. Juga membaca FitNotes, Fitbod, JEFIT, StrongLifts, Liftosaur, dan Lyfta.';
  }

  @override
  String get helpPhoneQ => 'Bagaimana memindahkan data ke ponsel baru?';

  @override
  String helpPhoneA(String section, String import) {
    return 'Ekspor salinan di Pengaturan › $section dan buka di ponsel baru dengan “$import”.';
  }

  @override
  String get helpSlowQ => 'Aplikasi terasa lambat di ponselku';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return 'Pengaturan › $section › $perf › $lite. Ini mematikan efek buram, bagian paling berat.';
  }

  @override
  String get helpStreakQ => 'Why did my streak break?';

  @override
  String helpStreakA(String section, String row) {
    return 'With a weekly plan, a planned day without a workout breaks it. Mark the day off with a long press on Home, or set Settings › $section › $row to weeks or your weekly goal.';
  }

  @override
  String get helpPlatesQ => 'Berapa piringan yang dipasang di barbel?';

  @override
  String helpPlatesA(String tool, String places) {
    return 'Pakai “$tool” di Alat. Piringan dan barbel gym-mu diatur di “$places”.';
  }

  @override
  String get helpRaceQ => 'Bagaimana membandingkan dengan latihan terakhirku?';

  @override
  String helpRaceA(String race) {
    return 'Saat latihan, ketuk pil di atas: “$race”.';
  }

  @override
  String get helpFastQ => 'Aku lupa mengakhiri puasaku';

  @override
  String helpFastA(String adjust) {
    return 'Akhiri lalu ketuk “$adjust” di pemberitahuan, atau ketuk puasa itu di lembar puasa untuk mengubah jamnya.';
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
  String get helpGo => 'Tunjukkan';

  @override
  String get helpHomeOrderQ => 'Bisakah mengubah urutan Beranda?';

  @override
  String helpHomeOrderA(String section, String row) {
    return 'Bisa: Pengaturan › $section › “$row”. Tahan dan seret bagiannya, atau matikan yang tidak kamu pakai.';
  }

  @override
  String get helpCustomQ => 'Bisakah membuat latihan sendiri?';

  @override
  String helpCustomA(String button) {
    return 'Bisa: di Latihan, ketuk “$button”. Kamu pilih nama, otot, dan alatnya, dan ia bekerja seperti yang lain.';
  }

  @override
  String get helpWarmupQ => 'Bisakah aplikasi menambahkan set pemanasan untukku?';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return 'Bisa: buka latihan › $settings › “$warm”. Untuk menghitungnya sendiri, pakai “$tool” di Alat.';
  }

  @override
  String get helpPassQ => 'Bisakah menyimpan kartu anggota gym di aplikasi?';

  @override
  String helpPassA(String row, String section) {
    return 'Bisa: “$row” di Pengaturan › $section. Menampilkan barcode atau kode QR untuk dipindai di pintu.';
  }

  @override
  String get helpStepsQ => 'Kenapa langkahku tidak muncul?';

  @override
  String helpStepsA(String row, String section) {
    return 'Langkah dibaca dari Health Connect, yang ada di Android 14 ke atas. Di ponsel lebih lama tidak tersedia. Jika kamu punya, aktifkan “$row” di Pengaturan › $section.';
  }

  @override
  String get helpNfcQ => 'Bisakah mulai latihan dengan menempelkan ponsel?';

  @override
  String helpNfcA(String row, String section) {
    return 'Bisa, dengan stiker NFC: “$row” di Pengaturan › $section. Tempel di gym dan menempelkan ponsel membuka latihan hari ini.';
  }

  @override
  String get helpCleanQ => 'Bagaimana membuat layar Nutrisi lebih bersih?';

  @override
  String helpCleanA(String button) {
    return 'Di Nutrisi, ketuk tombol penggeser di atas (“$button”) dan matikan yang tidak kamu lacak.';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return 'Juga melatih $muscles';
  }

  @override
  String get wearSyncAllow => 'Izinkan Bluetooth';

  @override
  String get wearSyncSearching => 'Mencari ponsel…';

  @override
  String get wearSyncNotFound => 'Ponsel tidak ditemukan';

  @override
  String get wearSyncBluetoothOff => 'Bluetooth mati';

  @override
  String get watchRow => 'Jam Wear OS';

  @override
  String get watchTitle => 'Jam Wear OS';

  @override
  String get watchSubtitle => 'Rutinitas di pergelangan, latihan kembali ke ponsel';

  @override
  String get watchPoint1 => 'Pasang StrideLift di jam';

  @override
  String get watchPoint1Body => 'Aplikasinya sama dengan di ponsel. Ketuk untuk melihat panduan pemasangan.';

  @override
  String get watchPoint2 => 'Buka StrideLift di keduanya';

  @override
  String get watchPoint2Body =>
      'Keduanya sinkron sendiri lewat Bluetooth yang sudah menghubungkan ponsel dan jam. Tanpa internet.';

  @override
  String get watchPoint3 => 'Latihan dengan jam';

  @override
  String get watchPoint3Body => 'Yang kamu lakukan di jam sampai ke ponsel saat keduanya terbuka lagi.';

  @override
  String get watchUse => 'Sinkronkan dengan jam';

  @override
  String get watchUseHint => 'Hanya jika kamu punya jam. Meminta izin Bluetooth';

  @override
  String get watchTurnOnBluetooth => 'Nyalakan Bluetooth';

  @override
  String get watchSyncNow => 'Sinkronkan sekarang';

  @override
  String get watchSearching => 'Mencari jam…';

  @override
  String get watchSearchingHint => 'Buka StrideLift di jam jika belum terbuka.';

  @override
  String get watchBluetoothOff => 'Bluetooth mati.';

  @override
  String get watchNotFound => 'Jam tidak ditemukan. Buka StrideLift di jam lalu coba lagi.';

  @override
  String get watchNever => 'Belum disinkronkan.';

  @override
  String watchLast(String when) {
    return 'Disinkronkan $when.';
  }

  @override
  String watchLastWith(String name, String when) {
    return 'Disinkronkan dengan $name $when.';
  }

  @override
  String get watchTip => 'Beta: belum diuji di semua jam. Jika gagal, beri tahu kami di GitHub.';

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
  String get qsRow => 'Ubin Setelan cepat';

  @override
  String get qsRowHint => 'Latihan hari ini atau kartu gym, dari panel atas';

  @override
  String get qsTitle => 'Ubin Setelan cepat';

  @override
  String get qsSubtitle =>
      'Tarik Setelan cepat ke bawah dan masuk dengan sekali ketuk, tanpa mencari aplikasinya';

  @override
  String get qsToday => 'Latihan hari ini';

  @override
  String get qsTodayHint => 'Seperti stiker NFC: membuka yang dijadwalkan hari ini';

  @override
  String get qsPass => 'Kartu gym';

  @override
  String qsPassHint(String name) {
    return 'Membuka $name agar bisa dipindai di pintu masuk';
  }

  @override
  String get qsPassNone => 'Tambahkan kartu gym dulu';

  @override
  String get qsRest => 'Hari istirahat';

  @override
  String get qsAdd => 'Tambah';

  @override
  String get qsAdded => 'Ditambahkan';

  @override
  String get qsManual =>
      'Tarik Setelan cepat ke bawah, ketuk pensil, lalu seret ubin StrideLift ke ubin milikmu.';

  @override
  String get qsPassUse => 'Buka dari Setelan cepat';

  @override
  String get qsPassUseHint => 'Ubin di Setelan cepat membuka kartu ini';

  @override
  String get measureAbdomen => 'Perut';

  @override
  String get bfNeckBelow => 'Leher (di bawah jakun)';

  @override
  String get bfAbdomen => 'Perut (setinggi pusar)';

  @override
  String get bfWaistNarrow => 'Pinggang (bagian tersempit)';

  @override
  String get bfHipWide => 'Pinggul (bagian terlebar)';

  @override
  String get measureBp => 'Tekanan darah';

  @override
  String get measureLeft => 'Kiri';

  @override
  String get measureRight => 'Kanan';

  @override
  String get measureLeftShort => 'Ki';

  @override
  String get measureRightShort => 'Ka';

  @override
  String get measureOneValue => 'Satu nilai';

  @override
  String get measureNoteHint => 'Catatan (opsional)';

  @override
  String get bpHigh => 'Sistolik';

  @override
  String get bpLow => 'Diastolik';

  @override
  String get bpPulse => 'Denyut';

  @override
  String get bpPulseAdd => '+ Denyut';

  @override
  String get autoHold => 'Sambungkan set berwaktu';

  @override
  String get autoHoldHint => 'Setelah istirahat, set berwaktu berikutnya mulai sendiri';

  @override
  String get recoveryTitle => 'Pemulihan';

  @override
  String get recoverySettingHint => 'Sauna, dingin, dan napas, terpisah dari latihan beban';

  @override
  String get recoveryKindSauna => 'Sauna';

  @override
  String get recoveryKindCold => 'Rendam dingin';

  @override
  String get recoveryKindContrast => 'Kontras';

  @override
  String get recoveryKindBreath => 'Napas';

  @override
  String get recoveryDescSauna => 'Waktu, panas, dan putaran';

  @override
  String get recoveryDescCold => 'Mandi es atau mandi air dingin';

  @override
  String get recoveryDescContrast => 'Panas dan dingin, putaran demi putaran';

  @override
  String get recoveryDescBreath => 'Dipandu, untuk memperlambat semuanya';

  @override
  String get recoveryThisWeek => 'Minggu ini';

  @override
  String get recoveryHeat => 'Panas';

  @override
  String get recoveryCold => 'Dingin';

  @override
  String get recoveryLog => 'Catat';

  @override
  String get recoveryRecent => 'Terbaru';

  @override
  String get recoveryEmpty =>
      'Belum ada. Catat sauna, rendam dingin, atau beberapa menit latihan napas: tetap terpisah dari latihanmu.';

  @override
  String get recoveryMinutes => 'Menit';

  @override
  String get recoveryTemp => 'Suhu';

  @override
  String get recoveryRounds => 'Putaran';

  @override
  String get recoveryAdd => 'Tambah';

  @override
  String get recoveryNoteHint => 'Bagaimana rasanya? (opsional)';

  @override
  String get recoveryTimer => 'Ukur waktu';

  @override
  String get recoveryTimerStop => 'Berhenti';

  @override
  String get recoveryDeleteTitle => 'Hapus catatan ini?';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n putaran', one: '1 putaran');
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return '$min mnt minggu ini';
  }

  @override
  String get breathIn => 'Tarik napas';

  @override
  String get breathHold => 'Tahan';

  @override
  String get breathOut => 'Buang napas';

  @override
  String get breathRest => 'Jeda';

  @override
  String get breathBox => 'Kotak';

  @override
  String get breathRelax => 'Rileks';

  @override
  String get breathEven => 'Seimbang';

  @override
  String get breathStart => 'Mulai';

  @override
  String get breathAgain => 'Lagi';

  @override
  String get breathDone => 'Selesai';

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
  String get recoveryGoal => 'Target';

  @override
  String get recoveryRest => 'Istirahat';

  @override
  String get recoveryStart => 'Mulai timer';

  @override
  String get recoveryJustLog => 'Catat tanpa timer';

  @override
  String get recoveryWhen => 'When';

  @override
  String get recoveryWhenHelp => 'When was the session?';

  @override
  String get recoveryErrFuture => 'That time hasn\'t come yet';

  @override
  String recoveryRoundOf(int n, int total) {
    return 'Putaran $n dari $total';
  }

  @override
  String get recoveryPause => 'Jeda';

  @override
  String get recoveryResume => 'Lanjutkan';

  @override
  String get recoveryNext => 'Berikutnya';

  @override
  String get recoveryFinish => 'Selesai';

  @override
  String get recoveryOvertime => 'Tambahan';

  @override
  String get recoveryFeel => 'Bagaimana rasanya?';

  @override
  String get recoveryFeelLow => 'Lebih buruk';

  @override
  String get recoveryFeelHigh => 'Lebih baik';

  @override
  String get recoveryGoalHeat => 'Target panas (menit per minggu)';

  @override
  String get recoveryGoalCold => 'Target dingin (menit per minggu)';

  @override
  String recoveryOfGoal(int min) {
    return 'dari $min mnt minggu ini';
  }

  @override
  String recoveryBestCold(String time) {
    return 'Dingin terlama: $time';
  }

  @override
  String recoveryBestHold(String time) {
    return 'Tahan terlama: $time';
  }

  @override
  String get recoveryMobility => 'Mobilitas dan peregangan';

  @override
  String get recoveryMobilityHint => 'Buka peregangan di pustaka';

  @override
  String get recoveryTipTitle => 'Sebelum mulai';

  @override
  String get recoveryTipBody =>
      'Minum air, keluar kalau pusing, dan jangan pernah melakukan dingin ekstrem sendirian. Kalau punya masalah jantung atau tekanan darah, tanya doktermu dulu.';

  @override
  String get recoveryMinor => 'Under 18? Talk with a parent and your doctor first, and never do this alone.';

  @override
  String get recoveryTipOk => 'Mengerti';

  @override
  String get breathRetention => 'Retensi';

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
    return '$breaths napas dalam, lalu buang napas dan tahan selama masih nyaman. $rounds putaran.';
  }

  @override
  String get breathRetentionSafe => 'Duduk atau berbaring, jangan pernah di air atau saat mengemudi.';

  @override
  String get breathFast => 'Napas dalam';

  @override
  String get breathHoldOut => 'Buang napas dan tahan';

  @override
  String get breathRelease => 'Bernapas';

  @override
  String get breathRecover => 'Tarik napas dan tahan';

  @override
  String get bodyLoadSetting => 'Hitung berat badanmu';

  @override
  String get bodyLoadSettingHint =>
      'Volume memakai berat badanmu hari itu ditambah beban tambahan (dikurangi bantuan pada yang dibantu). Rekor tetap memakai beban tambahan.';

  @override
  String get lengthUnitsLabel => 'Ukuran tubuh';

  @override
  String get workoutFullView => 'Tampilan penuh';

  @override
  String routineRepeatTag(int n, int total) {
    return 'Blok $n dari $total';
  }

  @override
  String get routineAddAgain => 'Tambah lagi';

  @override
  String get routineAddAgainHint => 'Lakukan lagi nanti di latihan ini, dengan set sendiri';

  @override
  String get routineAddedAgain => 'Ditambahkan lagi di akhir';

  @override
  String get routineAddedAgainHint => 'Seret ke tempat kamu melakukannya';

  @override
  String get restGlowSetting => 'Cahaya di akhir istirahat';

  @override
  String get restGlowHint =>
      'Tepi layar menyala saat istirahat selesai, jadi kamu sadar meski tidak mendengar bunyinya';

  @override
  String bodyweightRatio(String x) {
    return 'Perkiraan 1RM-mu $x× berat badanmu';
  }

  @override
  String get healthAddReading => 'Tambah pengukuran';

  @override
  String get healthFromYours => 'Dari Health Connect dan pengukuranmu sendiri · 30 hari terakhir';

  @override
  String get reportKindSummary => 'Ringkasan';

  @override
  String get reportKindSummaryHint => 'Periode sekilas: total, rekor, dan rata-rata';

  @override
  String get reportKindTraining => 'Latihan';

  @override
  String get reportKindTrainingHint => 'Untuk pelatihmu: tiap latihan dengan set, RPE, dan catatan';

  @override
  String get reportKindNutrition => 'Nutrisi';

  @override
  String get reportKindNutritionHint => 'Untuk ahli gizimu: target, total harian, dan tiap makanan';

  @override
  String get reportKindFull => 'Semua';

  @override
  String get reportKindFullHint => 'Latihan, nutrisi, tubuh, dan kesehatan, hari demi hari';

  @override
  String get reportKindFullNoFoodHint => 'Latihan, tubuh, dan kesehatan, hari demi hari';

  @override
  String get reportKickerTraining => 'LAPORAN LATIHAN RINCI';

  @override
  String get reportKickerNutrition => 'LAPORAN NUTRISI';

  @override
  String get reportKickerFull => 'LAPORAN LENGKAP';

  @override
  String get reportWorkoutLog => 'Catatan latihan';

  @override
  String get reportFoodLog => 'Catatan makanan';

  @override
  String get reportDayByDay => 'Hari demi hari';

  @override
  String get reportGoalsLabel => 'Target harian';

  @override
  String get reportGoalsRest => 'Target di hari istirahat';

  @override
  String get reportKcalOnTarget => 'Hari dalam 10 % dari target kalori';

  @override
  String get reportProteinMet => 'Hari mencapai target protein';

  @override
  String get reportDailyTotals => 'Total harian';

  @override
  String get reportDateCol => 'TANGGAL';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n pengukuran', one: '1 pengukuran');
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => 'Kesehatan · rata-rata harian';

  @override
  String get reportBodyHealth => 'Tubuh dan kesehatan';

  @override
  String get reportCopyMarkdown => 'Salin sebagai Markdown';

  @override
  String reportDetailCap(int n) {
    return 'Laporan rinci mencakup hingga $n hari, berakhir di hari terakhir yang kamu pilih.';
  }

  @override
  String get nutritionCopyDay => 'Salin hari ini';

  @override
  String get nutritionCopyFood => 'Makanan saja';

  @override
  String get nutritionCopyFoodHint => 'Makanan, bahan, kalori, dan makro';

  @override
  String get nutritionCopyAll => 'Sepanjang hari';

  @override
  String get nutritionCopyAllHint => 'Juga latihan, berat, dan data kesehatanmu';

  @override
  String get routineGroupHint =>
      'Grup adalah folder untuk mengurutkan rutinitasmu. Latihannya tetap di rutinitas.';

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
  String get trendFullView => 'Tampilan penuh';

  @override
  String get trendTop => 'Set terberat';

  @override
  String get trendTopAssisted => 'Bantuan paling sedikit';

  @override
  String get trendReps => 'Repetisi terbanyak';

  @override
  String get trendVolume => 'Volume';

  @override
  String get trendTotalReps => 'Total repetisi';

  @override
  String get trendSlope => 'Tren';

  @override
  String get trendFlat => 'Stabil';

  @override
  String trendUpMonth(String v) {
    return 'Naik sekitar $v per bulan';
  }

  @override
  String trendDownMonth(String v) {
    return 'Turun sekitar $v per bulan';
  }

  @override
  String trendUpWeek(String v) {
    return 'Naik sekitar $v per minggu';
  }

  @override
  String trendDownWeek(String v) {
    return 'Turun sekitar $v per minggu';
  }

  @override
  String get trendFlatLine => 'Stabil di periode ini';

  @override
  String trendPerMonth(String v) {
    return '$v/bln';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/mgg';
  }

  @override
  String get trendLineHint => 'Garis putus-putus adalah trenmu. Geser di grafik untuk melihat tiap hari.';

  @override
  String get trendNeedMore => 'Catat beberapa kali lagi di periode ini untuk melihat tren.';

  @override
  String get muscleGoalsHint =>
      'Berapa set berat yang kamu mau untuk tiap otot. Pilih level untuk semuanya, lalu atur otot satu per satu.';

  @override
  String get muscleGoalsAll => 'Semua otot';

  @override
  String get muscleLevelKeep => 'Pertahankan';

  @override
  String get muscleLevelLight => 'Ringan';

  @override
  String get muscleLevelStandard => 'Standar';

  @override
  String get muscleLevelHigh => 'Tinggi';

  @override
  String get muscleLevelMax => 'Sangat tinggi';

  @override
  String get muscleGoalsWeek => 'Per minggu';

  @override
  String get muscleGoalsMonth => 'Per bulan';

  @override
  String get muscleGoalOff => 'Tidak dilatih';

  @override
  String get muscleGoalReset => 'Sama seperti semua';

  @override
  String get muscleGoalsEdit => 'Target';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$done dari $goal';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$n dari $total otot sesuai target';
  }

  @override
  String get addMusclesWidget => 'Tambah widget set per otot';

  @override
  String get widgetHintMuscles => 'Set minggu ini untuk tiap otot, dalam daftar';

  @override
  String get bodyShareSetting => 'Porsi berat badan';

  @override
  String get bodyShareHint =>
      'Seberapa banyak beratmu yang kamu angkat. Push-up sekitar 65 %, pull-up dan squat 100 %.';

  @override
  String bodyShareCustom(int percent) {
    return 'Nilaimu sendiri · ketuk untuk kembali ke $percent %';
  }

  @override
  String get recoveryAdjust => 'Atur';

  @override
  String get recoverySpeedTitle => 'Pemulihanmu';

  @override
  String get recoverySpeedHint => 'Kalau peta bilang otot sudah siap tapi masih pegal, pilih Lambat.';

  @override
  String get recoverySpeedLabel => 'Seberapa cepat kamu pulih';

  @override
  String get recoverySpeedFast => 'Cepat';

  @override
  String get recoverySpeedNormal => 'Normal';

  @override
  String get recoverySpeedSlow => 'Lambat';

  @override
  String get recoveryHowItWorks =>
      'Menghitung tiap set dengan repetisinya, seberapa berat bagimu (dibanding rekormu di latihan itu), dan usaha yang kamu catat: set sampai gagal lebih melelahkan daripada set dengan 3 repetisi cadangan, dan sesi panjang butuh waktu lebih lama untuk pulih.';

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
  String get trendChange => 'Perubahan di periode ini';

  @override
  String get trendCount => 'Catatan';

  @override
  String get trendLow => 'Terendah';

  @override
  String get dayTapHint => 'Ketuk latihan atau waktu untuk memperbaikinya.';

  @override
  String get forgotEndTitle => 'Lupa mengakhiri?';

  @override
  String forgotEndBody(String time) {
    return 'Set terakhirmu pukul $time. Kalau kamu berhenti di situ, akhiri latihan pada jam itu agar durasinya benar.';
  }

  @override
  String forgotEndAction(String time) {
    return 'Akhiri pukul $time';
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
