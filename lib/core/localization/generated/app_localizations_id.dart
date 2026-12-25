// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get pathAlreadyClear =>
      'Jalur panah ini sudah kosong. Ketuk panah lain.';

  @override
  String get winTitle => '🎉 Hebat!';

  @override
  String winBody(String level) {
    return 'Level $level selesai. Siap untuk petualangan berikutnya?';
  }

  @override
  String get noLivesTitle => 'Istirahat sejenak 💜';

  @override
  String get noLivesBody =>
      'Nyawamu habis. Mulai ulang gratis atau tonton iklan berhadiah untuk mendapat 3 nyawa.';

  @override
  String get restart => 'Mulai ulang';

  @override
  String get watchAd => 'Tonton iklan +3';

  @override
  String get tapTarget => 'Ketuk panah tujuan di papan';

  @override
  String get progressError => 'Gagal memuat kemajuan';

  @override
  String get musicDetail => 'Musik menu dan permainan';

  @override
  String get effectsDetail => 'Suara gerakan panah dan perayaan';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nKemajuan dan kartu bantuan disimpan di perangkat ini. Iklan, pembelian, dan Play Games belum diaktifkan.';

  @override
  String get achievementFirst => 'Langkah pertama';

  @override
  String get achievementFirstDetail => 'Selesaikan 1 level';

  @override
  String get achievementWarmup => 'Pemanasan';

  @override
  String get achievementWarmupDetail => 'Selesaikan 25 level';

  @override
  String get achievementMaster => 'Ahli panah';

  @override
  String get achievementMasterDetail => 'Selesaikan 100 level';

  @override
  String get achievementPersistent => 'Pemain gigih';

  @override
  String get achievementPersistentDetail => 'Selesaikan 250 level';

  @override
  String get achievementFourHundred => 'Empat ratus';

  @override
  String get achievementFourHundredDetail => 'Selesaikan 400 level';

  @override
  String get achievementSixHundred => 'Enam ratus';

  @override
  String get achievementSixHundredDetail => 'Selesaikan 600 level';

  @override
  String get achievementMoves => 'Gerakan mulus';

  @override
  String get achievementMovesDetail =>
      'Lakukan 500 gerakan panah yang berhasil';

  @override
  String get achievementHints => 'Pikiran ingin tahu';

  @override
  String get achievementHintsDetail => 'Gunakan 10 petunjuk';

  @override
  String get allTiers => 'Semua';

  @override
  String get tier1 => 'Pemula';

  @override
  String get tier2 => 'Mudah';

  @override
  String get tier3 => 'Sedang';

  @override
  String get tier4 => 'Sulit';

  @override
  String get tier5 => 'Ahli';

  @override
  String get play => 'Ayo bermain!';

  @override
  String get levels => 'Level';

  @override
  String get achievements => 'Pencapaian';

  @override
  String get settings => 'Pengaturan';

  @override
  String get music => 'Musik';

  @override
  String get effects => 'Efek';

  @override
  String get theme => 'Tampilan';

  @override
  String get language => 'Bahasa';

  @override
  String get system => 'Sistem';

  @override
  String get light => 'Terang';

  @override
  String get dark => 'Gelap';

  @override
  String get subtitle => 'Satu sentuhan, banyak kemungkinan';

  @override
  String get instructions => 'Ketuk panah yang jalurnya kosong!';

  @override
  String get level => 'Level';

  @override
  String get remaining => 'PANAH TERSISA';

  @override
  String get lives => 'NYAWA';

  @override
  String get hint => 'Petunjuk';

  @override
  String get eraser => 'Penghapus';

  @override
  String get clear => 'Buka Jalur';

  @override
  String get cancel => 'Batal';

  @override
  String get completed => 'level selesai';

  @override
  String get back => 'Kembali';

  @override
  String get soundSettings => 'Suara dan tampilan';

  @override
  String get motion => 'Kurangi gerakan';

  @override
  String get motionDetail => 'Persingkat animasi';

  @override
  String levelCompleteTitle(String level) {
    return 'Level $level selesai';
  }

  @override
  String get nextLevel => 'Level berikutnya';

  @override
  String get playAgain => 'Main lagi';

  @override
  String get mainMenu => 'Menu utama';

  @override
  String get allLevelsComplete => 'Semua level selesai';

  @override
  String get breakableTutorial =>
      'Ketuk batu retak dua kali untuk menghancurkannya dan membuka jalan.';

  @override
  String get rotatingTutorial =>
      'Ketuk panah putar yang terhalang untuk membalik arahnya.';

  @override
  String get achievementStoneBreaker => 'Pemecah Batu';

  @override
  String get achievementArrowTurner => 'Pembalik Panah';

  @override
  String get achievementCombo => 'Ahli Kombinasi';

  @override
  String get claimReward => 'Klaim';

  @override
  String get rewardClaimed => 'Diklaim';

  @override
  String get continueButton => 'Lanjutkan';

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
  String get marketTitle => 'Toko';

  @override
  String get marketInventory => 'Kartu saya';

  @override
  String get marketEarn => 'Dapatkan kartu';

  @override
  String get marketRefill =>
      'Kartu diperoleh dari pencapaian. Tidak ada isi ulang otomatis.';

  @override
  String get marketUnavailable => 'Pembelian dan iklan kartu belum tersedia.';

  @override
  String get marketBuy => 'Beli';

  @override
  String get analyticsConsentTitle =>
      'Analitik penggunaan dan laporan kerusakan';

  @override
  String get analyticsConsentDetail =>
      'Bagikan kepada Firebase data mulai bermain, percobaan level, pembelian yang selesai, tayangan iklan berhadiah, bahasa aplikasi, wilayah perangkat, dan detail kerusakan teknis. OKIVA tidak mengirim nama, email, atau lokasi GPS Anda. Pilihan ini dapat diubah kapan saja.';
}
