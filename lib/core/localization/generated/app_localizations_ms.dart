// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get pathAlreadyClear =>
      'Laluan anak panah ini sudah lapang. Ketik anak panah lain.';

  @override
  String get winTitle => '🎉 Syabas!';

  @override
  String winBody(String level) {
    return 'Tahap $level selesai. Bersedia untuk pengembaraan seterusnya?';
  }

  @override
  String get noLivesTitle => 'Berehat sebentar 💜';

  @override
  String get noLivesBody =>
      'Nyawa anda telah habis. Mula semula secara percuma atau tonton iklan ganjaran untuk mendapat 3 nyawa.';

  @override
  String get restart => 'Mula semula';

  @override
  String get watchAd => 'Tonton iklan +3';

  @override
  String get tapTarget => 'Ketik anak panah sasaran pada papan';

  @override
  String get progressError => 'Tidak dapat memuatkan kemajuan';

  @override
  String get musicDetail => 'Muzik menu dan permainan';

  @override
  String get effectsDetail => 'Bunyi pergerakan anak panah dan sambutan';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nKemajuan dan kad bantuan disimpan pada peranti ini. Iklan, pembelian dan Play Games belum diaktifkan.';

  @override
  String get achievementFirst => 'Langkah pertama';

  @override
  String get achievementFirstDetail => 'Selesaikan 1 tahap';

  @override
  String get achievementWarmup => 'Pemanasan';

  @override
  String get achievementWarmupDetail => 'Selesaikan 25 tahap';

  @override
  String get achievementMaster => 'Pakar anak panah';

  @override
  String get achievementMasterDetail => 'Selesaikan 100 tahap';

  @override
  String get achievementPersistent => 'Pemain tabah';

  @override
  String get achievementPersistentDetail => 'Selesaikan 250 tahap';

  @override
  String get achievementFourHundred => 'Empat ratus';

  @override
  String get achievementFourHundredDetail => 'Selesaikan 400 tahap';

  @override
  String get achievementSixHundred => 'Enam ratus';

  @override
  String get achievementSixHundredDetail => 'Selesaikan 600 tahap';

  @override
  String get achievementMoves => 'Gerakan lancar';

  @override
  String get achievementMovesDetail =>
      'Lakukan 500 gerakan anak panah yang berjaya';

  @override
  String get achievementHints => 'Minda ingin tahu';

  @override
  String get achievementHintsDetail => 'Gunakan 10 petunjuk';

  @override
  String get allTiers => 'Semua';

  @override
  String get tier1 => 'Permulaan';

  @override
  String get tier2 => 'Mudah';

  @override
  String get tier3 => 'Sederhana';

  @override
  String get tier4 => 'Sukar';

  @override
  String get tier5 => 'Pakar';

  @override
  String get play => 'Jom bermain!';

  @override
  String get levels => 'Tahap';

  @override
  String get achievements => 'Pencapaian';

  @override
  String get settings => 'Tetapan';

  @override
  String get music => 'Muzik';

  @override
  String get effects => 'Kesan';

  @override
  String get theme => 'Paparan';

  @override
  String get language => 'Bahasa';

  @override
  String get system => 'Sistem';

  @override
  String get light => 'Cerah';

  @override
  String get dark => 'Gelap';

  @override
  String get subtitle => 'Satu sentuhan, pelbagai kemungkinan';

  @override
  String get instructions => 'Ketik anak panah yang laluannya lapang!';

  @override
  String get level => 'Tahap';

  @override
  String get remaining => 'ANAK PANAH BAKI';

  @override
  String get lives => 'NYAWA';

  @override
  String get hint => 'Petunjuk';

  @override
  String get eraser => 'Pemadam';

  @override
  String get clear => 'Buka Laluan';

  @override
  String get cancel => 'Batal';

  @override
  String get completed => 'tahap selesai';

  @override
  String get back => 'Kembali';

  @override
  String get soundSettings => 'Bunyi dan paparan';

  @override
  String get motion => 'Kurangkan gerakan';

  @override
  String get motionDetail => 'Pendekkan animasi';

  @override
  String levelCompleteTitle(String level) {
    return 'Tahap $level selesai';
  }

  @override
  String get nextLevel => 'Tahap seterusnya';

  @override
  String get playAgain => 'Main lagi';

  @override
  String get mainMenu => 'Menu utama';

  @override
  String get allLevelsComplete => 'Semua tahap selesai';

  @override
  String get breakableTutorial =>
      'Ketik batu retak dua kali untuk memecahkannya dan membuka laluan.';

  @override
  String get rotatingTutorial =>
      'Ketik anak panah berputar yang tersekat untuk membalikkan arahnya.';

  @override
  String get achievementStoneBreaker => 'Pemecah Batu';

  @override
  String get achievementArrowTurner => 'Pemutar Anak Panah';

  @override
  String get achievementCombo => 'Pakar Gabungan';

  @override
  String get claimReward => 'Tuntut';

  @override
  String get rewardClaimed => 'Dituntut';

  @override
  String get continueButton => 'Teruskan';

  @override
  String get howToPlay => 'How to play';

  @override
  String get ruleBasic =>
      'Tap an arrow with a clear path to send it off the board.';

  @override
  String get ruleFrozen => 'Tap once to thaw a frozen arrow.';

  @override
  String get ruleLinked =>
      'A chained arrow waits until its linked arrow is removed.';

  @override
  String get ruleKey => 'The key arrow unlocks the locked arrow when removed.';

  @override
  String get ruleLocked =>
      'A locked arrow cannot move until the key arrow is removed.';

  @override
  String get ruleStone => 'Solid stones never move; plan around them.';

  @override
  String get ruleBreakable =>
      'Tap a cracked stone twice to break it and open a path.';

  @override
  String get ruleRotate =>
      'A rotating arrow can reverse direction when blocked.';

  @override
  String get marketTitle => 'Kedai';

  @override
  String get marketInventory => 'Kad saya';

  @override
  String get marketEarn => 'Dapatkan kad';

  @override
  String get marketRefill =>
      'Kad diperoleh melalui pencapaian. Tiada isi semula automatik.';

  @override
  String get marketUnavailable => 'Pembelian dan iklan kad belum tersedia.';

  @override
  String get marketBuy => 'Beli';

  @override
  String get analyticsConsentTitle => 'Analitik penggunaan dan laporan ranap';

  @override
  String get analyticsConsentDetail =>
      'Kongsi dengan Firebase maklumat permulaan permainan, cubaan tahap, pembelian yang selesai, paparan iklan ganjaran, bahasa aplikasi, rantau peranti dan butiran ranap teknikal. OKIVA tidak menghantar nama, e-mel atau lokasi GPS anda. Anda boleh mengubah pilihan ini pada bila-bila masa.';
}
